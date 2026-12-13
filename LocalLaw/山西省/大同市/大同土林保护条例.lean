import Std

/- 《大同土林保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2020-08-03，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
-/

namespace LocalLaw.«山西省».«大同市».«大同土林保护条例»

/- 原文
第十条　大同土林保护范围内禁止下列活动：
（一）爆破、挖掘、采砂、开荒、修坟立碑；
（二）修建储存易燃易爆物品、危险化学品、放射性物品等危险物品的设施；
（三）在景物或者设施上刻划、涂污；
（四）随地吐痰、便溺，乱扔垃圾；
（五）移动或者破坏保护区碑石、界标；
（六）攀折花草树木、践踏草坪；
（七）捕猎野生保护动物；
（八）其他破坏土林资源和环境的行为。
-/

/- 第十条第三至四项。在大同土林保护范围内禁止在景物或设施上刻划、涂污，以及随地吐痰、便溺或乱扔垃圾。 -/
def art10Prohibited (inArea marks defaces spits relievesSelf litters : Bool) : Bool :=
  inArea && (marks || defaces || spits || relievesSelf || litters)

theorem litteringInProtectedArea (marks defaces spits relievesSelf : Bool) :
    art10Prohibited true marks defaces spits relievesSelf true = true := by
  simp [art10Prohibited]

example : art10Prohibited true false true false false false = true := by decide
example : art10Prohibited false false true false false true = false := by decide

/- 原文
第十一条　在重点保护区除遵守本条例第十条规定外，还禁止下列活动：
（一）建设宾馆、培训中心、疗养院等与保护风景名胜资源无关的建筑物、构筑物；
（二）擅自修建憩息站点、人行步道、旅游栈道，铺设电缆等设施；
（三）除批准的科学考察外，擅自离开人行步道进入保护区，攀爬土林；
（四）野炊、燃放烟花爆竹等野外用火。
-/

/- 第十一条第一至二项。重点保护区内禁止建设与风景名胜资源保护无关的建筑物、构筑物，也禁止擅自修建或铺设条文第二项所列设施。 -/
def art11ConstructionProhibited
    (inKeyZone buildsUnrelatedStructure buildsListedFacility authorized : Bool) : Bool :=
  inKeyZone && (buildsUnrelatedStructure || (buildsListedFacility && !authorized))

theorem unrelatedConstructionIsProhibited (buildsListedFacility authorized : Bool) :
    art11ConstructionProhibited true true buildsListedFacility authorized = true := by
  simp [art11ConstructionProhibited]

example : art11ConstructionProhibited true false true false = true := by decide
example : art11ConstructionProhibited true false true true = false := by decide

/- 原文
第十二条　在大同土林保护范围内进行下列活动，应当经土林管理机构审核同意后，依照有关法律、法规的规定报有关部门批准：
（一）设置、张贴商业广告；
（二）举办大型游乐等活动；
（三）进行科学考察、影视剧拍摄；
（四）改变水资源、水环境自然状态；
（五）砍伐、移植树木；
（六）其他影响生态和景观的活动。
-/

/- 第十二条审核与批准程序。在保护范围内进行第十二条所列活动，须在土林管理机构审核同意后报有关部门批准。以自然数表示程序事件的先后顺序，缺少该事件时以 none 表示。 -/
def art12ProcedureMet (inArea listedActivity : Bool)
    (reviewConsent submission approval : Option Nat) : Bool :=
  if inArea && listedActivity then
    match reviewConsent, submission, approval with
    | some r, some s, some a => decide (r < s ∧ s < a)
    | _, _, _ => false
  else true

theorem submissionBeforeReviewFails (r s a : Nat) (h : s < r) :
    art12ProcedureMet true true (some r) (some s) (some a) = false := by
  simp [art12ProcedureMet, Nat.not_lt_of_ge (Nat.le_of_lt h)]

example : art12ProcedureMet true true (some 1) (some 2) (some 3) = true := by decide
example : art12ProcedureMet true true (some 1) (some 2) none = false := by decide

end LocalLaw.«山西省».«大同市».«大同土林保护条例»


/- 《大同土林保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2020-08-03，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
-/

namespace LocalLaw.«山西省».«大同市».«大同土林保护条例».Extra21

/- 原文
第二十一条　大同土林景区的门票收入以及筹集的资金，优先用于大同土林的保护、管理以及基础设施建设。
-/

/- 土林景区资金优先用途。门票收入和筹集资金优先用于土林保护、管理和基础设施建设 -/
def datongEarthForestRevenuePriority (earthForestTicketRevenue raisedFunds conservation management infrastructure : Bool) : Bool :=
  (earthForestTicketRevenue || raisedFunds) && (conservation || management || infrastructure)

theorem datongEarthForestRevenuePriorityBoundary :
    datongEarthForestRevenuePriority true true true true true = true ∧ datongEarthForestRevenuePriority false false true true true = false := by decide

example : datongEarthForestRevenuePriority true true true true true = true := by decide
example : datongEarthForestRevenuePriority false false true true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同土林保护条例».Extra21
