import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第二十二条（节选）　单位或者个人应当自觉维护乡村清洁，禁止下列行为：（一）随意堆放、倾倒、抛撒生活垃圾；（二）随意弃置农药包装物、化肥包装物、农业薄膜、育苗器具等农业废弃物；
按引导语核对前两项的归属
-/
def check_9c91266d1792_22 : Rule :=
  ⟨"单位或者个人应当自觉维护乡村清洁，禁止下列行为", .member, "随意堆放、倾倒、抛撒生活垃圾", "随意弃置农药包装物、化肥包装物、农业薄膜、育苗器具等农业废弃物"⟩
theorem rule_9c91266d1792_22 (e : Evidence) (i : Position) :
    review check_9c91266d1792_22 e i = .listed ↔
    e.applies check_9c91266d1792_22 i (words check_9c91266d1792_22 i) = .yes ∧
    e.fact check_9c91266d1792_22 i (words check_9c91266d1792_22 i) = .yes :=
  positive_iff check_9c91266d1792_22 e i
example : tests check_9c91266d1792_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十九条（节选）　禁止下列损害古树名木及其附属设施的行为：（一）砍伐；（二）擅自移植；
按引导语核对前两项禁止事项
-/
def check_20a2868f4a04_19 : Rule :=
  ⟨"禁止下列损害古树名木及其附属设施的行为", .ban, "砍伐", "擅自移植"⟩
theorem rule_20a2868f4a04_19 (e : Evidence) (i : Position) :
    review check_20a2868f4a04_19 e i = .prohibited ↔
    e.applies check_20a2868f4a04_19 i (words check_20a2868f4a04_19 i) = .yes ∧
    e.fact check_20a2868f4a04_19 i (words check_20a2868f4a04_19 i) = .yes :=
  positive_iff check_20a2868f4a04_19 e i
example : tests check_20a2868f4a04_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四十条（节选）　禁止下列影响城市道路交通安全的行为：（一）未经批准占用、挖掘城市道路，或者跨越城市道路架（增）设管线设施；（二）擅自占用、撤除停车泊位，在停车泊位上设置障碍；
按引导语核对前两项禁止事项
-/
def check_1d9ccb0f1607_40 : Rule :=
  ⟨"禁止下列影响城市道路交通安全的行为", .ban, "未经批准占用、挖掘城市道路，或者跨越城市道路架（增）设管线设施", "擅自占用、撤除停车泊位，在停车泊位上设置障碍"⟩
theorem rule_1d9ccb0f1607_40 (e : Evidence) (i : Position) :
    review check_1d9ccb0f1607_40 e i = .prohibited ↔
    e.applies check_1d9ccb0f1607_40 i (words check_1d9ccb0f1607_40 i) = .yes ∧
    e.fact check_1d9ccb0f1607_40 i (words check_1d9ccb0f1607_40 i) = .yes :=
  positive_iff check_1d9ccb0f1607_40 e i
example : tests check_1d9ccb0f1607_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
