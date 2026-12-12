import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第五条（节选）　鼓励单位和个人充分利用阳台、窗台、庭院等空间开展立体绿化。
鼓励事项
-/
def check_2a96f01a021d_5 : Rule := ⟨.encourage, "", none, "单位和个人充分利用阳台、窗台、庭院等空间开展立体绿化"⟩
theorem rule_2a96f01a021d_5 (e : Evidence) (c : Claim) :
    review check_2a96f01a021d_5 e c = .matchesText ↔ applies check_2a96f01a021d_5 e c :=
  matches_iff check_2a96f01a021d_5 e c
example : tests check_2a96f01a021d_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十五条（节选）　鼓励和支持公民参加志愿服务活动。
鼓励与支持事项
-/
def check_6ec67b33b8f9_35 : Rule := ⟨.both, "", none, "公民参加志愿服务活动"⟩
theorem rule_6ec67b33b8f9_35 (e : Evidence) (c : Claim) :
    review check_6ec67b33b8f9_35 e c = .matchesText ↔ applies check_6ec67b33b8f9_35 e c :=
  matches_iff check_6ec67b33b8f9_35 e c
example : tests check_6ec67b33b8f9_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第七条（节选）　鼓励各类景区积极参加无障碍环境认证。
鼓励事项
-/
def check_50eba88030dc_7 : Rule := ⟨.encourage, "", none, "各类景区积极参加无障碍环境认证"⟩
theorem rule_50eba88030dc_7 (e : Evidence) (c : Claim) :
    review check_50eba88030dc_7 e c = .matchesText ↔ applies check_50eba88030dc_7 e c :=
  matches_iff check_50eba88030dc_7 e c
example : tests check_50eba88030dc_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第二十七条（节选）　鼓励建设生态停车场。
鼓励事项
-/
def check_ccf69c6c2aaf_27 : Rule := ⟨.encourage, "", none, "建设生态停车场"⟩
theorem rule_ccf69c6c2aaf_27 (e : Evidence) (c : Claim) :
    review check_ccf69c6c2aaf_27 e c = .matchesText ↔ applies check_ccf69c6c2aaf_27 e c :=
  matches_iff check_ccf69c6c2aaf_27 e c
example : tests check_ccf69c6c2aaf_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第二十五条（节选）　鼓励和支持居民日常生活产生的餐厨垃圾与其他生活垃圾分开投放。
鼓励与支持事项
-/
def check_ee65727510aa_25 : Rule := ⟨.both, "", none, "居民日常生活产生的餐厨垃圾与其他生活垃圾分开投放"⟩
theorem rule_ee65727510aa_25 (e : Evidence) (c : Claim) :
    review check_ee65727510aa_25 e c = .matchesText ↔ applies check_ee65727510aa_25 e c :=
  matches_iff check_ee65727510aa_25 e c
example : tests check_ee65727510aa_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织对爱国卫生工作进行资助、捐赠。
鼓励事项
-/
def check_ee65727510aa_35 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对爱国卫生工作进行资助、捐赠"⟩
theorem rule_ee65727510aa_35 (e : Evidence) (c : Claim) :
    review check_ee65727510aa_35 e c = .matchesText ↔ applies check_ee65727510aa_35 e c :=
  matches_iff check_ee65727510aa_35 e c
example : tests check_ee65727510aa_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
