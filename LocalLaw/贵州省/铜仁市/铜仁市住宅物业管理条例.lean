import Std

/- 《铜仁市住宅物业管理条例》
铜仁市人民代表大会 · 索引公布日 2024-08-01，施行日 2024-08-02
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市住宅物业管理条例»

/- 原文
第十七条　具备条件的住宅小区，业主可以约定业主委员会工作费用和业主委员会成员工作补贴，其经费从公共收益中列支或者由全体业主分摊，具体由管理规约明确。
-/

/- 业主委员会工作费用与成员补贴。具备条件的小区可由业主约定费用或补贴，从公共收益列支或由全体业主分摊，并由管理规约明确 -/
inductive FundingSource where
  | publicProceeds
  | allOwnersShare
  | other
  deriving DecidableEq

def permittedArrangement (eligible agreed specifiedInRules : Prop)
    (source : FundingSource) : Prop :=
  eligible ∧ agreed ∧ specifiedInRules ∧
    (source = .publicProceeds ∨ source = .allOwnersShare)

theorem approvedFundingUsesAuthorizedSource (eligible agreed specifiedInRules : Prop)
    (source : FundingSource)
    (h : permittedArrangement eligible agreed specifiedInRules source) :
    source = .publicProceeds ∨ source = .allOwnersShare :=
  h.2.2.2

example : permittedArrangement True True True .publicProceeds := by
  unfold permittedArrangement
  decide

example : permittedArrangement True True True .allOwnersShare := by
  unfold permittedArrangement
  decide

example : ¬ permittedArrangement True True False .publicProceeds := by
  unfold permittedArrangement
  decide

example : ¬ permittedArrangement True True True .other := by
  unfold permittedArrangement
  decide

end LocalLaw.«贵州省».«铜仁市».«铜仁市住宅物业管理条例»
