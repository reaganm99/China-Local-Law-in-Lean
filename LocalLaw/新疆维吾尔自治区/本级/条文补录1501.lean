import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第四十二条（节选）　鼓励和支持人大代表、政协委员和公道正派、热心调解、群众认可的社会人士、专业人员以及有法学法律工作经历的退休人员等担任调解员。
鼓励与支持事项
-/
def check_ddd6bba47abd_42 : Rule := ⟨.both, "", none, "人大代表、政协委员和公道正派、热心调解、群众认可的社会人士、专业人员以及有法学法律工作经历的退休人员等担任调解员"⟩
theorem rule_ddd6bba47abd_42 (e : Evidence) (c : Claim) :
    review check_ddd6bba47abd_42 e c = .matchesText ↔ applies check_ddd6bba47abd_42 e c :=
  matches_iff check_ddd6bba47abd_42 e c
example : tests check_ddd6bba47abd_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第六十条（节选）　支持符合条件的科技型企业在资本市场融资。
支持事项
-/
def check_a983a44f3999_60 : Rule := ⟨.support, "", some "符合条件的", "科技型企业在资本市场融资"⟩
theorem rule_a983a44f3999_60 (e : Evidence) (c : Claim) :
    review check_a983a44f3999_60 e c = .matchesText ↔ applies check_a983a44f3999_60 e c :=
  matches_iff check_a983a44f3999_60 e c
example : tests check_a983a44f3999_60 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第五条（节选）　鼓励境内外企业及其他经济组织和个人在开发区内投资、兴办企业或者设立机构。
鼓励事项
-/
def check_8dbf4e1cf7ea_5 : Rule := ⟨.encourage, "", none, "境内外企业及其他经济组织和个人在开发区内投资、兴办企业或者设立机构"⟩
theorem rule_8dbf4e1cf7ea_5 (e : Evidence) (c : Claim) :
    review check_8dbf4e1cf7ea_5 e c = .matchesText ↔ applies check_8dbf4e1cf7ea_5 e c :=
  matches_iff check_8dbf4e1cf7ea_5 e c
example : tests check_8dbf4e1cf7ea_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十条（节选）　鼓励开发区内企业发展高新技术产业。
鼓励事项
-/
def check_8dbf4e1cf7ea_30 : Rule := ⟨.encourage, "", none, "开发区内企业发展高新技术产业"⟩
theorem rule_8dbf4e1cf7ea_30 (e : Evidence) (c : Claim) :
    review check_8dbf4e1cf7ea_30 e c = .matchesText ↔ applies check_8dbf4e1cf7ea_30 e c :=
  matches_iff check_8dbf4e1cf7ea_30 e c
example : tests check_8dbf4e1cf7ea_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十三条（节选）　鼓励中哈合作中心发展商贸物流、金融服务、会展、旅游等现代服务业和互联网金融、跨境电子商务等新兴业态。
鼓励事项
-/
def check_8dbf4e1cf7ea_43 : Rule := ⟨.encourage, "", none, "中哈合作中心发展商贸物流、金融服务、会展、旅游等现代服务业和互联网金融、跨境电子商务等新兴业态"⟩
theorem rule_8dbf4e1cf7ea_43 (e : Evidence) (c : Claim) :
    review check_8dbf4e1cf7ea_43 e c = .matchesText ↔ applies check_8dbf4e1cf7ea_43 e c :=
  matches_iff check_8dbf4e1cf7ea_43 e c
example : tests check_8dbf4e1cf7ea_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
