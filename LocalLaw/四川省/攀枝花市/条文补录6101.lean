import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第六条（节选）　自然保护区管理机构的主要职责是：（一）宣传、贯彻执行有关自然保护的法律、法规和方针政策；（二）制定自然保护区的各项管理制度，组织实施自然保护区的总体规划和相关专项规划、管理计划，统一协调管理自然保护区；
列举前两项归类核对
-/
def check_b63c04058019_6 : Rule :=
  ⟨"自然保护区管理机构的主要职责是", .member, "宣传、贯彻执行有关自然保护的法律、法规和方针政策", "制定自然保护区的各项管理制度，组织实施自然保护区的总体规划和相关专项规划、管理计划，统一协调管理自然保护区"⟩
theorem rule_b63c04058019_6 (e : Evidence) (i : Position) :
    review check_b63c04058019_6 e i = .listed ↔
    e.applies check_b63c04058019_6 i (words check_b63c04058019_6 i) = .yes ∧
    e.fact check_b63c04058019_6 i (words check_b63c04058019_6 i) = .yes :=
  positive_iff check_b63c04058019_6 e i
example : tests check_b63c04058019_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
