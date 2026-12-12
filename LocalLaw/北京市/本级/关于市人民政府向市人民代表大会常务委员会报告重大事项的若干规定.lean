import Std

/-
《关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定》 · 1996年10月17日北京市第十届人民代表大会常务委员会第三十一次会议通过
https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyN2Q4MDI4ZDE2ZmM%3D
-/

namespace LocalLaw.«北京市».«重大事项报告»

/- 原文 · 第二条
第二条
市人民政府根据本市经济和社会发展的需要对城市总体规划进行局部调整，应当报市人大常委会备案；对总体布局作重大变更的，须经市人大常委会审查同意后报国务院审批。
-/

/-- 市人民政府拟作的变更类型由外部认定。 -/
inductive PlanChange where
  | partialAdjustment
  | majorLayoutChange
  deriving DecidableEq

inductive ProcedureStep where
  | fileWithMunicipalStandingCommittee
  | obtainMunicipalStandingCommitteeConsent
  | submitToStateCouncilForApproval
  deriving DecidableEq

/-- 按第二条列出市人民政府须走的程序，列表顺序表示先后。 -/
def requiredSteps : PlanChange → List ProcedureStep
  | .partialAdjustment => [.fileWithMunicipalStandingCommittee]
  | .majorLayoutChange =>
      [.obtainMunicipalStandingCommitteeConsent, .submitToStateCouncilForApproval]

theorem majorChangeRequiresPriorConsent (change : PlanChange) :
    requiredSteps change =
        [.obtainMunicipalStandingCommitteeConsent, .submitToStateCouncilForApproval] ↔
      change = .majorLayoutChange := by
  cases change <;> simp [requiredSteps]

example : requiredSteps .partialAdjustment = [.fileWithMunicipalStandingCommittee] := rfl

example : requiredSteps .majorLayoutChange ≠ [.fileWithMunicipalStandingCommittee] := by
  decide

example : requiredSteps .majorLayoutChange ≠
    [.submitToStateCouncilForApproval, .obtainMunicipalStandingCommitteeConsent] := by
  decide

end LocalLaw.«北京市».«重大事项报告»
