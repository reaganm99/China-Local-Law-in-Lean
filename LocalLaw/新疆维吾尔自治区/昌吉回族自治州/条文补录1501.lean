import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第五条（节选）　鼓励和支持常态化开展公益活动。
鼓励与支持事项
-/
def check_503b1aa3c4d5_5 : Rule := ⟨.both, "", none, "常态化开展公益活动"⟩
theorem rule_503b1aa3c4d5_5 (e : Evidence) (c : Claim) :
    review check_503b1aa3c4d5_5 e c = .matchesText ↔ applies check_503b1aa3c4d5_5 e c :=
  matches_iff check_503b1aa3c4d5_5 e c
example : tests check_503b1aa3c4d5_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第六条（节选）　鼓励在农牧区开展公益活动。
鼓励事项
-/
def check_503b1aa3c4d5_6 : Rule := ⟨.encourage, "", none, "在农牧区开展公益活动"⟩
theorem rule_503b1aa3c4d5_6 (e : Evidence) (c : Claim) :
    review check_503b1aa3c4d5_6 e c = .matchesText ↔ applies check_503b1aa3c4d5_6 e c :=
  matches_iff check_503b1aa3c4d5_6 e c
example : tests check_503b1aa3c4d5_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第二十七条（节选）　鼓励公民组织家庭成员共同参与公益活动。
鼓励事项
-/
def check_503b1aa3c4d5_27 : Rule := ⟨.encourage, "", none, "公民组织家庭成员共同参与公益活动"⟩
theorem rule_503b1aa3c4d5_27 (e : Evidence) (c : Claim) :
    review check_503b1aa3c4d5_27 e c = .matchesText ↔ applies check_503b1aa3c4d5_27 e c :=
  matches_iff check_503b1aa3c4d5_27 e c
example : tests check_503b1aa3c4d5_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第二十九条（节选）　鼓励国家机关、企事业单位、群众组织在同等条件下优先录用、聘用公益活动参加者。
鼓励事项
-/
def check_503b1aa3c4d5_29 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、群众组织在同等条件下优先录用、聘用公益活动参加者"⟩
theorem rule_503b1aa3c4d5_29 (e : Evidence) (c : Claim) :
    review check_503b1aa3c4d5_29 e c = .matchesText ↔ applies check_503b1aa3c4d5_29 e c :=
  matches_iff check_503b1aa3c4d5_29 e c
example : tests check_503b1aa3c4d5_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第十四条（节选）　鼓励公民、法人和其他组织依法在北庭故城遗址发展特色旅游。
鼓励事项
-/
def check_557ac8777303_14 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法在北庭故城遗址发展特色旅游"⟩
theorem rule_557ac8777303_14 (e : Evidence) (c : Claim) :
    review check_557ac8777303_14 e c = .matchesText ↔ applies check_557ac8777303_14 e c :=
  matches_iff check_557ac8777303_14 e c
example : tests check_557ac8777303_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第十七条（节选）　鼓励运用数字扫描、人工智能、虚拟现实等现代科技手段对北庭故城遗址进行数据采集、复原展示、创新利用。
鼓励事项
-/
def check_557ac8777303_17 : Rule := ⟨.encourage, "", none, "运用数字扫描、人工智能、虚拟现实等现代科技手段对北庭故城遗址进行数据采集、复原展示、创新利用"⟩
theorem rule_557ac8777303_17 (e : Evidence) (c : Claim) :
    review check_557ac8777303_17 e c = .matchesText ↔ applies check_557ac8777303_17 e c :=
  matches_iff check_557ac8777303_17 e c
example : tests check_557ac8777303_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第九条（节选）　鼓励社会资本依法参与天山天池风景名胜区开发与保护。
鼓励事项
-/
def check_0ca042374963_9 : Rule := ⟨.encourage, "", none, "社会资本依法参与天山天池风景名胜区开发与保护"⟩
theorem rule_0ca042374963_9 (e : Evidence) (c : Claim) :
    review check_0ca042374963_9 e c = .matchesText ↔ applies check_0ca042374963_9 e c :=
  matches_iff check_0ca042374963_9 e c
example : tests check_0ca042374963_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十七条（节选）　鼓励发展与天山天池风景名胜区自然资源相协调的冰雪运动、体育赛事、低空飞行、数智文旅等特色产业项目。
鼓励事项
-/
def check_0ca042374963_17 : Rule := ⟨.encourage, "", none, "发展与天山天池风景名胜区自然资源相协调的冰雪运动、体育赛事、低空飞行、数智文旅等特色产业项目"⟩
theorem rule_0ca042374963_17 (e : Evidence) (c : Claim) :
    review check_0ca042374963_17 e c = .matchesText ↔ applies check_0ca042374963_17 e c :=
  matches_iff check_0ca042374963_17 e c
example : tests check_0ca042374963_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
