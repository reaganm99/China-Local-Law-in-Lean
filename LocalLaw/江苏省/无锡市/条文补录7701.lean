import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第三条（节选）　对养犬活动实行管理和服务相结合，
协同原则与两端核对
-/
def check_5109e43796b2_3 : Rule :=
  ⟨"对养犬活动实行", "管理", "服务", .combine⟩
theorem rule_5109e43796b2_3 (e : Evidence) :
    review check_5109e43796b2_3 e = .matched ↔ confirmed check_5109e43796b2_3 e :=
  matched_iff check_5109e43796b2_3 e
example : tests check_5109e43796b2_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三十七条（节选）　市人民政府、两河沿岸区人民政府应当坚持保护与发展相统一的原则，
协同原则与两端核对
-/
def check_411d801f030f_37 : Rule :=
  ⟨"市人民政府、两河沿岸区人民政府应当坚持", "保护", "发展", .unify⟩
theorem rule_411d801f030f_37 (e : Evidence) :
    review check_411d801f030f_37 e = .matched ↔ confirmed check_411d801f030f_37 e :=
  matched_iff check_411d801f030f_37 e
example : tests check_411d801f030f_37 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三条（节选）　奖励和保护见义勇为人员，应当客观、公正、及时、有效，遵循政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
协同原则与两端核对
-/
def check_58f8394d5e5b_3 : Rule :=
  ⟨"奖励和保护见义勇为人员，应当客观、公正、及时、有效，遵循", "抚恤优待", "社会保障", .combine⟩
theorem rule_58f8394d5e5b_3 (e : Evidence) :
    review check_58f8394d5e5b_3 e = .matched ↔ confirmed check_58f8394d5e5b_3 e :=
  matched_iff check_58f8394d5e5b_3 e
example : tests check_58f8394d5e5b_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第三条（节选）　促进旅游业发展应当坚持与新型工业化、信息化、城镇化和农业现代化相结合，
协同原则与两端核对
-/
def check_f83dc4fde213_3 : Rule :=
  ⟨"促进旅游业发展应当坚持", "城镇化", "农业现代化", .combine⟩
theorem rule_f83dc4fde213_3 (e : Evidence) :
    review check_f83dc4fde213_3 e = .matched ↔ confirmed check_f83dc4fde213_3 e :=
  matched_iff check_f83dc4fde213_3 e
example : tests check_f83dc4fde213_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第六条（节选）　河道管理实行统一管理与分级管理相结合，
协同原则与两端核对
-/
def check_5aba2b9d4b26_6 : Rule :=
  ⟨"河道管理实行", "统一管理", "分级管理", .combine⟩
theorem rule_5aba2b9d4b26_6 (e : Evidence) :
    review check_5aba2b9d4b26_6 e = .matched ↔ confirmed check_5aba2b9d4b26_6 e :=
  matched_iff check_5aba2b9d4b26_6 e
example : tests check_5aba2b9d4b26_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第五条（节选）　预防职务犯罪实行法治和德治相结合、专项预防和社会预防相结合、专门工作和群众工作相结合，
协同原则与两端核对
-/
def check_5aa3f0165e47_5 : Rule :=
  ⟨"预防职务犯罪实行", "法治", "德治", .combine⟩
theorem rule_5aa3f0165e47_5 (e : Evidence) :
    review check_5aa3f0165e47_5 e = .matched ↔ confirmed check_5aa3f0165e47_5 e :=
  matched_iff check_5aa3f0165e47_5 e
example : tests check_5aa3f0165e47_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
