import Std

/- 《南充市朱德纪念地保护条例》
南充市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
-/

namespace LocalLaw.«四川省».«南充市».«南充市朱德纪念地保护条例»

/- 原文
第十条　朱德纪念地依据资源保护价值和实际保护需求，划分为一级、二级、三级保护区。
-/

/- 朱德纪念地保护区的分级与划分依据。按资源保护价值和实际保护需求划分一级、二级和三级保护区。 -/
def art10ValidDesignation (level : Nat) (valueConsidered needConsidered : Bool) : Prop :=
  1 ≤ level ∧ level ≤ 3 ∧ valueConsidered = true ∧ needConsidered = true

theorem art10_valid_designation_uses_both_factors {level : Nat}
    {valueConsidered needConsidered : Bool}
    (h : art10ValidDesignation level valueConsidered needConsidered) :
    valueConsidered = true ∧ needConsidered = true :=
  h.2.2

example : art10ValidDesignation 3 true true := by unfold art10ValidDesignation; decide
example : ¬ art10ValidDesignation 4 true true := by unfold art10ValidDesignation; decide

/- 原文
第十二条　二级保护区应当限制建设，建设项目应当符合规划要求，其形态、高度、体量、风格及色彩，应当与朱德纪念地的整体环境和历史风貌相协调。
-/

/- 二级保护区建设项目的规划与协调条件。二级保护区限制建设，建设项目须符合规划且其形态、高度、体量、风格和色彩均与整体环境及历史风貌协调。 -/
def art12ProjectMeetsConditions (planned form height volume style color : Bool) : Prop :=
  planned = true ∧ form = true ∧ height = true ∧ volume = true ∧ style = true ∧ color = true

theorem art12_project_requires_plan_and_height {planned form height volume style color : Bool}
    (h : art12ProjectMeetsConditions planned form height volume style color) :
    planned = true ∧ height = true :=
  ⟨h.1, h.2.2.1⟩

example : art12ProjectMeetsConditions true true true true true true := by
  unfold art12ProjectMeetsConditions
  decide

example : ¬ art12ProjectMeetsConditions true true false true true true := by
  unfold art12ProjectMeetsConditions
  decide

end LocalLaw.«四川省».«南充市».«南充市朱德纪念地保护条例»
