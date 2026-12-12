"""核对“由……办理”分句明列的承办机构、办理环节和适用前提。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

OFFICES={
    'assembly':'人民代表大会','standing':'人民代表大会常务委员会 常务委员会 人大常委会 常委会',
    'government':'人民政府 政府','department':'部门','committee':'委员会',
    'body':'机关','agency':'机构','unit':'单位','office':'办公室 办事处 办公厅 管理局 管理处',
    'meeting':'主任会议 全体会议 主席团会议 会议','presidium':'主席团',
    'organization':'组织 团体 协会','court':'人民法院','procuratorate':'人民检察院'}
ACTIONS={
    'decision':'决定 确定 规定 认定 选定 指定 划定 核定 评定 作出',
    'approval':'批准 审批 核准 同意 审核 审查 审议 审定 讨论 表决 通过',
    'drafting':'制定 拟定 制订 拟订 编制 编写 起草 提出 制作 修订 编纂',
    'submission':'提请 报请 报送 提交 移送 转交 交付 申请 报经 推荐 提名',
    'publication':'公布 发布 公示 公告 印发 通知 告知 通报 向社会公布',
    'operation':'组织 负责 实施 管理 承担 办理 执行 落实 主持 召集 开展 受理 登记 备案 发放 颁发 签发 出具',
    'supervision':'监督 检查 调查 督促 评估 考核 核实 审计 监督检查',
    'response':'处理 协调 调解 解释 答复 解决 纠正 撤销 变更 撤回 撤消 撤换 补偿 支付 取消 返还 赔偿 收回',
    'order':'责令'}
ROLES={s:k for k,words in OFFICES.items() for s in words.split()}
STEPS={s:k for k,words in ACTIONS.items() for s in words.split()}
def options(keys):
    return '('+'|'.join(sorted(keys,key=len,reverse=True))+')'
RULE=re.compile(r'([^。；：由]{0,125})由([^，。；：由]{0,56}?)'+options(ROLES)+
                r'(统一|直接|具体|分别|共同|依职权|依法|及时|依法予以|予以|另行|另行组织|集中|负责组织|牵头|负责)?'+
                options(STEPS)+r'([^，；。：]{0,110})[，。；]')
KINDS={'明示承办与办理环节','可选承办与办理环节'}
STOP=re.compile(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff]|不得|不予|不再|不能|除外|另有|未经|未能|并非|可以不|应否|是否|以下规定|前项|其他情形|之一|拒不|不必|下列|强制|武器|弹药|开枪|爆炸|侦查|执法装备|公安|刑事|司法拘留|殴打|暴力|恐怖|追究|治安|危险物品|应急处置|监控|毒品|医疗|安检|安防|预警|消防设施|安全检查|（[一二三四五六七八九十0-9]+）')
BAD_ROLE=re.compile('或者|^或|以及|和其|指定|确定|选举|根据|依照|以上的|负责|由|通知|组织的|本条例|会同|提出|审查|决定|召开|批准|提交|报送|提请|报请|申报|审核|审议|同意|规定的|监督检查|责令|通过|主持|其余|牵头|分别|推荐|受委托|委托|后报|可|需要|征求|提名|办理|申请|进行|经办|移交|接受|参加|报经|所属的|成立的|代表团|工作报告|指派|授权|履行|处理|机构的|其他|出席|审定|交付|予以|转交|按照|执行|组织编制|机关的|应当|必须|送交|报同级|报本级|材料|召集|名单')
END=re.compile(r'的|前|后|时|内|为主|情况下|条件下|情形下|的意见|后再|之日|方可|以后|之后|之前|为止|之日起|为准|下|同时|一起|按照|或者|及|和|分别|以及|之内|为|由其|时限|依据|交由')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or STOP.search(q):return
    ctx,base,role,adverb,step,tail=m.groups()
    adverb=adverb or ''
    actor=base+role
    if len(actor)>36 or re.search('负责人|协商|会议期间|推选|报告|联名|代行|产生|选派|报|交|向|须|同级其他|提交|经办|受理|出具|批准|提名|委托|分别|管理的|协助|审查|通过|讨论|同意|由|拟订|备案|过半数|建议|签署|负责|签发|解释|指定|有关的|以外|提案|委派|听取|组建|指定|通知|授权|会议的|报送|移送|请求|发放|作出|报经|起草|施行|代表大会及其|人民代表大会和|履行|配合|责成|派出人员|会同|召集|代表大会常务委员会和|、|以及|及其',actor):return
    if base.endswith(('的其他','指定','确认','相关的','提出','提名','作出')):return
    if re.search('可$|可直接$|通过$|得$|^[^，]+以$|不应$|委托$|是否$|决定$|须经$|各自$|批准$',ctx) and not ctx.endswith('可以'):return
    if step=='负责' and tail.startswith(('人','同志','组织','牵头')):return
    if step=='通过' and tail:return
    if step in ('组织','提请','提交','组织实施','召集','公布','指定','提出','委托','出具','报请') and q[-1]=='，' and tail.endswith(('委员会','机关','单位','人员','部门','政府','组织','专家','代表','机构','组织者','个人','职工','会议','成员','职员','行政区')):return
    if re.search('^(人员|人选|人负责|人提出|人指定|人签署|人批准|事项|意见的|并经|有关部门|后报|选举产生的|提出的|名单|的|的机关|后再|的机构)',tail):return
    if step in ('指定','推荐','提名','确定','选定') and re.search('作为|行使|依法|承担|组织|批准|履行|实施|负责|管理机构|管理部门|单位|机关|代表|人员|组成',tail):return
    if (adverb+step+tail).startswith(('组织的','负责人','组织人员','组织机构','负责同志','审议的','公告的','备案的','召集人','组织或者','批准的','指定的','处理的')):return
    if re.search('批准后|选举产生的|完成后|决定前|审查后|交由|审议后|通过后|审核后|审定后|会议审议|审查通过后|按照规定报|公示后|批准前|提出后',tail):return
    if re.search('联系|统一领导|或|领导并|组织有关|有权决定|组成|并|授予|选举|给予|签发|予以|召集|委派|安排|委派|推荐|提供|提出|要求|决议|组织召集|产生|联名|召开',actor):return
    if re.search('应当|需要|可能|可以|必须|不得|规定的|办法的|审核的|编制的|实施的|通过的|提出的|受理的|发布的|设立的|选举的|组织的|负责的|召集的|管理的|承担的|审议的|批准的|分管|提名的|确定的|决定的|指定的|选定的|选派的|牵头的|起草的|制定的|解释的|主持的|执行的',step+tail):return
    if step=='组织' and re.search('专家组$|有关人员$|领导小组$|委员会$|技术人员$|等单位$|机构$|等部门$',tail):return
    if (step+tail).startswith(('负责人','组织者','组织机构','组织成员','组织负责人','组织代表','负责部门','工作人员','责令其','管理人','召集人','管理者','组织实施后')) and not (step=='责令' and len(tail)>1):return
    if role in ('委员会','主席团','机构','部门','组织','单位','会议','机关') and actor.startswith(('各级政府及','有关单位和','会议期间','各级人民政府及','市人民代表大会代表','有关部门及','依照','代表联名')):return
    if BAD_ROLE.search(actor) or re.search(r'应当|必须|可以|准予|另由|未经|指定的|报请|提名的|按照|根据|依据',tail):return
    if ctx.endswith(('自','事','理','源','原','经','授予','不','所','准','除','已','未','向','归','为','理由','具有','享有','不再','也不','交','须经','尚未','应否','是否','同意','建议','决定','认为','不应','不宜','均不','凡','设立','包括','规定','是')):return
    if '可以' in ctx and not ctx.endswith(('可以','也可以','还可以')):return
    if re.search('委托|认为|须经|不必|不需|无需|只有|经其|未经|参照|应由.*的|要求|拟由|下述|以免|拒绝',ctx):return
    if ctx.count('，')>4 or any(p.count(a)!=p.count(b) for p in (ctx,actor,tail) for a,b in [('（','）'),('《','》'),('(',')'),('“','”')]):return
    if tail.startswith(('的','后','前','时','下','或','与','及','并由','和','或者','所','、','或是','主席','委员','组成','权限','决定的','会议的','以前','以后','之日','方可','由','交由','报经','后再','意见的','人员','工作的','方案的','处理的','办法的')):return
    if re.search(r'(?:批准|规定|确定|审查|审核|审议|同意|决定|指定|公布|通过|选举|设置|管理|提名|组织|制定|负责|认可)的',step+tail):return
    if END.search(tail) and any(END.fullmatch(tail[i:]) for i in range(max(0,len(tail)-5),len(tail))):return
    if len(actor)<3 and role not in ('政府','部门','机关','单位','组织','机构','会议'):return
    if not ctx and not tail:return
    if not tail and q[-1]=='，' and step in ('负责','组织','进行','提请','管理','召集','责令'):return
    if step in ('责令','作出','组织','提请','申请','报经','提出','报请','撤销','划定','发放','推荐','提名') and not tail:return
    if any(v in tail for v in ('后由','前由','后报','后经','应予','的机构','的部门','批准后','通过后','审议后','审核后','决定后','同意后','公布后')):return
    if '和' in actor and not re.search('城乡|住房和|文化和|和旅游|和信息|和社会|和自然|和改革|和农村|和保障|和草原|和环境|和林业|和管理|和体育|和水务|和城市|计划和|和建设|和规划',actor):return
    return ('可选承办与办理环节' if ctx.endswith('可以') else '明示承办与办理环节'),ctx,base,role,adverb,step,tail

def select(text):
    if '由' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1100 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

'''

def render_clause(tag,kind,quote):
    label,ctx,base,role,adverb,step,tail=parse(quote)
    assert label==kind
    office=ROLES[role]
    phase=STEPS[step]
    optional=ctx.endswith('可以')
    unused='.unused' if optional else '.missing'
    a=', '.join('.matched' if v==office else '.wrongOffice' for v in ['government','department','standing'])
    b=', '.join('.matched' if v==phase else '.wrongStep' for v in ['order','decision','approval','publication','operation'])
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", {str(optional).lower()}, .{office}, "{base+role}", .{phase}, "{adverb+step+tail}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, {unused}, .pending, {a},
     {b}] := by rfl'''
