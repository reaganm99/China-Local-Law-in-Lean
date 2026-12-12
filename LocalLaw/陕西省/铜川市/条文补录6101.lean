import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十八条（节选）　生活垃圾分类收集、运输单位应当遵守以下规定：（一）使用专用车辆分类收集、运输生活垃圾，专用车辆应当清晰标示所收集、运输生活垃圾的类别，车辆保持密闭、完好和整洁；（二）按照规定的时间、频次、路线和要求分类收集、运输生活垃圾，不得随意倾倒、堆放、沿途丢弃、遗撒或者滴漏污水；
列举前两项分别核对
-/
def check_b3e9e3a88205_38 : Rule :=
  ⟨"生活垃圾分类收集、运输单位应当遵守以下规定", .must, "使用专用车辆分类收集、运输生活垃圾，专用车辆应当清晰标示所收集、运输生活垃圾的类别，车辆保持密闭、完好和整洁", "按照规定的时间、频次、路线和要求分类收集、运输生活垃圾，不得随意倾倒、堆放、沿途丢弃、遗撒或者滴漏污水"⟩
theorem rule_b3e9e3a88205_38 (e : Evidence) (i : Position) :
    review check_b3e9e3a88205_38 e i = .fulfilled ↔
    e.applies check_b3e9e3a88205_38 i (words check_b3e9e3a88205_38 i) = .yes ∧
    e.fact check_b3e9e3a88205_38 i (words check_b3e9e3a88205_38 i) = .yes :=
  positive_iff check_b3e9e3a88205_38 e i
example : tests check_b3e9e3a88205_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
