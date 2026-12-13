import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第十三条（节选）　生活垃圾分类收集、运输单位应当遵守以下规定：（一）配备符合要求的专用车辆和人员，车辆应当密闭、整洁、完好、防渗漏，并标明生活垃圾类别标志；（二）按照生活垃圾类别、数量、作业时间等要求，将生活垃圾运输至集中收集设施或者符合规定的转运设施，不得混装混运，不得随意倾倒、堆放、丢弃、抛撒、滴漏、遗撒或者焚烧生活垃圾；
按引导语核对前两项的归属
-/
def check_d22a4a909097_13 : Rule :=
  ⟨"生活垃圾分类收集、运输单位应当遵守以下规定", .member, "配备符合要求的专用车辆和人员，车辆应当密闭、整洁、完好、防渗漏，并标明生活垃圾类别标志", "按照生活垃圾类别、数量、作业时间等要求，将生活垃圾运输至集中收集设施或者符合规定的转运设施，不得混装混运，不得随意倾倒、堆放、丢弃、抛撒、滴漏、遗撒或者焚烧生活垃圾"⟩
theorem rule_d22a4a909097_13 (e : Evidence) (i : Position) :
    review check_d22a4a909097_13 e i = .listed ↔
    e.applies check_d22a4a909097_13 i (words check_d22a4a909097_13 i) = .yes ∧
    e.fact check_d22a4a909097_13 i (words check_d22a4a909097_13 i) = .yes :=
  positive_iff check_d22a4a909097_13 e i
example : tests check_d22a4a909097_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
