import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十八条（节选）　禁止下列行为：（一）酒吧、歌舞娱乐、健身、音像店、棋牌室、夜市等场所噪声超标干扰周边单位、居民工作生活；（二）机动车修配厂、食品加工厂等生产企业噪声超标干扰周边单位、居民工作生活；
列举前两项禁止核对
-/
def check_1d9ccb0f1607_28 : Rule :=
  ⟨"禁止下列行为", .ban, "酒吧、歌舞娱乐、健身、音像店、棋牌室、夜市等场所噪声超标干扰周边单位、居民工作生活", "机动车修配厂、食品加工厂等生产企业噪声超标干扰周边单位、居民工作生活"⟩
theorem rule_1d9ccb0f1607_28 (e : Evidence) (i : Position) :
    review check_1d9ccb0f1607_28 e i = .prohibited ↔
    e.applies check_1d9ccb0f1607_28 i (words check_1d9ccb0f1607_28 i) = .yes ∧
    e.fact check_1d9ccb0f1607_28 i (words check_1d9ccb0f1607_28 i) = .yes :=
  positive_iff check_1d9ccb0f1607_28 e i
example : tests check_1d9ccb0f1607_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
