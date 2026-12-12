import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第十条（节选）　旗区、苏木乡镇人民政府应当加强农村牧区人居环境治理基础设施建设，具体包括：（一）生活饮用水、燃气、供热、排水设施；（二）公共厕所和生活垃圾、建筑垃圾、污水处理设施；
列举前两项归类核对
-/
def check_1a31f5ffe9b1_10 : Rule :=
  ⟨"旗区、苏木乡镇人民政府应当加强农村牧区人居环境治理基础设施建设，具体包括", .member, "生活饮用水、燃气、供热、排水设施", "公共厕所和生活垃圾、建筑垃圾、污水处理设施"⟩
theorem rule_1a31f5ffe9b1_10 (e : Evidence) (i : Position) :
    review check_1a31f5ffe9b1_10 e i = .listed ↔
    e.applies check_1a31f5ffe9b1_10 i (words check_1a31f5ffe9b1_10 i) = .yes ∧
    e.fact check_1a31f5ffe9b1_10 i (words check_1a31f5ffe9b1_10 i) = .yes :=
  positive_iff check_1a31f5ffe9b1_10 e i
example : tests check_1a31f5ffe9b1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三十一条（节选）　任何组织和个人不得有影响生活污水治理的下列行为：（一）向河道、湖泊、水库、沟渠等直接排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；（二）向公共场所、村庄街道倾倒生活污水；
列举前两项禁止核对
-/
def check_1a31f5ffe9b1_31 : Rule :=
  ⟨"任何组织和个人不得有影响生活污水治理的下列行为", .ban, "向河道、湖泊、水库、沟渠等直接排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物", "向公共场所、村庄街道倾倒生活污水"⟩
theorem rule_1a31f5ffe9b1_31 (e : Evidence) (i : Position) :
    review check_1a31f5ffe9b1_31 e i = .prohibited ↔
    e.applies check_1a31f5ffe9b1_31 i (words check_1a31f5ffe9b1_31 i) = .yes ∧
    e.fact check_1a31f5ffe9b1_31 i (words check_1a31f5ffe9b1_31 i) = .yes :=
  positive_iff check_1a31f5ffe9b1_31 e i
example : tests check_1a31f5ffe9b1_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四十五条（节选）　任何组织和个人不得有影响村容镇貌的下列行为：（一）随地便溺、乱扔杂物；（二）随处张贴、喷涂小广告；
列举前两项禁止核对
-/
def check_1a31f5ffe9b1_45 : Rule :=
  ⟨"任何组织和个人不得有影响村容镇貌的下列行为", .ban, "随地便溺、乱扔杂物", "随处张贴、喷涂小广告"⟩
theorem rule_1a31f5ffe9b1_45 (e : Evidence) (i : Position) :
    review check_1a31f5ffe9b1_45 e i = .prohibited ↔
    e.applies check_1a31f5ffe9b1_45 i (words check_1a31f5ffe9b1_45 i) = .yes ∧
    e.fact check_1a31f5ffe9b1_45 i (words check_1a31f5ffe9b1_45 i) = .yes :=
  positive_iff check_1a31f5ffe9b1_45 e i
example : tests check_1a31f5ffe9b1_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
