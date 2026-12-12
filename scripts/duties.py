"""对首句中有明确主体和规范词的条文，登记义务或禁止的方向。"""
import hashlib
import json
import re

from articles import article, read_law

PREFIX = '行为规范'
CLAUSE = re.compile(r'^([^。，；：！？、]{2,38}?)(应当|不得|必须)([^。；：！？]{2,130})。')
ACTOR = re.compile(
    r'(?:政府|部门|单位|机关|经营者|管理者|所有者|管理人|申请人|当事人|组织|个人|公民|人员|机构|委员会|公司|企业|学校|'
    r'团体|协会|业主|村民|居民|成员|使用人|权人|职工|消费者|代表|经营户|法人|劳动者|服务商|管理局|经营人)$')
BAD_SUBJECT = re.compile(
    r'按照|应当|对于|必须|或者|可以|要求|督促|不得|有权|除外|规定|义务|依据|限制|责令|委托|鼓励|禁止|依照|承担|通知|'
    r'其中|除非|提出|责成|认为|建议|有关法律|由其|转交|告知|发现|报请|负责监督|下列|需要|责令|责成|经由|'
    r'^(?:在|凡|由|从|对|向|因|未经|依|当|如|无|经|为|受|按|根据|属于|取得|以及|违反|支持|建立|包括|保障|涉及|'
    r'有关事项|各类活动|开展|为了|不得|根据|县级以上地方各级)')
BAD_ACTION = re.compile(r'可以|应当|不得|必须|严禁|禁止|除外|另有规定|由其|下列|并非|既有|除法律|不适用|未按照|违反|罚款|但是|其他情形')
SKIP = re.compile(r'另有规定|但[是，]|除外|不适用|前款|可不|除非|武器|弹药|枪支|爆炸物|病原|毒株|菌株|实验室|军火|引爆|开火|安检设备|安防设施')


def extract(text):
    plain = re.sub(r'[\s\u200b\ufeff]', '', text.split('　', 1)[1])
    if SKIP.search(plain) or any(x in plain for x in ('/-', '-/', 'http', '```', '\ufffd')):
        return
    match = CLAUSE.match(plain)
    if not match:
        return
    who, mode, action = match.groups()
    if BAD_SUBJECT.search(who) or not ACTOR.search(who) or BAD_ACTION.search(action):
        return
    if not re.fullmatch(r'[一-龥（）《》]+', who):
        return
    if any(c in action for c in ('"', '\\', '*', '#', '>', '|', '`')) or action.startswith(('不应','为下列','在下列','不，')):
        return
    if mode=='不得' and action.startswith(('不','拒绝或者不','少于','超过','低于','高于')):
        return
    return who, mode, action


def marker(parts):
    return hashlib.sha256('｜'.join(parts).encode()).hexdigest()[:16]


INTRO = '''import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

'''


def generate(file, city, inv, ids, names, out, imports, module):
    prov = file.parts[1]
    groups = json.loads(file.read_text())
    path = file.with_suffix('.lean')
    code = [INTRO]
    line = INTRO.count('\n') + 1
    if not groups:
        raise ValueError(file)
    for uid, items in groups:
        area, title = ids[uid]
        law = inv[area, title]
        if area != city or not items:
            raise ValueError((file, uid))
        office, raw, marks = read_law(prov, city, title, uid, law['n'])
        if office not in (city+'人民代表大会', city+'人民代表大会常务委员会'):
            raise ValueError((title, office))
        header = f'/- 《{title}》\nhttps://flk.npc.gov.cn/detail?id={uid}\n-/\n'
        if header.count('/-')!=1 or header.count('-/')!=1:
            raise ValueError(title)
        code.append(header)
        line += header.count('\n')
        for k, word, digest in items:
            if k in law['model'] or not 1 <= k < len(marks):
                raise ValueError((title, k, '条号重复或越界'))
            text = article(raw, marks, k)
            parts = extract(text)
            if not parts or parts[1] != word or marker(parts)!=digest:
                raise ValueError((title, k, '首句或规范方向不匹配'))
            who, mode, action = parts
            tag = hashlib.sha256(uid.encode()).hexdigest()[:12]+'_'+str(k)
            name = 'LocalLaw.Duty.cases_'+tag
            if name in names:
                raise ValueError(name)
            names.add(name)
            excerpt = text.split('　',1)[0]+'　'+who+mode+action+'。'
            banned = mode == '不得'
            direction = 'forbid' if banned else 'require'
            results = '.opposed .aligned' if banned else '.aligned .opposed'
            proof = 'prohibition' if banned else 'obligation'
            block = (f'/- 原文节选　{excerpt} -/\n'
                     f'def norm_{tag} : Norm := ⟨"{who}", "{action}", .{direction}⟩\n'
                     f'theorem cases_{tag} : Cases norm_{tag} {results} := {proof} _ _\n\n')
            law['model'][k] = (path, excerpt, '禁止' if banned else '义务', line)
            code.append(block)
            line += block.count('\n')
    out[path] = ''.join(code)+'end LocalLaw.Duty\n'
    imports.add(module(path))
