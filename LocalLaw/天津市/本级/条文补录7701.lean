import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第七条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_0c36f6d1d318_7 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_0c36f6d1d318_7 (e : Evidence) :
    review check_0c36f6d1d318_7 e = .matched ↔ confirmed check_0c36f6d1d318_7 e :=
  matched_iff check_0c36f6d1d318_7 e
example : tests check_0c36f6d1d318_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二条（节选）　本市促进商业发展，坚持发挥市场作用与政府引导相结合，
协同原则与两端核对
-/
def check_40171d116b14_2 : Rule :=
  ⟨"本市促进商业发展，坚持", "发挥市场作用", "政府引导", .combine⟩
theorem rule_40171d116b14_2 (e : Evidence) :
    review check_40171d116b14_2 e = .matched ↔ confirmed check_40171d116b14_2 e :=
  matched_iff check_40171d116b14_2 e
example : tests check_40171d116b14_2 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第七条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_2f5eb3d9452c_7 : Rule :=
  ⟨"制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_2f5eb3d9452c_7 (e : Evidence) :
    review check_2f5eb3d9452c_7 e = .matched ↔ confirmed check_2f5eb3d9452c_7 e :=
  matched_iff check_2f5eb3d9452c_7 e
example : tests check_2f5eb3d9452c_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第五条（节选）　基本养老保险费由用人单位和职工个人共同负担，实行社会统筹与个人账户相结合。
协同原则与两端核对
-/
def check_8f06f2d45a09_5 : Rule :=
  ⟨"基本养老保险费由用人单位和职工个人共同负担，实行", "社会统筹", "个人账户", .combine⟩
theorem rule_8f06f2d45a09_5 (e : Evidence) :
    review check_8f06f2d45a09_5 e = .matched ↔ confirmed check_8f06f2d45a09_5 e :=
  matched_iff check_8f06f2d45a09_5 e
example : tests check_8f06f2d45a09_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十四条（节选）　按照社会统筹与个人账户相结合的原则，
协同原则与两端核对
-/
def check_8f06f2d45a09_14 : Rule :=
  ⟨"按照", "社会统筹", "个人账户", .combine⟩
theorem rule_8f06f2d45a09_14 (e : Evidence) :
    review check_8f06f2d45a09_14 e = .matched ↔ confirmed check_8f06f2d45a09_14 e :=
  matched_iff check_8f06f2d45a09_14 e
example : tests check_8f06f2d45a09_14 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十三条（节选）　坚持自然恢复与人工修复相结合，
协同原则与两端核对
-/
def check_bff3b40f8659_33 : Rule :=
  ⟨"坚持", "自然恢复", "人工修复", .combine⟩
theorem rule_bff3b40f8659_33 (e : Evidence) :
    review check_bff3b40f8659_33 e = .matched ↔ confirmed check_bff3b40f8659_33 e :=
  matched_iff check_bff3b40f8659_33 e
example : tests check_bff3b40f8659_33 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第三条（节选）　预防和治理校园欺凌应当坚持教育与保护相结合，
协同原则与两端核对
-/
def check_7c815777aa26_3 : Rule :=
  ⟨"预防和治理校园欺凌应当坚持", "教育", "保护", .combine⟩
theorem rule_7c815777aa26_3 (e : Evidence) :
    review check_7c815777aa26_3 e = .matched ↔ confirmed check_7c815777aa26_3 e :=
  matched_iff check_7c815777aa26_3 e
example : tests check_7c815777aa26_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二条（节选）　预防未成年人犯罪，应当坚持教育和保护相结合，
协同原则与两端核对
-/
def check_7748fcb17c58_2 : Rule :=
  ⟨"预防未成年人犯罪，应当坚持", "教育", "保护", .combine⟩
theorem rule_7748fcb17c58_2 (e : Evidence) :
    review check_7748fcb17c58_2 e = .matched ↔ confirmed check_7748fcb17c58_2 e :=
  matched_iff check_7748fcb17c58_2 e
example : tests check_7748fcb17c58_2 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
