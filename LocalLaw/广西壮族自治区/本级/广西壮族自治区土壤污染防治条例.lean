import Std

/- 《广西壮族自治区土壤污染防治条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土壤污染防治条例»

/- 原文
第二十条　单位和个人拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的，应当制定包括应急措施在内的土壤污染防治工作方案，在拆除活动实施十五日前报所在地设区的市人民政府生态环境、工业和信息化主管部门备案，并按照备案的土壤污染防治工作方案实施拆除。
-/

/- 第二款。以拆除日和备案日计算十五日提前期限，核对应急措施、两部门备案和按备案方案实施。 -/
def keyUnitDismantlingCompliant (filingDay demolitionDay : Nat)
    (includesEmergencyMeasures filedWithEcology filedWithIndustry followsFiledPlan : Bool) : Prop :=
  filingDay + 15 ≤ demolitionDay ∧ includesEmergencyMeasures = true ∧
    filedWithEcology = true ∧ filedWithIndustry = true ∧ followsFiledPlan = true

theorem keyUnitDismantlingAtFifteenDays (filingDay : Nat) :
    keyUnitDismantlingCompliant filingDay (filingDay + 15) true true true true := by
  simp [keyUnitDismantlingCompliant]

example : keyUnitDismantlingCompliant 2 18 true true true true := by
  unfold keyUnitDismantlingCompliant
  decide

example : ¬ keyUnitDismantlingCompliant 2 16 true true true true := by
  unfold keyUnitDismantlingCompliant
  decide

example : ¬ keyUnitDismantlingCompliant 2 18 true true false true := by
  unfold keyUnitDismantlingCompliant
  decide

/- 原文
第四十五条　下列建设用地地块，土地使用权人应当按照规定进行土壤污染状况调查并形成调查报告：
（一）用途拟变更为住宅、公共管理与公共服务用地的；
（二）土壤污染重点监管单位生产经营用地拟变更土地用途或者土地使用权拟收回、转让的；
（三）土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的；
（四）法律法规规定的其他建设用地地块。
-/

/- 建设用地调查及报告的触发情形。拟改为列举用途、重点监管单位生产经营用地特定变动、有证据表明存在污染风险、法律法规另有规定，任一情形触发。 -/
def constructionLandSurveyRequired (listedNewUse keyUnitOperatingLand useChange
    rightsRecovered rightsTransferred riskIndicated otherStatutoryGround : Bool) : Prop :=
  listedNewUse = true ∨
    (keyUnitOperatingLand = true ∧
      (useChange = true ∨ rightsRecovered = true ∨ rightsTransferred = true)) ∨
    riskIndicated = true ∨ otherStatutoryGround = true

theorem keyUnitLandChangeTriggersSurvey (change recovery transfer : Bool)
    (h : change = true ∨ recovery = true ∨ transfer = true) :
    constructionLandSurveyRequired false true change recovery transfer false false := by
  exact Or.inr (Or.inl ⟨rfl, h⟩)

example : constructionLandSurveyRequired false false false false false true false := by
  unfold constructionLandSurveyRequired
  decide

example : ¬ constructionLandSurveyRequired false false true false true false false := by
  unfold constructionLandSurveyRequired
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土壤污染防治条例»
