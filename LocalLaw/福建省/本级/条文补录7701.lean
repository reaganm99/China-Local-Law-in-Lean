import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三条（节选）　自贸试验区应当围绕立足两岸、服务全国、面向世界的战略要求，以制度创新为核心，坚持扩大开放与深化改革相结合，
协同原则与两端核对
-/
def check_8238a70eabf2_3 : Rule :=
  ⟨"自贸试验区应当围绕立足两岸、服务全国、面向世界的战略要求，以制度创新为核心，坚持", "扩大开放", "深化改革", .combine⟩
theorem rule_8238a70eabf2_3 (e : Evidence) :
    review check_8238a70eabf2_3 e = .matched ↔ confirmed check_8238a70eabf2_3 e :=
  matched_iff check_8238a70eabf2_3 e
example : tests check_8238a70eabf2_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第六条（节选）　土地监察实行以预防为主、预防与查处相结合的方针，
协同原则与两端核对
-/
def check_358088361cfc_6 : Rule :=
  ⟨"土地监察实行", "预防", "查处", .combine⟩
theorem rule_358088361cfc_6 (e : Evidence) :
    review check_358088361cfc_6 e = .matched ↔ confirmed check_358088361cfc_6 e :=
  matched_iff check_358088361cfc_6 e
example : tests check_358088361cfc_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第五条（节选）　企业职工基本养老保险实行社会统筹与个人账户相结合。
协同原则与两端核对
-/
def check_ba140424a521_5 : Rule :=
  ⟨"企业职工基本养老保险实行", "社会统筹", "个人账户", .combine⟩
theorem rule_ba140424a521_5 (e : Evidence) :
    review check_ba140424a521_5 e = .matched ↔ confirmed check_ba140424a521_5 e :=
  matched_iff check_ba140424a521_5 e
example : tests check_ba140424a521_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第九条（节选）　奖励见义勇为人员，实行精神鼓励、物质奖励和提供社会保障相结合的原则。
协同原则与两端核对
-/
def check_0f8ef197873c_9 : Rule :=
  ⟨"奖励见义勇为人员，实行", "物质奖励", "提供社会保障", .combine⟩
theorem rule_0f8ef197873c_9 (e : Evidence) :
    review check_0f8ef197873c_9 e = .matched ↔ confirmed check_0f8ef197873c_9 e :=
  matched_iff check_0f8ef197873c_9 e
example : tests check_0f8ef197873c_9 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第四条（节选）　机关效能建设工作坚持勤政与廉政相结合、依法治理与规范监督相结合、结果导向与优化过程相结合、机关主体与社会参与相结合的原则，
协同原则与两端核对
-/
def check_711703063382_4 : Rule :=
  ⟨"机关效能建设工作坚持", "勤政", "廉政", .combine⟩
theorem rule_711703063382_4 (e : Evidence) :
    review check_711703063382_4 e = .matched ↔ confirmed check_711703063382_4 e :=
  matched_iff check_711703063382_4 e
example : tests check_711703063382_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_184ed64d7549_3 : Rule :=
  ⟨"防震减灾工作，实行", "防御", "救助", .combine⟩
theorem rule_184ed64d7549_3 (e : Evidence) :
    review check_184ed64d7549_3 e = .matched ↔ confirmed check_184ed64d7549_3 e :=
  matched_iff check_184ed64d7549_3 e
example : tests check_184ed64d7549_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
