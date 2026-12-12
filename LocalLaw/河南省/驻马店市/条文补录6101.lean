import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十三条（节选）　在乡村文明建设中，应当遵守下列行为规范：（一）保持房前屋后整洁，不得占用巷道堆放垃圾、土石、柴草等杂物；（二）及时收集生产生活垃圾，妥善处置畜禽粪污等废弃物；
列举前两项分别核对
-/
def check_106b3a7d4343_13 : Rule :=
  ⟨"在乡村文明建设中，应当遵守下列行为规范", .must, "保持房前屋后整洁，不得占用巷道堆放垃圾、土石、柴草等杂物", "及时收集生产生活垃圾，妥善处置畜禽粪污等废弃物"⟩
theorem rule_106b3a7d4343_13 (e : Evidence) (i : Position) :
    review check_106b3a7d4343_13 e i = .fulfilled ↔
    e.applies check_106b3a7d4343_13 i (words check_106b3a7d4343_13 i) = .yes ∧
    e.fact check_106b3a7d4343_13 i (words check_106b3a7d4343_13 i) = .yes :=
  positive_iff check_106b3a7d4343_13 e i
example : tests check_106b3a7d4343_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
