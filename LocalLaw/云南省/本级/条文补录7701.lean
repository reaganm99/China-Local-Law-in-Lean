import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第三条（节选）　人才资源开发应当坚持以人为本、政府引导与市场运作相结合、统筹规划、注重效益的原则。
协同原则与两端核对
-/
def check_f96a3e24ac96_3 : Rule :=
  ⟨"人才资源开发应当坚持", "政府引导", "市场运作", .combine⟩
theorem rule_f96a3e24ac96_3 (e : Evidence) :
    review check_f96a3e24ac96_3 e = .matched ↔ confirmed check_f96a3e24ac96_3 e :=
  matched_iff check_f96a3e24ac96_3 e
example : tests check_f96a3e24ac96_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第八条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_82e591382a37_8 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_82e591382a37_8 (e : Evidence) :
    review check_82e591382a37_8 e = .matched ↔ confirmed check_82e591382a37_8 e :=
  matched_iff check_82e591382a37_8 e
example : tests check_82e591382a37_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第六条（节选）　坚持气象事业与经济建设发展相适应、地方气象事业与国家气象事业共同发展的原则，
协同原则与两端核对
-/
def check_c062fce615cc_6 : Rule :=
  ⟨"坚持", "气象事业", "经济建设发展", .adapt⟩
theorem rule_c062fce615cc_6 (e : Evidence) :
    review check_c062fce615cc_6 e = .matched ↔ confirmed check_c062fce615cc_6 e :=
  matched_iff check_c062fce615cc_6 e
example : tests check_c062fce615cc_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第四条（节选）　花卉产业遵循开放式发展、市场导向、科技促进、突出特色、引进与创新并重的原则，
并重原则与两端核对
-/
def check_a9c82b6ba4c4_4 : Rule :=
  ⟨"花卉产业遵循", "引进", "创新", .equalWeight⟩
theorem rule_a9c82b6ba4c4_4 (e : Evidence) :
    review check_a9c82b6ba4c4_4 e = .matched ↔ confirmed check_a9c82b6ba4c4_4 e :=
  matched_iff check_a9c82b6ba4c4_4 e
example : tests check_a9c82b6ba4c4_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
