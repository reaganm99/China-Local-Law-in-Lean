import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三十七条（节选）　向省人大常委会报请批准的文件应当包括：（一）常务委员会关于报请批准的报告；（二）制定或者修改或者废止法规的决定；
列举前两项分别核对
-/
def check_820c4fada633_37 : Rule :=
  ⟨"向省人大常委会报请批准的文件应当包括", .must, "常务委员会关于报请批准的报告", "制定或者修改或者废止法规的决定"⟩
theorem rule_820c4fada633_37 (e : Evidence) (i : Position) :
    review check_820c4fada633_37 e i = .fulfilled ↔
    e.applies check_820c4fada633_37 i (words check_820c4fada633_37 i) = .yes ∧
    e.fact check_820c4fada633_37 i (words check_820c4fada633_37 i) = .yes :=
  positive_iff check_820c4fada633_37 e i
example : tests check_820c4fada633_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
