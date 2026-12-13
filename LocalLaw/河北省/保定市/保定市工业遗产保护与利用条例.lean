import Std

/- 《保定市工业遗产保护与利用条例》
保定市人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
-/

namespace LocalLaw.«河北省».«保定市».«保定市工业遗产保护与利用条例»

/- 原文
第十四条　工业遗存的所有权人、管理人或者使用人可以向文物行政主管部门申报工业遗产，其他单位或者个人可以向文物行政主管部门推荐工业遗产。
-/

/- 申报与推荐主体。工业遗存的所有权人、管理人或使用人可以申报，其他单位或个人可以推荐 -/
inductive SiteRole where
  | owner
  | manager
  | user
  | other
  deriving DecidableEq

def canApply (role : SiteRole) : Bool :=
  match role with
  | .owner | .manager | .user => true
  | .other => false

def canRecommend (role : SiteRole) : Bool :=
  decide (role = .other)

theorem managerCanApplyAndOthersCanRecommend :
    canApply .manager = true ∧ canRecommend .other = true := by decide

example : canApply .user = true := by decide
example : canApply .other = false := by decide

/- 原文
第二十九条　不可移动的工业遗产权属变更的，工业遗产所有权人应当将变更情况书面报告市文物行政主管部门。
-/

/- 不可移动工业遗产的权属变更。不可移动工业遗产权属变更时，所有权人应向市文物行政主管部门书面报告 -/
def ownerMustReportInWritingToCityAuthority (immovable ownershipChanged : Bool) : Bool :=
  immovable && ownershipChanged

theorem changedImmovableOwnershipRequiresReport (immovable ownershipChanged : Bool)
    (hImmovable : immovable = true) (hChange : ownershipChanged = true) :
    ownerMustReportInWritingToCityAuthority immovable ownershipChanged = true := by
  simp [ownerMustReportInWritingToCityAuthority, hImmovable, hChange]

example : ownerMustReportInWritingToCityAuthority true true = true := by decide
example : ownerMustReportInWritingToCityAuthority false true = false := by decide
example : ownerMustReportInWritingToCityAuthority true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市工业遗产保护与利用条例»
