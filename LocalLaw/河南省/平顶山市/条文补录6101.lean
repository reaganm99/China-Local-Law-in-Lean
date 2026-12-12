import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第十八条（节选）　市场监督管理主管部门应当对下列电梯实施重点监督检查：（一）使用年限超过十五年的电梯；（二）故障频发或者被多次投诉的电梯；
列举前两项分别核对
-/
def check_9e69ad47517e_18 : Rule :=
  ⟨"市场监督管理主管部门应当对下列电梯实施重点监督检查", .must, "使用年限超过十五年的电梯", "故障频发或者被多次投诉的电梯"⟩
theorem rule_9e69ad47517e_18 (e : Evidence) (i : Position) :
    review check_9e69ad47517e_18 e i = .fulfilled ↔
    e.applies check_9e69ad47517e_18 i (words check_9e69ad47517e_18 i) = .yes ∧
    e.fact check_9e69ad47517e_18 i (words check_9e69ad47517e_18 i) = .yes :=
  positive_iff check_9e69ad47517e_18 e i
example : tests check_9e69ad47517e_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
