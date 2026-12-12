import Std

/-
《北京市统计条例》 · 2015年11月27日通过，2016年1月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
-/

namespace LocalLaw.«北京市».«统计»

/- 原文
第十六条
地方统计调查项目组织实施机关应当在项目完成之日起30个工作日内，将调查结果和相关资料报送地方统计调查项目审批机关。
-/

-- 限于地方统计调查项目完成后向审批机关报送本条规定的材料。
@[reducible]
def submissionMeetsArticle
    (elapsedWorkdays : Nat) (resultsSent materialsSent sentToApprover : Bool) : Prop :=
  elapsedWorkdays ≤ 30 ∧ resultsSent = true ∧ materialsSent = true ∧ sentToApprover = true

theorem submissionDeadlineBoundary :
    submissionMeetsArticle 30 true true true ∧ ¬ submissionMeetsArticle 31 true true true := by
  decide

example : submissionMeetsArticle 12 true true true := by decide
example : ¬ submissionMeetsArticle 12 true false true := by decide
example : ¬ submissionMeetsArticle 12 true true false := by decide

end LocalLaw.«北京市».«统计»
