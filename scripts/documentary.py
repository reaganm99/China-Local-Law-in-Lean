"""核对条文中说明、记载、提交、签署等动作与内容要求。"""
import re
from conditional import SKIP,FILTER,STOP,AVOID,BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK
from measures import BAD
from catalogues import BAD as SENSITIVE

GROUPS={
    'explain':('说明与告知内容核对','说明 告知 通知 答复 回复 通报'),
    'record':('明示记载内容核对','写明 载明 标明 注明 列明 记载 记录 标注 标示'),
    'specify':('明确事项核对','明确 包括 包含'),
    'submit':('文书及材料核对','提交 提供 报送 递交 提出 出具 制作 作出 编写'),
    'attach':('附件内容核对','附具 附有 附上 随附'),
    'sign':('签署事项核对','签订 签署 订立 签定 签发'),
    'publish':('公示材料内容核对','公布 公示 发布 公开 披露')}
KINDS={item[0] for item in GROUPS.values()}
MODES={word:key for key,pair in GROUPS.items() for word in pair[1].split()}
RULE=re.compile(r'([^。；：！？]{1,106}?)(应当|必须)(以书面形式|当场书面|一并|同时|及时|书面|当场|如实|明确|主动|定期|公开|立即|依法|逐项|分别|提前|一次性|完整|具体|详细|充分|向社会|向社会公开|向公众|向社会公众)?('+'|'.join(MODES)+r')([^，。；：！？]{2,109})[，。；]')
EXCLUDE=re.compile('未能|责令|要求其|督促其|追究|未予|违反|前述|未曾|要求有关|根据前|所谓|未履行|应予|按前|未依法|本项|下述|不适用|其余|命令|原规定|通知其|责成')
BAD_CONTENT=re.compile(r'^(?:[的、及和与为而对并将于或等在]|出|具备|后|以前|以外|予以|相应的其他|之|按照|依照|依据|以下|附有|附具|提供|详细|同时|分别|包括|包含|说明理由的|告知|提出|采取|加强|进行|需要|确定|说明|有|以内|由其|提交|出具|明确|申请的|及时|公示的|如实|说明书$|标志的|内容的)|[与及的后前时为并将向、和或等予之]$|之日起|以内|以后|之前|以前|以上|以下|期间|规定的其他|不得|有下|前款|另行|的情形|申请时|并且|并及时|可向|起算|情形之一|上述|参照前|申请后|是否应|不符合|存在下列|以便|等方式|依照|[；,]|[（(][一二三四五六七八九十0-9]+[)）]')
DOC=re.compile('材料|文件|表格|证件|文本|资料|手续|证明|书|清单|凭证|决定|记录|文书|报告|公告|信息|建议|意见|方案|议案|草案|计划|规划|办法|规定|预算|决算|名单|目录|内容|事项|许可|数据|申请|批复|公示|提案|情况|措施|文稿|图纸|规则|通知|清册|结果|合同|协议|印章|证照|说明|证据|证书|档案|帐簿|账簿|收据|票据|发票|单据|标识|标志|公告|标记|证|理由|标准|决议|表决稿|名册|名录|指引|指南|承诺|提纲|规章|条款|台账|单$|表$')
NOT_LIST=re.compile('^按照|^依据|^以|^活动|^以及|^其他|^关于|^是否|^通过|^从|^对|^应|^与|^为|^的|[及与或和的为等]$|以及|之一|含有|列举|下列|[《》（）()]|有关的|分别|内容$|等|并|工作中|规定的|作为|同时|应予|文书中|，|或者')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q) or BLOCK.search(q) or SENSITIVE.search(q):return
    head,word,mark,verb,body=m.groups('')
    mode=MODES[verb]
    if BAD_PREFIX.match(head) or STOP.search(head+body) or EXCLUDE.search(head) or head.count('，')>2:return
    if BAD_CONTENT.search(body) or re.search('且|并|下列|未经|以便|的同时|是否符合|无关|其他规定|按规定|申请材料不|^对|后报|后向',body):return
    if verb=='明确' and re.match('表示|告知|提出|答复|规定|标明|作出|说明|区分|要求|记载|载明|公示|注明|承诺|划定|指导|不予|列出|落实|建立|禁止|分为|支持|报送|公布|拒绝|约定|具体|指明|界定|回答|指出|列明|指定|标示|实施|授权|认定|公开',body):return
    if mode in ('submit','attach') and not DOC.search(body):return
    if mode=='sign' and not re.search('书|合同|文件|协议|决定|报告|公约|章程|通知|委托|责任状|记录|合约',body):return
    if verb in ('记录','记载') and body in ('在案','备案','存档','归档'):return
    if mode=='specify' and len(body)<4:return
    if mode=='publish' and (len(body)<4 or body.startswith(('听取','征求','选择','选聘','推选','招标','招聘','选拔','招募','组织','交易','招收','处置','接待','邀请','接受','进行','展示','发行','举办','转让','审理','召开'))):return
    if mode=='sign' and not re.search('书|合同|文件|协议|决定|报告|公约|章程|通知|委托|责任状|记录|合约',body[-7:]):return
    if mode=='submit' and body.startswith(('有关','申请人','合格','符合','系统','公共','技术','必要的','方便','基本','公共服务','优质','便利','计划生育')):return
    if verb in ('提交','报送','提出','出具','作出','制作','提供') and not re.search('申请|合同|建议|材料|文件|文本|证明|书|决定|资料|意见|凭证|报告|证件|情况|数据|信息|清单|内容|名单|议案|提案|方案|草案|条款|规则|标准|证据|说明|目录|票据|书面|标识|表格|台账|公告|记录|收据|标记|告知单|证照|单据|清册|决议|帐簿|账簿|预算|通知|标志|规划|办法|规定|证明书|印章|表$|单$',body[-12:]):return
    if mode=='record' and re.search('、.{0,2}、|、.{0,2}和|、.{0,2}以及|、.{0,2}及|^.{0,2}、.{0,2}[和及].{3,}',body):
        return GROUPS[mode][0],head,mark,verb,[body]
    if mode=='explain' and len(body)<3 and body not in ('理由','原因','情况','依据','目的','用途','结果','内容','事项','事实','案情','决定','意见'):return
    if any(t.count(i)!=t.count(j) for t in (head,body) for i,j in [('（','）'),('《','》'),('(',')')]):return
    parts=body.split('、')
    if not (mode=='record' and 2<=len(parts)<=7 and len(set(parts))==len(parts) and
            all(2<=len(i)<=16 and not NOT_LIST.search(i) for i in parts)):
        parts=[body]
    return GROUPS[mode][0],head,mark,verb,parts

def select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(o.search(x) for o in (SKIP,FILTER,AVOID,EXTRA,SENSITIVE)):return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part) or BLOCK.search(part):continue
        parsed=parse(m[0])
        if parsed:
            kind,head,mark,verb,parts=parsed
            return [kind,m[0],list(map(len,[head,mark,verb,*parts]))]

INTRO = '''import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

'''
def render_clause(tag,kind,quote):
    import json
    label,head,mark,verb,items=parse(quote)
    assert kind==label
    mode=MODES[verb]
    marker=f'some "{mark}"' if mark else 'none'
    tail=json.dumps(items[1:],ensure_ascii=False)
    modes=', '.join('.met' if k==mode else '.pending' for k in GROUPS)
    detail='.unmet, .pending' if mark else '.met, .met'
    return f'''def check_{tag} : Rule := ⟨"{head}", .{mode}, {marker}, "{verb}", "{items[0]}", {tail}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .unmet ↔ deficient check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [{modes}, .unmet, .unmet, {detail}, .pending, .outside, .pending, .unmet] := by rfl'''
