import Std

/- 《哈密市水资源保护条例》
哈密市人民代表大会常务委员会 · 索引公布日 2019-12-20，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市水资源保护条例»

/- 原文
第二十五条　市、区（县）水行政部门对取用水总量达到或者超过总量控制指标的区域，暂停审批新增取水项目；对取用水总量接近控制指标的区域，限制审批新增取水项目。
-/

/- 市、区（县）水行政部门审批新增取水项目。区域取用水总量达到或者超过总量控制指标时暂停审批。低于指标但已认定接近指标时限制审批。接近指标的认定作为输入。 -/
inductive NewWithdrawalApprovalRule where
  | suspendApproval
  | restrictApproval
  | noMeasureUnderArticle25
  deriving DecidableEq

def newWithdrawalApprovalRule (total limit : Nat) (nearLimit : Bool) :
    NewWithdrawalApprovalRule :=
  if limit ≤ total then .suspendApproval
  else if nearLimit then .restrictApproval
  else .noMeasureUnderArticle25

theorem approvalSuspendedAtOrAboveLimit (total limit : Nat) (nearLimit : Bool)
    (atOrAbove : limit ≤ total) :
    newWithdrawalApprovalRule total limit nearLimit = .suspendApproval := by
  simp [newWithdrawalApprovalRule, atOrAbove]

example : newWithdrawalApprovalRule 100 100 false = .suspendApproval := by decide
example : newWithdrawalApprovalRule 101 100 true = .suspendApproval := by decide
example : newWithdrawalApprovalRule 99 100 true = .restrictApproval := by decide
example : newWithdrawalApprovalRule 60 100 false ≠ .suspendApproval := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市水资源保护条例»
