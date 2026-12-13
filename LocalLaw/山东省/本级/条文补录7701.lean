import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三十七条（节选）　人才激励应当坚持精神激励和物质激励相结合的原则，
协同原则与两端核对
-/
def check_1322f8e03c76_37 : Rule :=
  ⟨"人才激励应当坚持", "精神激励", "物质激励", .combine⟩
theorem rule_1322f8e03c76_37 (e : Evidence) :
    review check_1322f8e03c76_37 e = .matched ↔ confirmed check_1322f8e03c76_37 e :=
  matched_iff check_1322f8e03c76_37 e
example : tests check_1322f8e03c76_37 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第十八条（节选）　企业实施技术改造应当坚持创新和改造相结合，
协同原则与两端核对
-/
def check_c5d6378a7c8d_18 : Rule :=
  ⟨"企业实施技术改造应当坚持", "创新", "改造", .combine⟩
theorem rule_c5d6378a7c8d_18 (e : Evidence) :
    review check_c5d6378a7c8d_18 e = .matched ↔ confirmed check_c5d6378a7c8d_18 e :=
  matched_iff check_c5d6378a7c8d_18 e
example : tests check_c5d6378a7c8d_18 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第三条（节选）　本省把扩大就业放在经济社会发展的突出位置，统筹城乡就业，实施积极的就业政策，坚持劳动者自主择业、市场调节就业和政府促进就业相结合的方针，
协同原则与两端核对
-/
def check_b44000a27e24_3 : Rule :=
  ⟨"本省把扩大就业放在经济社会发展的突出位置，统筹城乡就业，实施积极的就业政策，坚持", "市场调节就业", "政府促进就业", .combine⟩
theorem rule_b44000a27e24_3 (e : Evidence) :
    review check_b44000a27e24_3 e = .matched ↔ confirmed check_b44000a27e24_3 e :=
  matched_iff check_b44000a27e24_3 e
example : tests check_b44000a27e24_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第十条（节选）　残疾预防工作应当覆盖全人群和全生命周期，以社区和家庭为基础，坚持普遍预防和重点防控相结合，
协同原则与两端核对
-/
def check_3fb46c567450_10 : Rule :=
  ⟨"残疾预防工作应当覆盖全人群和全生命周期，以社区和家庭为基础，坚持", "普遍预防", "重点防控", .combine⟩
theorem rule_3fb46c567450_10 (e : Evidence) :
    review check_3fb46c567450_10 e = .matched ↔ confirmed check_3fb46c567450_10 e :=
  matched_iff check_3fb46c567450_10 e
example : tests check_3fb46c567450_10 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第三条（节选）　防震减灾工作实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_b9015641e74c_3 : Rule :=
  ⟨"防震减灾工作实行", "防御", "救助", .combine⟩
theorem rule_b9015641e74c_3 (e : Evidence) :
    review check_b9015641e74c_3 e = .matched ↔ confirmed check_b9015641e74c_3 e :=
  matched_iff check_b9015641e74c_3 e
example : tests check_b9015641e74c_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
