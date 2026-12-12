import Std

/- 《上海市居民委员会工作条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-05-15
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
-/

namespace LocalLaw.«上海市».«上海市居民委员会工作条例»

/- 原文
第十八条　街道办事处、乡镇人民政府应当建立健全居民委员会工作评价机制，提高居民评价的权重，以居民知晓度、参与度、满意度为重点，评价居民委员会及其成员的工作。
居民委员会及其成员应当接受居民会议对其履职情况的民主评议，听取居民意见，每年不得少于一次。
-/

/- 居民委员会及其成员接受居民会议民主评议的年度频次。年度内民主评议至少一次。 -/
def annualReviewMinimumMet (reviewCount : Nat) : Prop :=
  1 ≤ reviewCount

theorem annualReviewMinimumMetBySuccessor (earlierCount : Nat) :
    annualReviewMinimumMet (earlierCount + 1) := by
  unfold annualReviewMinimumMet
  exact Nat.succ_le_succ (Nat.zero_le earlierCount)

example : annualReviewMinimumMet 1 := by
  unfold annualReviewMinimumMet
  decide

example : ¬ annualReviewMinimumMet 0 := by
  unfold annualReviewMinimumMet
  decide

/- 原文
第三十条　居民委员会应当通过多种形式收集居民的意见和建议，对居民反映的问题及时协调处理；无法协调处理的，应当及时向街道办事处、乡镇人民政府或者相关政府职能部门报告。
-/

/- 居民委员会对居民反映问题的协调处理与报告。问题无法协调处理时，及时向街道办事处、乡镇人民政府或者相关政府职能部门报告。 -/
def residentIssueReportingMet
    (raisedByResidents canResolve timelyReportToSpecifiedAuthority : Bool) : Bool :=
  !raisedByResidents || canResolve || timelyReportToSpecifiedAuthority

theorem unresolvedIssueNeedsTimelyReport (timelyReport : Bool) :
    residentIssueReportingMet true false timelyReport = timelyReport := by
  rfl

example : residentIssueReportingMet true false true = true := by decide
example : residentIssueReportingMet true false false = false := by decide

end LocalLaw.«上海市».«上海市居民委员会工作条例»
