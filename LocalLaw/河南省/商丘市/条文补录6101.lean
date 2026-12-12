import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第八条（节选）　商丘古城保护对象包括下列内容：（一）文物、地下文物埋藏区；（二）历史文化街区、历史街巷、历史建筑、工业遗产、地名文化遗产等；
列举前两项归类核对
-/
def check_a385226236e7_8 : Rule :=
  ⟨"商丘古城保护对象包括下列内容", .member, "文物、地下文物埋藏区", "历史文化街区、历史街巷、历史建筑、工业遗产、地名文化遗产等"⟩
theorem rule_a385226236e7_8 (e : Evidence) (i : Position) :
    review check_a385226236e7_8 e i = .listed ↔
    e.applies check_a385226236e7_8 i (words check_a385226236e7_8 i) = .yes ∧
    e.fact check_a385226236e7_8 i (words check_a385226236e7_8 i) = .yes :=
  positive_iff check_a385226236e7_8 e i
example : tests check_a385226236e7_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第九条（节选）　对归德府古城实施保护性整理，保持原有古城肌理，恢复外圆内方城郭格局，主要整理内容包括：（一）拆除占压城墙、城湖、城郭的各类建筑物、堆积物，恢复城墙、城湖和城郭历史原貌；（二）整理拓展城湖水面，恢复水域历史状态；
列举前两项归类核对
-/
def check_a385226236e7_9 : Rule :=
  ⟨"对归德府古城实施保护性整理，保持原有古城肌理，恢复外圆内方城郭格局，主要整理内容包括", .member, "拆除占压城墙、城湖、城郭的各类建筑物、堆积物，恢复城墙、城湖和城郭历史原貌", "整理拓展城湖水面，恢复水域历史状态"⟩
theorem rule_a385226236e7_9 (e : Evidence) (i : Position) :
    review check_a385226236e7_9 e i = .listed ↔
    e.applies check_a385226236e7_9 i (words check_a385226236e7_9 i) = .yes ∧
    e.fact check_a385226236e7_9 i (words check_a385226236e7_9 i) = .yes :=
  positive_iff check_a385226236e7_9 e i
example : tests check_a385226236e7_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
