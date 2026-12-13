"""核对明示上限下限。只将一个完整计量比较登记为局部条件。"""
import re
from check_amounts import number
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

KINDS={'计量要求的包含式上限','计量要求的包含式下限','比例要求的包含式上限','比例要求的包含式下限'}
N=r'(?:[1-9][0-9]{0,5}|[一二两三四五六七八九十百千][零一二两三四五六七八九十百千]{0,7})'
UNITS='平方米 平方千米 平方公里 公顷 亩 公里 千米 分米 厘米 毫米 米 立方米 升 千克 公斤 吨 克 个月 月 年 周岁 周 个工作日 工作日 日 天 小时 分钟 分 秒 倍 次 人 名 户 层 本 件 辆 项 台 处 席 届 岁 家 份 所 条 个'.split()
METER='(?:'+'|'.join(sorted(UNITS,key=lambda w:(-len(w),w)))+')'
CAP=re.compile('((?:不得|不能|不)(?:超过|高于|多于|大于|低于|少于|小于))('+N+')(?:(?:分之)('+N+')|(%|％)|('+METER+'))')
REJECT=re.compile('时速|车速|速度|一般不|除.*外|另有规定|另有约定|但是|其中.*(?:除|但)|随意|事故|危害|违规|免予|未经|不予|不得不|未按|不符合|不适用|不足|禁止|不得再|处罚|罚款|处以|责令|罚金|拘留|取缔|刑事|违法|下列|前款|本条第|枪|药|兵|公安|警|密级|机密|防爆|军|储存|爆|毒|战时|治安|危化|医|病|生物|安防|危险|动物|防护|卫生|消防|防范|逃生|生产安全|检测|检验|放射|检疫|传染|病毒|血|燃|手术|微生|饲养|养殖|武装|装备|弹药|武器|泄漏')
def natural(s):
    if s.isdecimal():return int(s)
    if s=='两':return 2
    if not re.fullmatch('(?:[一二两三四五六七八九]千)?(?:零?[一二两三四五六七八九]百)?(?:零?[一二三四五六七八九]?十)?(?:零?[一二三四五六七八九])?',s):return
    n=number(s)
    if n>9999:return
    digits='零一二三四五六七八九'
    val='';zero=False
    for place,unit in [(1000,'千'),(100,'百'),(10,'十'),(1,'')]:
        d=n//place%10
        if not d:
            if val:zero=True
            continue
        val+=('零' if zero else '')+('' if d==1 and place==10 and not val else digits[d])+unit
        zero=False
    return n if val==s.replace('两','二') else None
def parse(q):
    if not q.endswith('。') or q.count('。')!=1 or not 8<=len(q)<=193:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,REJECT)):return
    hits=list(CAP.finditer(q))
    if len(hits)!=1 or q.count('不得')>1:return
    z=hits[0];op,a,b,pct,unit=z.groups()
    left=q[:z.start()];tail=q[z.end():-1]
    if not 2<=len(left)<=136 or left.endswith(('是否','没有','的，','不','未','无','违反','包括','超过','非','需','、','按','分之','或者','依照','规定','是','和','为','不得','指','以上','以下','除')):return
    if tail and not tail.startswith(('，','；','的，','的；')):return
    if left.endswith(('不得','不能','均不','有权不','必须不','无须','不应','不再','否认','错误','不存在','未能','尚未','拒绝','可以不','并非','未达到','未满','平均','并不','不予','的除外','不含')):return
    if q.count('不得') and '不得' not in op:return
    if any(x.count('（')!=x.count('）') or x.count('《')!=x.count('》') for x in (left,tail)):return
    if re.search('不得|另行|另有|但是|但|除外|可以延长|可以增加|可以减少|以上|以下|另经|实际需要|适当放宽|或者|特殊情况|另需|有条件的|特殊情形|可延长|经批准|放宽|例外|另有|另加|另计|临时|不受|另作|延长期|延长的',tail):return
    if re.search('另有|超过.*的，|许可.*另|依据前|例外|(?:尚|并|且|但|及|和|或|另|即|而|还|依照|按|自|为|同时|除|又|其|从|对|，)不$',left):return
    n=natural(b or a)
    d=natural(a) if b else 100 if pct else 1
    if not n or not d or n>999999:return
    ratio=bool(b or pct)
    if ratio and n>d:return
    label=('比例' if ratio else '计量')+'要求的包含式'
    mode='upper' if op.endswith(('超过','高于','大于','多于')) else 'lower'
    return label+('上限' if mode=='upper' else '下限'),mode,left,op,z[0][len(op):],tail,unit or '比例',n,d

def select(text):
    if not CAP.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not CAP.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[*map(len,r[2:6]),r[7],r[8]]]

INTRO='''import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

'''

def render_clause(tag,kind,quote):
    typ,mode,left,op,amount,tail,unit,n,d=parse(quote)
    assert typ==kind and left+op+amount+tail+'。'==quote
    def test(a,b):
        if unit=='比例' and a>b:return 'none'
        good=a*d<=n*b if mode=='upper' else n*b<=a*d
        return 'some '+str(good).lower()
    cmp=f'e.part * {d} ≤ {n} * e.total' if mode=='upper' else f'{n} * e.total ≤ e.part * {d}'
    return f'''def check_{tag} : Rule :=
  ⟨"{quote}", "{unit}", .{mode}, {n}, {d}⟩
theorem rule_{tag} (e : Reading) :
    check check_{tag} e = some true ↔ fits check_{tag} e ∧ {cmp} :=
  {mode}_iff check_{tag} e rfl
example : tests check_{tag} =
    [{test(n-1,d)}, some true, {test(n+1,d)}, none, none, none, none, some true, {test(11,10)}] := by rfl'''
