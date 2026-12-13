import Std

/- 《洛阳市历史文化名城保护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2020-12-22，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市历史文化名城保护条例»

/- 原文
第十五条　未被确定为历史文化街区，符合下列条件的区域，可以申报传统风貌区：
（一）彰显传统风貌特征的建筑集中成片，或者传统街巷保存较为完整；
（二）空间格局、景观形态、建筑样式等较完整地体现地方某一历史时期地域文化特点。
-/

/- 传统风貌区申报资格。尚非历史文化街区且建筑集中成片或传统街巷保存较完整，同时应体现地方历史时期地域文化特点 -/
def traditionalAreaApplicationAllowed
    (historicDistrict clusteredBuildings intactLanes reflectsRegionalHistory : Bool) : Prop :=
  historicDistrict = false ∧ (clusteredBuildings = true ∨ intactLanes = true) ∧
    reflectsRegionalHistory = true

theorem intactLanesSupportApplication (clusteredBuildings : Bool) :
    traditionalAreaApplicationAllowed false clusteredBuildings true true := by
  simp [traditionalAreaApplicationAllowed]

example : traditionalAreaApplicationAllowed false false true true := by unfold traditionalAreaApplicationAllowed; decide
example : ¬ traditionalAreaApplicationAllowed false false true false := by unfold traditionalAreaApplicationAllowed; decide

/- 原文
第十九条　编制保护规划应当经专家论证，并向社会公示，征求社会公众意见，必要时可以举行听证，公示时间不得少于三十日。
保护规划编制部门应当在报送审批的材料中附具专家和公众意见采纳情况及理由；经听证的，还应当附具听证笔录。
-/

/- 保护规划公示和报审材料。编制须经专家论证、公示至少三十日并征求公众意见，报审材料附具意见采纳情况及理由，经听证还须附笔录 -/
def protectionPlanRequirementsMet (publicDays : Nat)
    (expertReview publicInput soughtOpinionResponse hearingHeld transcriptAttached : Bool) : Prop :=
  30 ≤ publicDays ∧ expertReview = true ∧ publicInput = true ∧ soughtOpinionResponse = true ∧
    (hearingHeld = true → transcriptAttached = true)

theorem hearingRequiresTranscript (publicDays : Nat)
    (expertReview publicInput soughtOpinionResponse transcriptAttached : Bool)
    (compliant : protectionPlanRequirementsMet publicDays expertReview publicInput
      soughtOpinionResponse true transcriptAttached) : transcriptAttached = true :=
  compliant.2.2.2.2 rfl

example : protectionPlanRequirementsMet 30 true true true true true := by
  simp [protectionPlanRequirementsMet]
example : ¬ protectionPlanRequirementsMet 30 true true true true false := by
  simp [protectionPlanRequirementsMet]

end LocalLaw.«河南省».«洛阳市».«洛阳市历史文化名城保护条例»
