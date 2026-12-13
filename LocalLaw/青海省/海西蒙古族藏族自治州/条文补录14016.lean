import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十八条（节选）　任何个人不得有影响村容村貌的下列行为：（一）随地便溺、乱扔杂物；（二）随处张贴和喷涂小广告；
列举前两项禁止核对
-/
def check_03f029b654ac_38 : Rule :=
  ⟨"任何个人不得有影响村容村貌的下列行为", .ban, "随地便溺、乱扔杂物", "随处张贴和喷涂小广告"⟩
theorem rule_03f029b654ac_38 (e : Evidence) (i : Position) :
    review check_03f029b654ac_38 e i = .prohibited ↔
    e.applies check_03f029b654ac_38 i (words check_03f029b654ac_38 i) = .yes ∧
    e.fact check_03f029b654ac_38 i (words check_03f029b654ac_38 i) = .yes :=
  positive_iff check_03f029b654ac_38 e i
example : tests check_03f029b654ac_38 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
