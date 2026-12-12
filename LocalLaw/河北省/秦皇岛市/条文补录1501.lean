import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第十二条（节选）　支持社会资本参与老旧住宅小区综合整治和物业管理。
支持事项
-/
def check_a896823fe225_12 : Rule := ⟨.support, "", none, "社会资本参与老旧住宅小区综合整治和物业管理"⟩
theorem rule_a896823fe225_12 (e : Evidence) (c : Claim) :
    review check_a896823fe225_12 e c = .matchesText ↔ applies check_a896823fe225_12 e c :=
  matches_iff check_a896823fe225_12 e c
example : tests check_a896823fe225_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第六条（节选）　鼓励发展独立公正、规范运作的葡萄酒行业协会等相关行业组织。
鼓励事项
-/
def check_f0eaa9326ff2_6 : Rule := ⟨.encourage, "", none, "发展独立公正、规范运作的葡萄酒行业协会等相关行业组织"⟩
theorem rule_f0eaa9326ff2_6 (e : Evidence) (c : Claim) :
    review check_f0eaa9326ff2_6 e c = .matchesText ↔ applies check_f0eaa9326ff2_6 e c :=
  matches_iff check_f0eaa9326ff2_6 e c
example : tests check_f0eaa9326ff2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第二十一条（节选）　鼓励和支持高等学校、科研机构与国内外先进葡萄酒专业机构、葡萄酒生产企业联合培养葡萄酒产业人才。
鼓励与支持事项
-/
def check_f0eaa9326ff2_21 : Rule := ⟨.both, "", none, "高等学校、科研机构与国内外先进葡萄酒专业机构、葡萄酒生产企业联合培养葡萄酒产业人才"⟩
theorem rule_f0eaa9326ff2_21 (e : Evidence) (c : Claim) :
    review check_f0eaa9326ff2_21 e c = .matchesText ↔ applies check_f0eaa9326ff2_21 e c :=
  matches_iff check_f0eaa9326ff2_21 e c
example : tests check_f0eaa9326ff2_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第二十四条（节选）　鼓励和支持葡萄酒企业、研究机构等按照有关规定与国际著名葡萄酒生产、科研、经纪、营销机构开展国际合作。
鼓励与支持事项
-/
def check_f0eaa9326ff2_24 : Rule := ⟨.both, "", none, "葡萄酒企业、研究机构等按照有关规定与国际著名葡萄酒生产、科研、经纪、营销机构开展国际合作"⟩
theorem rule_f0eaa9326ff2_24 (e : Evidence) (c : Claim) :
    review check_f0eaa9326ff2_24 e c = .matchesText ↔ applies check_f0eaa9326ff2_24 e c :=
  matches_iff check_f0eaa9326ff2_24 e c
example : tests check_f0eaa9326ff2_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
