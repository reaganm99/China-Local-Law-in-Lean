import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第八条（节选）　鼓励单位和个人以投资、赞助或者捐赠等方式参与历史文化名城的保护。
鼓励事项
-/
def check_6327cbbf263b_8 : Rule := ⟨.encourage, "", none, "单位和个人以投资、赞助或者捐赠等方式参与历史文化名城的保护"⟩
theorem rule_6327cbbf263b_8 (e : Evidence) (c : Claim) :
    review check_6327cbbf263b_8 e c = .matchesText ↔ applies check_6327cbbf263b_8 e c :=
  matches_iff check_6327cbbf263b_8 e c
example : tests check_6327cbbf263b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第七条（节选）　鼓励对影响地下管线安全运行的违法行为进行举报。
鼓励事项
-/
def check_3e4fb5724ef6_7 : Rule := ⟨.encourage, "", none, "对影响地下管线安全运行的违法行为进行举报"⟩
theorem rule_3e4fb5724ef6_7 (e : Evidence) (c : Claim) :
    review check_3e4fb5724ef6_7 e c = .matchesText ↔ applies check_3e4fb5724ef6_7 e c :=
  matches_iff check_3e4fb5724ef6_7 e c
example : tests check_3e4fb5724ef6_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第八条（节选）　支持家庭成员参加养老护理培训。
支持事项
-/
def check_aa3aadd37932_8 : Rule := ⟨.support, "", none, "家庭成员参加养老护理培训"⟩
theorem rule_aa3aadd37932_8 (e : Evidence) (c : Claim) :
    review check_aa3aadd37932_8 e c = .matchesText ↔ applies check_aa3aadd37932_8 e c :=
  matches_iff check_aa3aadd37932_8 e c
example : tests check_aa3aadd37932_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第十条（节选）　支持农村特困人员供养服务机构（敬老院）在满足规定条件的基础上转型为乡镇综合养老服务中心。
支持事项
-/
def check_aa3aadd37932_10 : Rule := ⟨.support, "", none, "农村特困人员供养服务机构（敬老院）在满足规定条件的基础上转型为乡镇综合养老服务中心"⟩
theorem rule_aa3aadd37932_10 (e : Evidence) (c : Claim) :
    review check_aa3aadd37932_10 e c = .matchesText ↔ applies check_aa3aadd37932_10 e c :=
  matches_iff check_aa3aadd37932_10 e c
example : tests check_aa3aadd37932_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第十三条（节选）　支持有需要的老年人开展居家适老化改造。
支持事项
-/
def check_aa3aadd37932_13 : Rule := ⟨.support, "", none, "有需要的老年人开展居家适老化改造"⟩
theorem rule_aa3aadd37932_13 (e : Evidence) (c : Claim) :
    review check_aa3aadd37932_13 e c = .matchesText ↔ applies check_aa3aadd37932_13 e c :=
  matches_iff check_aa3aadd37932_13 e c
example : tests check_aa3aadd37932_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第二十二条（节选）　鼓励有关单位、组织和公民为开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_b11a3c6d4e53_22 : Rule := ⟨.encourage, "", none, "有关单位、组织和公民为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_b11a3c6d4e53_22 (e : Evidence) (c : Claim) :
    review check_b11a3c6d4e53_22 e c = .matchesText ↔ applies check_b11a3c6d4e53_22 e c :=
  matches_iff check_b11a3c6d4e53_22 e c
example : tests check_b11a3c6d4e53_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文节选
第十二条（节选）　鼓励金融机构开发促进樟树港辣椒产业发展的专项金融产品。
鼓励事项
-/
def check_fffe3d2c5382_12 : Rule := ⟨.encourage, "", none, "金融机构开发促进樟树港辣椒产业发展的专项金融产品"⟩
theorem rule_fffe3d2c5382_12 (e : Evidence) (c : Claim) :
    review check_fffe3d2c5382_12 e c = .matchesText ↔ applies check_fffe3d2c5382_12 e c :=
  matches_iff check_fffe3d2c5382_12 e c
example : tests check_fffe3d2c5382_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第七条（节选）　鼓励和支持社会组织、志愿者以及社会公众参与铁山水库饮用水水源保护工作。
鼓励与支持事项
-/
def check_827314f744c9_7 : Rule := ⟨.both, "", none, "社会组织、志愿者以及社会公众参与铁山水库饮用水水源保护工作"⟩
theorem rule_827314f744c9_7 (e : Evidence) (c : Claim) :
    review check_827314f744c9_7 e c = .matchesText ↔ applies check_827314f744c9_7 e c :=
  matches_iff check_827314f744c9_7 e c
example : tests check_827314f744c9_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
