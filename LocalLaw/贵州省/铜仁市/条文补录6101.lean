import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第十条（节选）　铜仁古城保护对象包括：（一）周逸群烈士故居、飞山宫、川主宫、东山寺、古城墙、古城门、古码头等全国重点文物保护单位；（二）中南门历史文化街区传统格局、历史风貌和空间尺度，包括其范围内的朱家大院、罗家大院等历史建筑和传统民居；
列举前两项归类核对
-/
def check_4e55d11009e5_10 : Rule :=
  ⟨"铜仁古城保护对象包括", .member, "周逸群烈士故居、飞山宫、川主宫、东山寺、古城墙、古城门、古码头等全国重点文物保护单位", "中南门历史文化街区传统格局、历史风貌和空间尺度，包括其范围内的朱家大院、罗家大院等历史建筑和传统民居"⟩
theorem rule_4e55d11009e5_10 (e : Evidence) (i : Position) :
    review check_4e55d11009e5_10 e i = .listed ↔
    e.applies check_4e55d11009e5_10 i (words check_4e55d11009e5_10 i) = .yes ∧
    e.fact check_4e55d11009e5_10 i (words check_4e55d11009e5_10 i) = .yes :=
  positive_iff check_4e55d11009e5_10 e i
example : tests check_4e55d11009e5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第十条（节选）　传统村落保护对象包括：（一）村落的传统格局、历史风貌以及自然景观等整体空间形态与环境；（二）历史建筑、特色民居等传统建筑；
列举前两项归类核对
-/
def check_04718a3f0212_10 : Rule :=
  ⟨"传统村落保护对象包括", .member, "村落的传统格局、历史风貌以及自然景观等整体空间形态与环境", "历史建筑、特色民居等传统建筑"⟩
theorem rule_04718a3f0212_10 (e : Evidence) (i : Position) :
    review check_04718a3f0212_10 e i = .listed ↔
    e.applies check_04718a3f0212_10 i (words check_04718a3f0212_10 i) = .yes ∧
    e.fact check_04718a3f0212_10 i (words check_04718a3f0212_10 i) = .yes :=
  positive_iff check_04718a3f0212_10 e i
example : tests check_04718a3f0212_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
