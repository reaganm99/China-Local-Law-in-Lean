import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第二十一条（节选）　支持关键共性技术自主创新和产业化推广。
支持事项
-/
def check_4ebd1e790f6a_21 : Rule := ⟨.support, "", none, "关键共性技术自主创新和产业化推广"⟩
theorem rule_4ebd1e790f6a_21 (e : Evidence) (c : Claim) :
    review check_4ebd1e790f6a_21 e c = .matchesText ↔ applies check_4ebd1e790f6a_21 e c :=
  matches_iff check_4ebd1e790f6a_21 e c
example : tests check_4ebd1e790f6a_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第二十三条（节选）　鼓励设计、施工单位按照市场规则在设计、建筑施工中优先使用符合国家或者行业质量标准的煤矸石及其制品。
鼓励事项
-/
def check_4ebd1e790f6a_23 : Rule := ⟨.encourage, "", none, "设计、施工单位按照市场规则在设计、建筑施工中优先使用符合国家或者行业质量标准的煤矸石及其制品"⟩
theorem rule_4ebd1e790f6a_23 (e : Evidence) (c : Claim) :
    review check_4ebd1e790f6a_23 e c = .matchesText ↔ applies check_4ebd1e790f6a_23 e c :=
  matches_iff check_4ebd1e790f6a_23 e c
example : tests check_4ebd1e790f6a_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第六条（节选）　鼓励法人和其他组织结合实际开展防御雷电灾害知识科普宣传。
鼓励事项
-/
def check_b8e60fc5a8aa_6 : Rule := ⟨.encourage, "", none, "法人和其他组织结合实际开展防御雷电灾害知识科普宣传"⟩
theorem rule_b8e60fc5a8aa_6 (e : Evidence) (c : Claim) :
    review check_b8e60fc5a8aa_6 e c = .matchesText ↔ applies check_b8e60fc5a8aa_6 e c :=
  matches_iff check_b8e60fc5a8aa_6 e c
example : tests check_b8e60fc5a8aa_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
