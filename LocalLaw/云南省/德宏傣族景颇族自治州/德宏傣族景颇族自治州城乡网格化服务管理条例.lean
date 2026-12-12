import Std

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2025-11-29，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州城乡网格化服务管理条例»

/- 原文
第十九条　网格服务管理事项实行准入和退出的动态调整机制。
对需要调整的网格服务管理事项，自治州、县（市）网格化工作机构应当组织相关专家、部门调研论证、评估审核。自治州、县（市）网格化工作机构应当根据评估审核的意见，对网格服务管理事项进行调整，报经批准并向社会公布后实施。
任何单位和个人不得要求网格员办理超出事项清单范围的工作事项，法律、法规另有规定的除外。
-/

/- 事项调整实施程序。按论证评估、批准和公布要求核对调整 -/
def adjustmentReady (reviewed followsReview approved published : Bool) : Bool :=
  reviewed && followsReview && approved && published

theorem adjustment_requires_approval_and_publication (r f a p : Bool)
    (h : adjustmentReady r f a p = true) : a = true ∧ p = true := by
  cases r <;> cases f <;> cases a <;> cases p <;> simp_all [adjustmentReady]

example : adjustmentReady true true true true = true := by decide
example : adjustmentReady true true true false = false := by decide

/- 原文
第二十四条　自治州、县（市）人民政府应当将网格化服务管理工作经费列入同级财政预算。
县（市）网格化工作机构应当为网格化服务管理人员配备必要的装备、设备，提供相应的工作条件。
村（社区）按照相关规定，可以将集体经济收益用于补助网格化服务管理工作经费。
-/

/- 自治州及县市工作经费预算。分别核对自治州和县市是否在同级预算中安排工作经费 -/
def gridBudgetsCovered (prefectureBudget countyBudget : Bool) : Bool :=
  prefectureBudget && countyBudget

theorem grid_budget_required_at_both_levels (prefecture county : Bool) :
    gridBudgetsCovered prefecture county = true ↔
      prefecture = true ∧ county = true := by
  cases prefecture <;> cases county <;> decide

example : gridBudgetsCovered true true = true := by decide
example : gridBudgetsCovered true false = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州城乡网格化服务管理条例»
