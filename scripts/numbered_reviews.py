"""对有连续编号的整组分项，区分满足、禁止、择一事由和可选行为。"""
import re
from alternatives import SKIP,FILTER,EXTRA,HAZARDS
from stated_aims import STOP
from index import cn

LABELS={'joint':'逐项履行和适用性核对','ban':'逐项禁止与行为发生核对','option':'逐项可选行为核对','right':'逐项权利行使核对','trigger':'择一事由和适用性核对'}
KINDS=set(LABELS.values())
INDEX=re.compile(r'（([一二三四五六七八九十百]+)）')
BLOCK=re.compile(r'[{}\[\]<>\\/#]|[a-zA-Z]+://|军队|安防|安全防范|管制|涉密|民兵|军用|武装|人民警察|警械|毒物|毒剂|现场处置|强制措施|危险品|危险物品|防卫|边防|情报|枪械|枪支|军人|武器|危险化学品|易燃易爆|烟花|爆竹|炸药|射击|军事|刑事|警务|攻击|监视|突发事件|医疗|医药|药品|执法|司法鉴定|检疫|药物|食物中毒|病原|传染|生物|血液|实验室|应急|防护|安检|病菌|病害|警察|拘留|消防|刑罚|治安|逮捕|网络安全|征兵|侦查|毒品|公安|毒素|应急|查处|暴力|侮辱|盗窃|武力|强制执行|反恐|国防|公共安全|重大事故|病虫害|爆破|诊疗|卫生检验|医院|疾病|防疫|疫苗|感染|监控|检验检测|犯罪|猎捕|病死|饲养技术|野生动物|处以|罚款|处罚|追究|处分|免予|减轻|从轻|从重|第[一二三四五六七八九十]+款|前款|另有规定|除外|但书|除非|情节严重|前条|本条第|前项|本条规定的其他|不应当|不得不|可以不|不用|不需|不必|无需|免于|不适用|不予|本款|上款|前述|上述|否则|不符合下列|没有下列|不具有下列|不存在下列|不具备下列|无下列|未有下列|有下列.*除外')
TRIGGER=re.compile('(?:有|具有|属于|存在|发生|符合|出现|遇有|发现)(?:下列|以下)(?:行为|情形|条件|情况|事项|事由|问题|事实|情节|情形和行为|情况和行为)之一(?:的|时|，|：|:|$)')
DUTY=re.compile('(?:应当|必须|须|应)(?:依法|严格|自觉|共同|全面|分别|切实|同时|按照规定|按照职责分工|积极|主要|重点|认真|依照规定|遵照|主动|善意|做好|正确|及时|在.*中|采取措施|遵循|履行|具备|符合|达到|做到|遵守|满足|坚持|落实|承担|遵循|提交|提供|执行|进行|包括|完成|开展|负责|办理|具备|载明|明确|保障|按照|依照|实施|包含|具备|履行好|加强|保证|审查|附具|建立|制定|确定|审议|遵从|具备的|遵行|公示|采取|具备|尽到|负责做好|遵照办理|并|，|、){1,4}(?:下列|以下)(?:基本|有关|各项|各|相关|具体|文明|工作|主要|服务|管理|保护|安全|法定|方面的|行为|城市管理|社会|法律|职业|技术|必备|道德|格式|行为文明|公共文明|公民文明|法定|廉洁|相应|生活垃圾分类|服务管理|一般|业务|项目|内容和|公共秩序|环境卫生|生态环境保护|监督管理|书面|规范性|权利和){0,3}(?:规定|服务|职责|内容|责任|工作|义务|制度|任务|标准|要求|事项|行为规范|规范|条件|准则|规则|程序|规定和要求|原则|文件|材料|资料|证明|报告|信息|措施|手续|项目|活动)[：:]$')
PROHIBIT=re.compile('(?:严禁|不得|禁止)(?:有|实施|从事|组织|进行|作出|出现|存在|发生|从事以下|采取|损害|扰乱|开展|从事或者参与)?(?:下列|以下)[^，。：:；]{1,26}(?:行为|活动|事项|现象|情形|措施|方式|做法|不文明行为|建设项目)[：:]$|(?:严禁|不得|禁止)(?:有|实施|从事|组织|进行|作出|出现|存在|发生|采取|开展)?(?:下列|以下)(?:行为|活动|情形|现象|事项|措施|方式|做法|建设项目)[：:]$')
RIGHT=re.compile('(?:依法)?(?:享有|享受|有权享受|具有|行使|履行)(?:下列|以下)(?:基本|主要|各项|合法|法定|有关)?(?:权利|职权|权限|权益|待遇|优惠|优惠待遇|优惠政策|优待|便利|权力)[：:]$')
OPTION=re.compile('(?:可以|可依法|有权)(?:依法|根据需要|结合实际|根据工作需要|根据实际情况|视情况|分别|直接|向有关部门|根据具体情况|通过|采取|采用|选择|运用|利用|使用|决定|组织|开展|进行|提供|从事|申请|参加|享受|办理|委托|实施|通过|行使|要求|提出|依照|按照|予以|支持|给予|请求|采用|包括){0,3}(?:下列|以下)(?:方式|形式|途径|方法|事项|措施|活动|工作|职权|权利|检查措施|监督措施|服务|手段|内容|办法|程序|形式之一|方式之一|途径之一|措施之一|方法之一)(?:进行|办理|解决|处理|开展|提出|给予|实施|申请)?[：:]$')
DUTY2=re.compile('(?:应当|必须|须)(?:[^。；：:]{0,36})[，、]并(?:自觉|严格|依法)?遵守下列(?:规定|要求|行为规范|文明行为规范|规范)[：:]$')

def category(h):
    if re.search('^(?:但|除|未|无|不得不|违反|拒不|不|凡不|对不)|违反|免|不应|不必|不得再|不需要|未按|不履行|未履行|禁止性|不受|下列.*除|不是|无需|不遵守|其他情形|不予|不适用|不具备|不符合|不享有|不具有|未发生|没有|禁止下列行为以外|至少[一二三]|之一以外|任意一|任选|选择一|从中选择|不得有下列情形之一|不得存在下列情形之一',h):return
    if re.search('不得有|应当具备下列条件之一|至少.*之一|有权任选|严禁|禁止',h) and '之一' in h:return
    if TRIGGER.search(h) and not re.search('禁止|不得|未|不能|不属于|不具有|除|若无|不涉及|不包含|不包括|未有|以外|不应|不具有|不出现|不得有',h.split('下列')[0]):return 'trigger'
    if PROHIBIT.search(h) and '之一' not in h and not re.search('可以|享有|有权|不禁止|不予|以外|除',h):return 'ban'
    if OPTION.search(h) and not re.search('应当|必须|不得|禁止|不可以|严禁',h):return 'option'
    if RIGHT.search(h) and not re.search('不得|禁止|应当|必须|应|履行|不再|不宜|不享受|不具有|不应|不行使',h):return 'right'
    if not re.search('之一|禁止|不得|有权|可以|任一|部分|任选|下列规定确定|分别适用|不符合|依下列|不承担|选择|不要求|参照|鼓励|支持|提倡',h) and (DUTY.search(h) or DUTY2.search(h) or re.search('(?:应当|必须|须)[^。；：:]{1,92}[，,](?:并|自觉|严格|并自觉|并严格|共同|同时|认真)?(?:遵守|遵循|执行|符合|履行|承担|办理|提交|落实|提供|做好|开展|进行|具备|满足|达到)下列(?:[^，。：；:]{0,10})(?:职责|规定|规则|工作|条件|程序|内容|责任|要求|标准|材料|义务|规范)[：:]$',h)):return 'joint'

def parse(q):
    if not q.endswith('。') or STOP.search(q) or BLOCK.search(q):return
    marks=list(INDEX.finditer(q))
    if not 2<=len(marks)<=20:return
    head=q[:marks[0].start()]
    if not 5<=len(head)<=185 or not head.endswith(('：',':')) or re.search('[。；：:]',head[:-1]):return
    kind=category(head)
    if not kind:return
    items=[]
    for i,m in enumerate(marks):
        if m[1]!=cn(i+1):return
        s=q[m.end():marks[i+1].start() if i+1<len(marks) else len(q)]
        if s[-1:] not in (('；',';') if i+1<len(marks) else ('。',)):return
        v=s[:-1]
        if not 2<=len(v)<=190 or re.search('。|：|；|;|[0-9][、.]|下列|或下述|前项|前两项|前[一二三四五六七八九十]项|其他各项|本条第|本款第|前列|下述|上述|第（|[一二三四五六七八九十]是|哪一项|前各项|下款|下项|上述各项',v):return
        if kind=='ban' and re.search('不得|禁止|严禁|不应当|切勿|必须|严肃|应当|禁止性|严令|应根据',v):return
        if kind in ('right','option') and re.search('应当|必须|不得|禁止|严禁|负有|履行|应由|不应|承担义务',v):return
        if kind=='joint' and re.search('但有|可以|鼓励|有权|自愿选择|可选择|有下列|可由|自行决定|优先考虑',v):return
        items.append(v)
    if len(set(items))!=len(items) or any(t.count(a)!=t.count(b) for t in items+[head] for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    return LABELS[kind],kind,head,items

def select(text):
    if '（二）' not in text or re.search('炸石|爆破|制毒|电击|追捕|拘禁|狩猎|枪|弹药|违禁品|侵害公民|涉毒|有毒|刑具|防毒|生化|疫病|保卫|地雷|警戒|网络攻击|安全设备|技术防范|治安|猎枪|动物疫情|细菌|药剂|毒药|医疗|射击|注射|传染|武器|枪炮|手榴弹|病人|防疫|病原|防空|爆炸|公安|强制隔离|安全保卫|袭击|危险化学品|危险品|侦查|民兵|烟花|武装|实验室|野生动物',text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for match in re.finditer('[^。]+。',x):
        q=match[0]
        if '（一）' not in q or x.count(q)!=1:continue
        info=parse(q)
        if info:
            label,_,head,items=info
            return [label,q,[len(head),len(items),*map(len,items)]]

INTRO='''import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

'''

def render_clause(tag,kind,quote):
    label,mode,head,items=parse(quote)
    assert label==kind
    yes,no={'joint':('fulfilled','missing'),'ban':('prohibited','clear'),'right':('exercised','notExercised'),
            'option':('chosen','unused'),'trigger':('triggered','notTriggered')}[mode]
    hit=no if mode=='joint' else yes
    a,b=('pending',no) if mode=='joint' else (yes,'pending')
    others=',\n   '.join('"'+item+'"' for item in items[2:])
    return f'''def check_{tag} : Rule :=
  ⟨"{head}", .{mode}, "{items[0]}", "{items[1]}", [{others}]⟩
theorem rule_{tag} (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_{tag} s xs = hit check_{tag}.mode ↔
      s = .yes ∧ xs.length = count check_{tag} ∧ witness check_{tag}.mode ∈ xs :=
  hit_iff check_{tag} s xs
example : tests check_{tag} =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .{yes}, .{no}, .{hit}, .{hit}, .{a}, .{b}, .{yes}, .{no}] := by rfl'''
