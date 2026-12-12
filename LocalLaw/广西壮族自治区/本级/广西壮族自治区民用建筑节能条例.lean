import Std

/- 《广西壮族自治区民用建筑节能条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区民用建筑节能条例»

/- 原文
第七条　县级以上人民政府住房城乡建设主管部门应当参与固定资产投资项目中的民用建筑节能评估文件审查工作。经审查不符合民用建筑节能强制性标准的，建设单位不得开工建设；已经建成的，不得投入生产、使用。政府投资项目不符合节能强制性标准的，依法负责项目审批的机关不得批准建设。
-/

/- 第七条第二、三句。经审查不符合民用建筑节能强制性标准的项目，按建设阶段适用开工或投产使用禁令。政府投资项目不符合节能强制性标准的，审批机关不得批准建设。 -/
structure Art7Restrictions where
  barStart : Bool
  barOperationOrUse : Bool
  barApproval : Bool
  deriving DecidableEq

def art7Restrictions (reviewFoundNoncompliance completed governmentInvestment energyNoncompliance : Bool) :
    Art7Restrictions :=
  ⟨reviewFoundNoncompliance && !completed, reviewFoundNoncompliance && completed,
    governmentInvestment && energyNoncompliance⟩

theorem reviewedPublicProjectRestrictions (completed : Bool) :
    art7Restrictions true completed true true = ⟨!completed, completed, true⟩ := by
  cases completed <;> rfl

example : art7Restrictions true false true true = ⟨true, false, true⟩ := by decide
example : art7Restrictions false true true false = ⟨false, false, false⟩ := by decide

/- 原文
第二十七条　城市规划区内新建民用建筑应当按照绿色建筑标准进行建设。
使用财政性资金投资建设的国家机关办公建筑和大型公共建筑应当按照二星级以上绿色建筑标准进行建设。
鼓励其他民用建筑按照绿色建筑标准进行建设。
-/

/- 第二十七条第二句。使用财政性资金投资建设的国家机关办公建筑和大型公共建筑，应当达到二星级以上绿色建筑标准。 -/
def art27StarRequirementMet
    (fiscalFunds governmentOffice largePublic : Bool) (stars : Nat) : Prop :=
  (fiscalFunds = true ∧ (governmentOffice = true ∨ largePublic = true)) → 2 ≤ stars

theorem fundedLargePublicBuildingStarThreshold (office : Bool) (stars : Nat) :
    art27StarRequirementMet true office true stars ↔ 2 ≤ stars := by
  constructor
  · intro meets
    exact meets ⟨rfl, Or.inr rfl⟩
  · intro starsMeet _
    exact starsMeet

example : art27StarRequirementMet true false true 2 := by
  unfold art27StarRequirementMet
  decide

example : ¬ art27StarRequirementMet true true false 1 := by
  unfold art27StarRequirementMet
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区民用建筑节能条例»
