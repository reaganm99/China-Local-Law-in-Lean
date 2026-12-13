"""核查报送备案的对象及用途，区分报批和报备。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP
from assigned_offices import options

RECIPIENTS={'人民政府':'government','政府':'government','人民代表大会常务委员会':'standing',
            '人大常委会':'standing','常务委员会':'standing','人民代表大会':'assembly',
            '人民法院':'court','人民检察院':'procuratorate','部门':'department',
            '机构':'agency','机关':'organ','委员会':'committee','管理局':'bureau',
            '办事处':'office','办公室':'office','工作委员会':'committee','行政管理部门':'department','单位':'unit'}
KINDS={'备案报送路径与载明机关'}
REGEX=re.compile(r'([^；。：]{2,132}?)(报送|报)([^，。；：报]{0,51}?)'+options(RECIPIENTS)+r'备案[，。；]')
REJECT=re.compile('医疗|军事|军队|民兵|执法|爆竹|安全防范|防空|火灾|消防|传染|犯罪|治安|报警|枪械|毒品|网络安全|监控|应急|反恐|刑事|病原|检疫|血液|药品|爆炸|安全技术|防护|公安|涉密|警察|动物防疫|防疫|生物|侦查|危险|国防|武器|武装|不得|不用|不再|未报|未按|不予|未依|禁止|免于|无需|不需|违反|报批|除外|下列|本条第|前款|另有|或者|以下情形|之一|属于|委托其|可以|有权|否则|法律责任|不符合|能否|是否|建议|允许|[;:{}\\/]|（[一二三四五六七八九十0-9]+）')
def parse(q):
    m=REGEX.fullmatch(q)
    if not m or STOP.search(q) or REJECT.search(q):return
    lead,word,pre,role=m.groups()
    recipient=pre+role
    if len(recipient)<3 or not pre:return
    if lead.count('，')>3 or lead.startswith(('如','但','例如','依前','不','除','凡未','未','属于','对未','无','为加强','经批准无需')):return
    if re.search('适用其他|不|没有|另行|有关规定的|申请的|上述|[^上提]报[^告送批]|[、与或和在需向按除非于经]$',lead):return
    if re.search('审批|同意|审查|批准|通过|审核|审议|核准|核定|认定|履行|办理|进行|原件|材料|负责|批准后|送交|登记|书面|^请|^至|^给|^送|^由|^本条|^告|^到|^经|^知|^分|^的|^并|^及|^其|[，、或和与及]|应当|提交|抄送|组织编制|作出|公布|法律|法规|建设的|其他|多个|共同|统一|以上的|其他|单位的|申请|执行|审批机关的|审定|备案',recipient):return
    if any(t.count(a)!=t.count(b) for t in (lead,recipient) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    return '备案报送路径与载明机关',lead,word,pre,role

def select(text):
    if '备案' not in text or '报' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for s in re.findall('[^。；]+[。；]',x):
        m=REGEX.match(s)
        if not m:continue
        q=m[0];info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

'''

def render_clause(tag,kind,quote):
    label,lead,word,pre,role=parse(quote)
    assert label==kind
    group=RECIPIENTS[role]
    probes=', '.join('.matched' if v==group else '.wrongAuthority' for v in
                    ('government','standing','assembly','department','agency','organ','committee','office'))
    return f'''def check_{tag} : Rule :=
  ⟨"{lead+word}", "{pre+role}", .{group}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, {probes}] := by rfl'''
