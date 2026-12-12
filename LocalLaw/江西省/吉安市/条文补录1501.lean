import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第十八条（节选）　鼓励开发区（园区）管理机构和企业建设工业固体废物资源化利用设施。
鼓励事项
-/
def check_eae65785ef36_18 : Rule := ⟨.encourage, "", none, "开发区（园区）管理机构和企业建设工业固体废物资源化利用设施"⟩
theorem rule_eae65785ef36_18 (e : Evidence) (c : Claim) :
    review check_eae65785ef36_18 e c = .matchesText ↔ applies check_eae65785ef36_18 e c :=
  matches_iff check_eae65785ef36_18 e c
example : tests check_eae65785ef36_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十七条（节选）　鼓励旅游者自带垃圾下山。
鼓励事项
-/
def check_1c5f80e3536d_17 : Rule := ⟨.encourage, "", none, "旅游者自带垃圾下山"⟩
theorem rule_1c5f80e3536d_17 (e : Evidence) (c : Claim) :
    review check_1c5f80e3536d_17 e c = .matchesText ↔ applies check_1c5f80e3536d_17 e c :=
  matches_iff check_1c5f80e3536d_17 e c
example : tests check_1c5f80e3536d_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第二十四条（节选）　鼓励、支持单位和个人以投资、捐赠、志愿服务[、种植纪念树、营造纪念林]{.mark}等方式参与吉安武功山景区保护活动。
鼓励与支持事项
-/
def check_1c5f80e3536d_24 : Rule := ⟨.both, "", none, "单位和个人以投资、捐赠、志愿服务[、种植纪念树、营造纪念林]{.mark}等方式参与吉安武功山景区保护活动"⟩
theorem rule_1c5f80e3536d_24 (e : Evidence) (c : Claim) :
    review check_1c5f80e3536d_24 e c = .matchesText ↔ applies check_1c5f80e3536d_24 e c :=
  matches_iff check_1c5f80e3536d_24 e c
example : tests check_1c5f80e3536d_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
