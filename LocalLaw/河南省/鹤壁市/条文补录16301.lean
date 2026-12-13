import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第十三条（节选）　公民应当文明生活，遵守以下规定：（一）不从建筑物、构筑物内向外抛掷物品；（二）节约使用水、电、油、气等资源；
按引导语核对前两项义务
-/
def check_7ba15b4c85b7_13 : Rule :=
  ⟨"公民应当文明生活，遵守以下规定", .must, "不从建筑物、构筑物内向外抛掷物品", "节约使用水、电、油、气等资源"⟩
theorem rule_7ba15b4c85b7_13 (e : Evidence) (i : Position) :
    review check_7ba15b4c85b7_13 e i = .fulfilled ↔
    e.applies check_7ba15b4c85b7_13 i (words check_7ba15b4c85b7_13 i) = .yes ∧
    e.fact check_7ba15b4c85b7_13 i (words check_7ba15b4c85b7_13 i) = .yes :=
  positive_iff check_7ba15b4c85b7_13 e i
example : tests check_7ba15b4c85b7_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
