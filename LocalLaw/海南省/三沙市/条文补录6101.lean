import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十四条（节选）　管理责任人应当承担下列责任：（一）开展生活垃圾分类知识宣传，指导生活垃圾分类投放，派发或者张贴生活垃圾分类标准、指南、方法等宣传资料；（二）按照分类方法、分类标识设置生活垃圾分类收集容器，并保持生活垃圾分类收集容器正常使用；
列举前两项分别核对
-/
def check_1ce80707bce2_14 : Rule :=
  ⟨"管理责任人应当承担下列责任", .must, "开展生活垃圾分类知识宣传，指导生活垃圾分类投放，派发或者张贴生活垃圾分类标准、指南、方法等宣传资料", "按照分类方法、分类标识设置生活垃圾分类收集容器，并保持生活垃圾分类收集容器正常使用"⟩
theorem rule_1ce80707bce2_14 (e : Evidence) (i : Position) :
    review check_1ce80707bce2_14 e i = .fulfilled ↔
    e.applies check_1ce80707bce2_14 i (words check_1ce80707bce2_14 i) = .yes ∧
    e.fact check_1ce80707bce2_14 i (words check_1ce80707bce2_14 i) = .yes :=
  positive_iff check_1ce80707bce2_14 e i
example : tests check_1ce80707bce2_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
