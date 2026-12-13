import Std

/- 《南充市城镇环境卫生管理条例》
南充市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
-/

namespace LocalLaw.«四川省».«南充市».«南充市城镇环境卫生管理条例»

/- 原文
第三十四条　工业垃圾、医疗垃圾及其他有毒、有害废弃物，按照国家规定的标准分类处置。
-/

/- 列举三类废弃物的分类处置行政要求。工业垃圾、医疗垃圾及其他有毒有害废弃物须按国家规定标准分类处置。以布尔值抽象记录是否合规。 -/
inductive Art34Waste where
  | industrial
  | medical
  | otherToxicOrHarmful
  | unlisted
  deriving DecidableEq

def art34PassesRequirement (kind : Art34Waste) (classifiedByNationalStandard : Bool) : Bool :=
  match kind with
  | .industrial | .medical | .otherToxicOrHarmful => classifiedByNationalStandard
  | .unlisted => true

theorem coveredWasteFailsWithoutStandard (kind : Art34Waste)
    (covered : kind ≠ .unlisted) : art34PassesRequirement kind false = false := by
  cases kind <;> simp_all [art34PassesRequirement]

example : art34PassesRequirement .industrial true = true := by decide
example : art34PassesRequirement .medical false = false := by decide
example : art34PassesRequirement .otherToxicOrHarmful false = false := by decide
example : art34PassesRequirement .unlisted false = true := by decide

/- 原文
第五十二条　本条例自2017年12月1日起。
-/

/- 条文所载起算日期。以有效公历日期的年月日整数编码比较，起点为2017年12月1日。 -/
def art52ReachedStatedStart (calendarDateCode : Nat) : Prop :=
  20171201 ≤ calendarDateCode

theorem statedStartIncludesFirstDayExcludesPredecessor :
    art52ReachedStatedStart 20171201 ∧ ¬ art52ReachedStatedStart 20171130 := by
  unfold art52ReachedStatedStart
  decide

example : art52ReachedStatedStart 20171201 := by
  unfold art52ReachedStatedStart
  decide
example : ¬ art52ReachedStatedStart 20171130 := by
  unfold art52ReachedStatedStart
  decide

end LocalLaw.«四川省».«南充市».«南充市城镇环境卫生管理条例»
