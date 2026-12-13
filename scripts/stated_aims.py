"""核对地方性法规开篇的并列立法目的，区分制定依据与地方实际。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

KINDS={'并列立法目的与制定依据','并列立法目的及地方背景','并列立法目的分项核对'}
SENTENCE=re.compile(r'(为了|为)([^。；：]{5,296}?)，制定本(条例|办法|规定|规则|守则|细则|实施办法|实施细则)。')
LOCAL=re.compile(r'结合[^，。；]{0,20}实际(?:情况)?')
GROUND=re.compile(r'(?:根据|依据|依照|按照)[^，。；]{2,240}')
STOP=re.compile(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff]|[{}\[\]]|民兵|军队|国防|武器|安防|生化|战备|武装|消防器材|枪支|爆炸|暴力|犯罪侦查|武警|危险品|网络安全|恐怖|防卫|强制隔离|监视|抗击|战斗|致病|毒品|传染|实验室|救治|民用爆炸|警械|反间谍')
GOALS=set('促进 加强 保障 规范 维护 保护 提高 推进 推动 发挥 改善 建设 提升 防治 培育 传承 弘扬 预防 加快 发展 保证 实现 实施 优化 增强 完善 引导 满足 创造 营造 激发 继承 鼓励 完成 贯彻 依法 确保 节约 防止 扶持 惩治 遏制 实行 健全 建立 适应 解决 贯彻 方便 确立 深化 坚持 合理 改进 利用 明确 推广 统筹 落实 坚决 支持 确认 整合 普及 构建 服务 形成 组织 保障 提倡 巩固 做好 修复 消除 防范 夯实 防御 减少 展示 减轻 控制 便利 鼓励 倡导 促使 抢救 发扬 调动 丰富 应对 传递 推行 塑造 珍惜 拓展 开发 完成 繁荣 协调 实践 坚定'.split())
ADV=re.compile(r'^(?:全面|进一步|有效|切实|积极|充分|深入|持续|更好地|更好|大力|加快推进|正确|合理|科学|有序|依法|稳步|不断|努力|及时|严格|高效|密切|妥善|共同|着力|自觉|扎实|统筹|协同|有力|最大限度地|认真|高质量|集中|广泛|深入贯彻|积极有效地|依法有效)')

def parse(q):
    m=SENTENCE.fullmatch(q)
    if not m or STOP.search(q):return
    intro,body,doc=m.groups()
    parts=body.split('，')
    local=parts.pop() if parts and LOCAL.fullmatch(parts[-1]) else ''
    ground=parts.pop() if parts and GROUND.fullmatch(parts[-1]) else ''
    if ground and not re.search('《|法律|法规|规定|宪法|决定|组织法|办法|条例|法典|有关规章',ground):return
    if not 2<=len(parts)<=8 or len(set(parts))!=len(parts):return
    for item in parts+[ground,local]:
        if any(item.count(a)!=item.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”'),('〈','〉')]):return
    for aim in parts:
        if not 4<=len(aim)<=84 or re.search('根据|依据|依照|，|按照|制定本|为了|结合|应当|不得|必须|法律规定|有关规定|及其规定|规定如下|下列|本条例|以便|由此|从而|或者|如果|但是|本办法|本规定|本规则|具体实际|实际情况',aim):return
        if aim.endswith(('的','并','与','为','原则','规定如下','根据','和','及','、','以及','为了','制定','根据有关规定','主要是','或者','以','更好地','经','使','从','将','向','同','让','通过','确保','为主','法规规定','而','按照','等方面')):return
        if aim[:2] not in GOALS and ADV.sub('',aim)[:2] not in GOALS:return
    label='并列立法目的与制定依据' if ground else '并列立法目的及地方背景' if local else '并列立法目的分项核对'
    return label,intro,parts,ground,local,doc

def select(text):
    if not text.startswith('第一条　') or '制定本' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    info=parse(x)
    if not info:return
    label,intro,parts,ground,local,doc=info
    return [label,x,list(map(len,[intro,*parts,ground,local,doc]))]

INTRO='''import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

'''

def render_clause(tag,kind,quote):
    label,_,goals,ground,local,_=parse(quote)
    assert label==kind
    extra=', '.join('"'+item+'"' for item in goals[2:])
    basis='(some "'+ground+'")' if ground else 'none'
    area='(some "'+local+'")' if local else 'none'
    b='.wrongBasis, .pending' if ground else '.allSupported, .allSupported'
    a='.wrongLocality, .pending' if local else '.allSupported, .allSupported'
    return f'''def check_{tag} : Rule :=
  ⟨"{goals[0]}", "{goals[1]}", [{extra}], {basis}, {area}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .allSupported ↔ aligned check_{tag} e :=
  allSupported_iff check_{tag} e
example : tests check_{tag} =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, {b}, {a}] := by rfl'''
