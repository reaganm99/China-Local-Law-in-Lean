import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第七条（节选）　人大常委会应当坚持备案审查工作与人大代表工作相结合，
协同原则与两端核对
-/
def check_db50c4654fe3_7 : Rule :=
  ⟨"人大常委会应当坚持", "备案审查工作", "人大代表工作", .combine⟩
theorem rule_db50c4654fe3_7 (e : Evidence) :
    review check_db50c4654fe3_7 e = .matched ↔ confirmed check_db50c4654fe3_7 e :=
  matched_iff check_db50c4654fe3_7 e
example : tests check_db50c4654fe3_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第三条（节选）　本市工业设计发展坚持政府引导与市场主导相结合、设计引领与产业发展相结合、设计创新与绿色转型相结合的原则。
协同原则与两端核对
-/
def check_0603ba94536e_3 : Rule :=
  ⟨"本市工业设计发展坚持", "政府引导", "市场主导", .combine⟩
theorem rule_0603ba94536e_3 (e : Evidence) :
    review check_0603ba94536e_3 e = .matched ↔ confirmed check_0603ba94536e_3 e :=
  matched_iff check_0603ba94536e_3 e
example : tests check_0603ba94536e_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第五条（节选）　林地的保护和利用管理，实行土地管理部门统一管理和林业主管部门专业管理相结合的原则。
协同原则与两端核对
-/
def check_2e959ad86fb5_5 : Rule :=
  ⟨"林地的保护和利用管理，实行", "土地管理部门统一管理", "林业主管部门专业管理", .combine⟩
theorem rule_2e959ad86fb5_5 (e : Evidence) :
    review check_2e959ad86fb5_5 e = .matched ↔ confirmed check_2e959ad86fb5_5 e :=
  matched_iff check_2e959ad86fb5_5 e
example : tests check_2e959ad86fb5_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第二十六条（节选）　行政执法部门对生态环境违法行为实施行政处罚，坚持处罚与教育相结合，
协同原则与两端核对
-/
def check_37dd5b3ab33a_26 : Rule :=
  ⟨"行政执法部门对生态环境违法行为实施行政处罚，坚持", "处罚", "教育", .combine⟩
theorem rule_37dd5b3ab33a_26 (e : Evidence) :
    review check_37dd5b3ab33a_26 e = .matched ↔ confirmed check_37dd5b3ab33a_26 e :=
  matched_iff check_37dd5b3ab33a_26 e
example : tests check_37dd5b3ab33a_26 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第三条（节选）　防震减灾工作实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_552d0ab6a9d8_3 : Rule :=
  ⟨"防震减灾工作实行", "防御", "救助", .combine⟩
theorem rule_552d0ab6a9d8_3 (e : Evidence) :
    review check_552d0ab6a9d8_3 e = .matched ↔ confirmed check_552d0ab6a9d8_3 e :=
  matched_iff check_552d0ab6a9d8_3 e
example : tests check_552d0ab6a9d8_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
