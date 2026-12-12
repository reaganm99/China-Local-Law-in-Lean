import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第五条（节选）　主要职责是：（一）制定南汀河流域保护管理综合规划并组织实施；（二）检查本条例和其他相关法律法规在南汀河保护管理中的实施情况；
列举前两项归类核对
-/
def check_48c4a5102875_5 : Rule :=
  ⟨"主要职责是", .member, "制定南汀河流域保护管理综合规划并组织实施", "检查本条例和其他相关法律法规在南汀河保护管理中的实施情况"⟩
theorem rule_48c4a5102875_5 (e : Evidence) (i : Position) :
    review check_48c4a5102875_5 e i = .listed ↔
    e.applies check_48c4a5102875_5 i (words check_48c4a5102875_5 i) = .yes ∧
    e.fact check_48c4a5102875_5 i (words check_48c4a5102875_5 i) = .yes :=
  positive_iff check_48c4a5102875_5 e i
example : tests check_48c4a5102875_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第六条（节选）　主要职责是：（一）负责本条例及相关法律法规的组织实施；（二）制定并组织实施南汀河区域保护管理规划和水污染防治、水资源保护、防洪、产业发展等专项规划；
列举前两项归类核对
-/
def check_48c4a5102875_6 : Rule :=
  ⟨"主要职责是", .member, "负责本条例及相关法律法规的组织实施", "制定并组织实施南汀河区域保护管理规划和水污染防治、水资源保护、防洪、产业发展等专项规划"⟩
theorem rule_48c4a5102875_6 (e : Evidence) (i : Position) :
    review check_48c4a5102875_6 e i = .listed ↔
    e.applies check_48c4a5102875_6 i (words check_48c4a5102875_6 i) = .yes ∧
    e.fact check_48c4a5102875_6 i (words check_48c4a5102875_6 i) = .yes :=
  positive_iff check_48c4a5102875_6 e i
example : tests check_48c4a5102875_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
