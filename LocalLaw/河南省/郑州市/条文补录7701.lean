import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十四条（节选）　绿化植物和设施的管护，按照专业管护与社会养护相结合的原则，
协同原则与两端核对
-/
def check_69f5f8104f3f_24 : Rule :=
  ⟨"绿化植物和设施的管护，按照", "专业管护", "社会养护", .combine⟩
theorem rule_69f5f8104f3f_24 (e : Evidence) :
    review check_69f5f8104f3f_24 e = .matched ↔ confirmed check_69f5f8104f3f_24 e :=
  matched_iff check_69f5f8104f3f_24 e
example : tests check_69f5f8104f3f_24 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三条（节选）　城市市容和环境卫生管理工作实行统一领导、分级负责、公众参与、社会监督、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_6c397e3ba8c3_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作实行", "教育", "处罚", .combine⟩
theorem rule_6c397e3ba8c3_3 (e : Evidence) :
    review check_6c397e3ba8c3_3 e = .matched ↔ confirmed check_6c397e3ba8c3_3 e :=
  matched_iff check_6c397e3ba8c3_3 e
example : tests check_6c397e3ba8c3_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三条（节选）　用水必须坚持开源与节流相结合、节流优先的方针，
协同原则与两端核对
-/
def check_93431f97273a_3 : Rule :=
  ⟨"用水必须坚持", "开源", "节流", .combine⟩
theorem rule_93431f97273a_3 (e : Evidence) :
    review check_93431f97273a_3 e = .matched ↔ confirmed check_93431f97273a_3 e :=
  matched_iff check_93431f97273a_3 e
example : tests check_93431f97273a_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
