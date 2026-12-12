import Std

/- 《宁夏回族自治区岩画保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2017-03-30，施行日 2017-03-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区岩画保护条例»

/- 原文
第二十三条　人民法院、人民检察院、公安机关、海关和工商行政管理部门依法收缴的岩画，应当登记造册，妥善保管，在结案后三十日内无偿移交文物主管部门指定的国有文物收藏单位收藏。
鼓励单位和个人将所收集的岩画捐献给当地文物主管部门研究收藏。
-/

/- 依法收缴岩画的结案后移交。结案后三十日内无偿移交文物主管部门指定的国有文物收藏单位 -/
def seizedRockArtTransferCompliant (daysAfterClosure : Nat)
    (withoutCharge designatedStateCollection : Bool) : Prop :=
  daysAfterClosure ≤ 30 ∧ withoutCharge = true ∧ designatedStateCollection = true

theorem transferDeadline (days : Nat) :
    seizedRockArtTransferCompliant days true true ↔ days ≤ 30 := by
  simp [seizedRockArtTransferCompliant]

example : seizedRockArtTransferCompliant 30 true true := by
  unfold seizedRockArtTransferCompliant
  decide
example : ¬seizedRockArtTransferCompliant 31 true true := by
  unfold seizedRockArtTransferCompliant
  decide

/- 原文
第二十七条　利用岩画开辟参观旅游景点的，应当由县级以上人民政府制定利用方案和保护措施，征得上一级人民政府文物主管部门同意后，报自治区人民政府审核批准。
未经批准，任何单位或者个人不得利用岩画点开辟参观旅游景点。
-/

/- 开辟岩画参观旅游景点。县级以上人民政府制定利用方案和保护措施，征得上一级人民政府文物主管部门同意并报自治区人民政府审核批准 -/
def rockArtTourismProcedureComplete (usePlan protectionMeasures higherHeritageConsent regionalApproval : Bool) : Bool :=
  usePlan && protectionMeasures && higherHeritageConsent && regionalApproval

theorem tourismRequiresRegionalApproval (plan measures consent : Bool) :
    rockArtTourismProcedureComplete plan measures consent false = false := by
  cases plan <;> cases measures <;> cases consent <;> decide

example : rockArtTourismProcedureComplete true true true true = true := by decide
example : rockArtTourismProcedureComplete true false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区岩画保护条例»
