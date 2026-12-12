import Std

/-
《北京国际科技创新中心建设条例》 · 2024年1月25日通过，2024年3月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
-/

namespace LocalLaw.«北京市».«国际科技创新中心»

/- 原文
第五十条　市科学技术部门会同有关部门建立科技项目综合管理平台，对财政性资金设立的科技项目加强统筹管理；合理设置科技项目申报条件，不得将职称、论文、奖项等作为申报的限制性条件。

市科学技术、财政等部门应当健全财政性资金设立的科技项目经费管理使用制度，推行经费包干制、预算加负面清单等方式，扩大经费管理使用自主权，完善经费跨境使用和管理机制。

对市财政性资金设立的科技项目，市财政部门、审计机关以及项目管理部门、单位主管部门应当创新经费管理和审计监督方式，避免重复性检查和评估。
-/

-- 只判断第一款所列三类申报限制，其他限制和管理职责不在模型范围内。
@[reducible]
def avoidsListedApplicationBars (requiresTitle requiresPaper requiresAward : Bool) : Prop :=
  requiresTitle = false ∧ requiresPaper = false ∧ requiresAward = false

theorem listedApplicationBarIsForbidden (title paper award : Bool)
    (h : title = true ∨ paper = true ∨ award = true) :
    ¬ avoidsListedApplicationBars title paper award := by
  rintro ⟨noTitle, noPaper, noAward⟩
  rcases h with h | h | h
  · simp_all
  · simp_all
  · simp_all

example : avoidsListedApplicationBars false false false := by decide
example : ¬ avoidsListedApplicationBars false true false := by decide
example : ¬ avoidsListedApplicationBars true false false := by decide
example : ¬ avoidsListedApplicationBars false false true := by decide

end LocalLaw.«北京市».«国际科技创新中心»
