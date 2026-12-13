import Std

/- 《太原市商业网点管理办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287841ba3611
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
-/

namespace LocalLaw.«山西省».«太原市».«太原市商业网点管理办法»

/- 原文
第八条　新建工矿区、住宅小区、车站、旅游点和成片改造旧城区，应当将商业网点同时规划、同时设计、同时施工、同时交付使用。
新建、改建住宅小区，应当按建筑总面积的百分之五至七规划配套商业网点，建设单位应按规划组织实施。
-/

/- 住宅小区商业网点配套比例。按建筑总面积的百分之五至七规划 -/
def residentialAreaCompliant (total retail : Nat) : Prop :=
  0 < total ∧ 5 * total ≤ 100 * retail ∧ 100 * retail ≤ 7 * total

theorem residentialAreaBounds {total retail : Nat}
    (h : residentialAreaCompliant total retail) :
    5 * total ≤ 100 * retail ∧ 100 * retail ≤ 7 * total := h.2

example : residentialAreaCompliant 1000 50 := by
  unfold residentialAreaCompliant
  decide
example : residentialAreaCompliant 1000 70 := by
  unfold residentialAreaCompliant
  decide
example : ¬ residentialAreaCompliant 1000 71 := by
  unfold residentialAreaCompliant
  decide

/- 原文
第十五条　市、县（市、区）商业网点主管部门管理的商业用房，必须用于设置商业网点，不得擅自改做它用，需要改变使用性质的，应当报经市、县（市、区）人民政府批准。
-/

/- 主管部门管理的商业用房变更用途。需要变更用途时须由有权的市、县（市、区）人民政府批准 -/
def useChangeMeetsApprovalRule (managed changesUse governmentApproved : Bool) : Bool :=
  !(managed && changesUse) || governmentApproved

theorem changeRequiresGovernmentApproval :
    useChangeMeetsApprovalRule true true false = false := rfl

example : useChangeMeetsApprovalRule true true true = true := rfl
example : useChangeMeetsApprovalRule true false false = true := rfl

end LocalLaw.«山西省».«太原市».«太原市商业网点管理办法»


/- 《太原市商业网点管理办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287841ba3611
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
-/

namespace LocalLaw.«山西省».«太原市».«太原市商业网点管理办法».Extra7

/- 原文
第七条　商业网点发展规划的内容包括：发展目标、发展规模、发展重点、地区布局、行业结构和规模结构等。
商业网点建设计划的内容包括：网点的建设性质、行业性质、投资规模、资金来源等。
-/

/- 规划计划内容。发展规划须含目标规模重点及布局结构，建设计划须明确性质、投资与资金来源。 -/
def commercialOutletPlan7 (developmentPlan goalsScalePriorities layoutAndStructures : Bool) : Bool := developmentPlan && goalsScalePriorities && layoutAndStructures
theorem commercialOutletPlan7Positive : commercialOutletPlan7 true true true = true := rfl
example : commercialOutletPlan7 true true true = true := rfl
example : commercialOutletPlan7 true true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市商业网点管理办法».Extra7
