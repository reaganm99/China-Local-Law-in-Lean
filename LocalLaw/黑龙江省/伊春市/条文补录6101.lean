import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第四十七条（节选）　市、县（市）城乡规划主管部门应当对下列情况进行监督检查：（一）城乡规划的编制、修改、审批、备案情况；（二）城市设计的编制、实施情况；
列举前两项分别核对
-/
def check_e661935c6fa3_47 : Rule :=
  ⟨"市、县（市）城乡规划主管部门应当对下列情况进行监督检查", .must, "城乡规划的编制、修改、审批、备案情况", "城市设计的编制、实施情况"⟩
theorem rule_e661935c6fa3_47 (e : Evidence) (i : Position) :
    review check_e661935c6fa3_47 e i = .fulfilled ↔
    e.applies check_e661935c6fa3_47 i (words check_e661935c6fa3_47 i) = .yes ∧
    e.fact check_e661935c6fa3_47 i (words check_e661935c6fa3_47 i) = .yes :=
  positive_iff check_e661935c6fa3_47 e i
example : tests check_e661935c6fa3_47 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
