import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第八条（节选）　鼓励和支持民间犬只救助机构和爱犬人士依法从事犬只救助活动。
鼓励与支持事项
-/
def check_30107d6f4044_8 : Rule := ⟨.both, "", none, "民间犬只救助机构和爱犬人士依法从事犬只救助活动"⟩
theorem rule_30107d6f4044_8 (e : Evidence) (c : Claim) :
    review check_30107d6f4044_8 e c = .matchesText ↔ applies check_30107d6f4044_8 e c :=
  matches_iff check_30107d6f4044_8 e c
example : tests check_30107d6f4044_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第七条（节选）　鼓励开展停车秩序维护等志愿服务活动。
鼓励事项
-/
def check_32af51031136_7 : Rule := ⟨.encourage, "", none, "开展停车秩序维护等志愿服务活动"⟩
theorem rule_32af51031136_7 (e : Evidence) (c : Claim) :
    review check_32af51031136_7 e c = .matchesText ↔ applies check_32af51031136_7 e c :=
  matches_iff check_32af51031136_7 e c
example : tests check_32af51031136_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十六条（节选）　鼓励社会资本参与停车服务的智能化、信息化建设。
鼓励事项
-/
def check_32af51031136_16 : Rule := ⟨.encourage, "", none, "社会资本参与停车服务的智能化、信息化建设"⟩
theorem rule_32af51031136_16 (e : Evidence) (c : Claim) :
    review check_32af51031136_16 e c = .matchesText ↔ applies check_32af51031136_16 e c :=
  matches_iff check_32af51031136_16 e c
example : tests check_32af51031136_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十七条（节选）　鼓励具备条件的国家机关、企业事业单位、社会组织办公场所的专用停车设施采取错时停车、分时停车等方式向社会开放。
鼓励事项
-/
def check_32af51031136_17 : Rule := ⟨.encourage, "", some "具备条件的", "国家机关、企业事业单位、社会组织办公场所的专用停车设施采取错时停车、分时停车等方式向社会开放"⟩
theorem rule_32af51031136_17 (e : Evidence) (c : Claim) :
    review check_32af51031136_17 e c = .matchesText ↔ applies check_32af51031136_17 e c :=
  matches_iff check_32af51031136_17 e c
example : tests check_32af51031136_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
