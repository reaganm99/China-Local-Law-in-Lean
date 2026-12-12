import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第三十二条（节选）　鼓励机关、企事业单位内部厕所在营业（工作）时间免费对外开放。
鼓励事项
-/
def check_7431e7d7edf4_32 : Rule := ⟨.encourage, "", none, "机关、企事业单位内部厕所在营业（工作）时间免费对外开放"⟩
theorem rule_7431e7d7edf4_32 (e : Evidence) (c : Claim) :
    review check_7431e7d7edf4_32 e c = .matchesText ↔ applies check_7431e7d7edf4_32 e c :=
  matches_iff check_7431e7d7edf4_32 e c
example : tests check_7431e7d7edf4_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第二十八条（节选）　鼓励和支持企业投资建设机动车天然气加气站、充换电站。
鼓励与支持事项
-/
def check_cd7a6bbd4b11_28 : Rule := ⟨.both, "", none, "企业投资建设机动车天然气加气站、充换电站"⟩
theorem rule_cd7a6bbd4b11_28 (e : Evidence) (c : Claim) :
    review check_cd7a6bbd4b11_28 e c = .matchesText ↔ applies check_cd7a6bbd4b11_28 e c :=
  matches_iff check_cd7a6bbd4b11_28 e c
example : tests check_cd7a6bbd4b11_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第十六条（节选）　鼓励社会资本投资建设、改造、经营公共停车场。
鼓励事项
-/
def check_0fe9c2265cb7_16 : Rule := ⟨.encourage, "", none, "社会资本投资建设、改造、经营公共停车场"⟩
theorem rule_0fe9c2265cb7_16 (e : Evidence) (c : Claim) :
    review check_0fe9c2265cb7_16 e c = .matchesText ↔ applies check_0fe9c2265cb7_16 e c :=
  matches_iff check_0fe9c2265cb7_16 e c
example : tests check_0fe9c2265cb7_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十八条（节选）　鼓励单位和个人参与气象灾害防御志愿服务。
鼓励事项
-/
def check_5f91d40d7d95_28 : Rule := ⟨.encourage, "", none, "单位和个人参与气象灾害防御志愿服务"⟩
theorem rule_5f91d40d7d95_28 (e : Evidence) (c : Claim) :
    review check_5f91d40d7d95_28 e c = .matchesText ↔ applies check_5f91d40d7d95_28 e c :=
  matches_iff check_5f91d40d7d95_28 e c
example : tests check_5f91d40d7d95_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十条（节选）　鼓励、支持单位和个人以志愿服务、捐赠、合作等形式参与湿地保护工作。
鼓励与支持事项
-/
def check_5cacc39e9402_10 : Rule := ⟨.both, "", none, "单位和个人以志愿服务、捐赠、合作等形式参与湿地保护工作"⟩
theorem rule_5cacc39e9402_10 (e : Evidence) (c : Claim) :
    review check_5cacc39e9402_10 e c = .matchesText ↔ applies check_5cacc39e9402_10 e c :=
  matches_iff check_5cacc39e9402_10 e c
example : tests check_5cacc39e9402_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
