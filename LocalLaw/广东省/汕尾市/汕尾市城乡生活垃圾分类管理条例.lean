import Std

/- 《汕尾市城乡生活垃圾分类管理条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-10-14
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市城乡生活垃圾分类管理条例»

/- 原文
第三条　城乡生活垃圾分类管理遵循政府推动、城乡统筹、属地管理、全民参与、因地制宜、简便易行的原则，实行生活垃圾减量化、资源化、无害化控制和管理。
-/

/- 生活垃圾管理的三个控制方向。城乡生活垃圾分类实行减量化、资源化、无害化控制和管理。 -/
def coversWasteControlGoals (reduction recovery harmlessness : Bool) : Bool :=
  reduction && recovery && harmlessness
theorem omittingHarmlessnessLeavesIncompleteCoverage (reduction recovery : Bool) : coversWasteControlGoals reduction recovery false = false := by
  cases reduction <;> cases recovery <;> rfl
example : coversWasteControlGoals true true true = true := by decide
example : coversWasteControlGoals true true false = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市城乡生活垃圾分类管理条例»
