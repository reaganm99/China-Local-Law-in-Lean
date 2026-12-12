import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二十八条（节选）　鼓励企业、社会组织和个人通过捐赠、投资、入股、租赁、提供技术服务等方式参与传统村落保护利用。
鼓励事项
-/
def check_04718a3f0212_28 : Rule := ⟨.encourage, "", none, "企业、社会组织和个人通过捐赠、投资、入股、租赁、提供技术服务等方式参与传统村落保护利用"⟩
theorem rule_04718a3f0212_28 (e : Evidence) (c : Claim) :
    review check_04718a3f0212_28 e c = .matchesText ↔ applies check_04718a3f0212_28 e c :=
  matches_iff check_04718a3f0212_28 e c
example : tests check_04718a3f0212_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第八条（节选）　鼓励物业服务人加入物业服务行业协会。
鼓励事项
-/
def check_adebd5adb14a_8 : Rule := ⟨.encourage, "", none, "物业服务人加入物业服务行业协会"⟩
theorem rule_adebd5adb14a_8 (e : Evidence) (c : Claim) :
    review check_adebd5adb14a_8 e c = .matchesText ↔ applies check_adebd5adb14a_8 e c :=
  matches_iff check_adebd5adb14a_8 e c
example : tests check_adebd5adb14a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十二条（节选）　鼓励电梯管理人、维护保养单位投保电梯责任保险。
鼓励事项
-/
def check_adebd5adb14a_22 : Rule := ⟨.encourage, "", none, "电梯管理人、维护保养单位投保电梯责任保险"⟩
theorem rule_adebd5adb14a_22 (e : Evidence) (c : Claim) :
    review check_adebd5adb14a_22 e c = .matchesText ↔ applies check_adebd5adb14a_22 e c :=
  matches_iff check_adebd5adb14a_22 e c
example : tests check_adebd5adb14a_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第三十一条（节选）　鼓励社区（村）组织成立集体物业服务企业。
鼓励事项
-/
def check_adebd5adb14a_31 : Rule := ⟨.encourage, "", none, "社区（村）组织成立集体物业服务企业"⟩
theorem rule_adebd5adb14a_31 (e : Evidence) (c : Claim) :
    review check_adebd5adb14a_31 e c = .matchesText ↔ applies check_adebd5adb14a_31 e c :=
  matches_iff check_adebd5adb14a_31 e c
example : tests check_adebd5adb14a_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第二十六条（节选）　鼓励各级各类学校、干部教育机构组织师生、培训学员到红色遗址遗迹开展研学活动。
鼓励事项
-/
def check_810167d00c5b_26 : Rule := ⟨.encourage, "", none, "各级各类学校、干部教育机构组织师生、培训学员到红色遗址遗迹开展研学活动"⟩
theorem rule_810167d00c5b_26 (e : Evidence) (c : Claim) :
    review check_810167d00c5b_26 e c = .matchesText ↔ applies check_810167d00c5b_26 e c :=
  matches_iff check_810167d00c5b_26 e c
example : tests check_810167d00c5b_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第二十二条（节选）　鼓励在旅游景区、公园、广场、公交站台等公共场所规划建设中融入非物质文化遗产元素。
鼓励事项
-/
def check_98f66b22d8a6_22 : Rule := ⟨.encourage, "", none, "在旅游景区、公园、广场、公交站台等公共场所规划建设中融入非物质文化遗产元素"⟩
theorem rule_98f66b22d8a6_22 (e : Evidence) (c : Claim) :
    review check_98f66b22d8a6_22 e c = .matchesText ↔ applies check_98f66b22d8a6_22 e c :=
  matches_iff check_98f66b22d8a6_22 e c
example : tests check_98f66b22d8a6_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
