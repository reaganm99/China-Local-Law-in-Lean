import Std

/-
《北京市测绘条例》 · 2003年10月17日通过
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
-/

namespace LocalLaw.«北京市».«测绘»

/- 原文
第二十六条
在本市从事测绘活动的专业技术人员应当具备国家规定的相应执业资格条件。

测绘人员进行测绘活动时，应当持有国家统一制作的测绘作业证件。市测绘行政主管部门负责本市测绘作业证件的审核、发放和监督管理。

测绘单位需要进入机关、团体、企业事业单位进行测绘活动的，应当提前5日书面告知有关单位。有关单位和个人应当协助和配合测绘人员依法进行测绘活动。
-/

-- 仅判断第三款中测绘单位进入所列单位时对有关单位的提前书面告知义务。
@[reducible]
def entryNoticeMeetsArticle (daysBeforeEntry : Nat) (isWritten : Bool) : Prop :=
  5 ≤ daysBeforeEntry ∧ isWritten = true

theorem writtenNoticeRequiresFiveDays (days : Nat) :
    entryNoticeMeetsArticle days true ↔ 5 ≤ days := by
  simp [entryNoticeMeetsArticle]

example : entryNoticeMeetsArticle 5 true := by decide
example : ¬ entryNoticeMeetsArticle 4 true := by decide
example : ¬ entryNoticeMeetsArticle 5 false := by decide

/- 原文
第三十二条
使用财政资金的测绘项目，批准立项前有关部门应当征求市测绘行政主管部门的意见，有适宜测绘成果的，应当充分利用已有的测绘成果，避免重复测绘。
-/

-- 限于使用财政资金的测绘项目。已有成果是否适宜由调用方核实。
@[reducible]
def fundedProjectMeetsArticle (consultedBeforeApproval suitable fullyReused : Bool) : Prop :=
  consultedBeforeApproval = true ∧ (suitable = true → fullyReused = true)

theorem suitableResultsRequireReuse (consulted reused : Bool) :
    fundedProjectMeetsArticle consulted true reused ↔ consulted = true ∧ reused = true := by
  simp [fundedProjectMeetsArticle]

example : fundedProjectMeetsArticle true true true := by decide
example : ¬ fundedProjectMeetsArticle true true false := by decide
example : fundedProjectMeetsArticle true false false := by decide
example : ¬ fundedProjectMeetsArticle false false false := by decide

end LocalLaw.«北京市».«测绘»
