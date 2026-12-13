import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十条（节选）　市人民政府应当按照下列标准建立赣南客家围屋保护名录，实施分类保护：（一）第一类：核定公布为文物保护单位的赣南客家围屋；（二）第二类：尚未核定公布为文物保护单位，具有突出历史、艺术、科学、文化或者社会价值，且符合以下情形之一的赣南客家围屋：1.建筑形制完整，现状保存较好的；2.建筑样式、施工工艺或者工程技术具有建筑艺术特色和科学研究价值，建筑格局比较完整，现状保存较好的；3.著名人物居住、活动或者重大历史事件发生地的；4.位于文物保护单位或者旅游景区周边，格局基本完整，作为与文物保护单位或者旅游景区相关环境要素的，或者成群成片的；5.与非物质文化遗产保护和传承直接相关的。
按共同前提逐项核对前两项归属
-/
def check_c6344acd3aa4_10 : Rule :=
  ⟨"市人民政府应当按照下列标准建立赣南客家围屋保护名录，实施分类保护", .member, "第一类：核定公布为文物保护单位的赣南客家围屋", "第二类：尚未核定公布为文物保护单位，具有突出历史、艺术、科学、文化或者社会价值，且符合以下情形之一的赣南客家围屋：1.建筑形制完整，现状保存较好的；2.建筑样式、施工工艺或者工程技术具有建筑艺术特色和科学研究价值，建筑格局比较完整，现状保存较好的；3.著名人物居住、活动或者重大历史事件发生地的；4.位于文物保护单位或者旅游景区周边，格局基本完整，作为与文物保护单位或者旅游景区相关环境要素的，或者成群成片的；5.与非物质文化遗产保护和传承直接相关的"⟩
theorem rule_c6344acd3aa4_10 (e : Evidence) (i : Position) :
    review check_c6344acd3aa4_10 e i = .listed ↔
    e.applies check_c6344acd3aa4_10 i (words check_c6344acd3aa4_10 i) = .yes ∧
    e.fact check_c6344acd3aa4_10 i (words check_c6344acd3aa4_10 i) = .yes :=
  positive_iff check_c6344acd3aa4_10 e i
example : tests check_c6344acd3aa4_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二十五条（节选）　城市快速路禁止下列车辆通行：（一）非机动车；（二）危险化学品运输车；
按共同前提逐项核对前两项归属
-/
def check_ea365291c51e_25 : Rule :=
  ⟨"城市快速路禁止下列车辆通行", .member, "非机动车", "危险化学品运输车"⟩
theorem rule_ea365291c51e_25 (e : Evidence) (i : Position) :
    review check_ea365291c51e_25 e i = .listed ↔
    e.applies check_ea365291c51e_25 i (words check_ea365291c51e_25 i) = .yes ∧
    e.fact check_ea365291c51e_25 i (words check_ea365291c51e_25 i) = .yes :=
  positive_iff check_ea365291c51e_25 e i
example : tests check_ea365291c51e_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
