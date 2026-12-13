import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第三条（节选）　河道防洪岸线实行统一管理与分级负责相结合的原则。
协同原则与两端核对
-/
def check_934be0f954a0_3 : Rule :=
  ⟨"河道防洪岸线实行", "统一管理", "分级负责", .combine⟩
theorem rule_934be0f954a0_3 (e : Evidence) :
    review check_934be0f954a0_3 e = .matched ↔ confirmed check_934be0f954a0_3 e :=
  matched_iff check_934be0f954a0_3 e
example : tests check_934be0f954a0_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第九条（节选）　蔬菜基地的开发建设，应依靠科学技术，因地制宜，坚持改造现有基地和开发新基地相结合，
协同原则与两端核对
-/
def check_32a5609c54be_9 : Rule :=
  ⟨"蔬菜基地的开发建设，应依靠科学技术，因地制宜，坚持", "改造现有基地", "开发新基地", .combine⟩
theorem rule_32a5609c54be_9 (e : Evidence) :
    review check_32a5609c54be_9 e = .matched ↔ confirmed check_32a5609c54be_9 e :=
  matched_iff check_32a5609c54be_9 e
example : tests check_32a5609c54be_9 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第四条（节选）　闽剧保护传承应当注重其真实性、整体性和传承性，坚持保护、传承与发展并重原则。
并重原则与两端核对
-/
def check_1087593c9d7e_4 : Rule :=
  ⟨"闽剧保护传承应当注重其真实性、整体性和传承性，坚持", "传承", "发展", .equalWeight⟩
theorem rule_1087593c9d7e_4 (e : Evidence) :
    review check_1087593c9d7e_4 e = .matched ↔ confirmed check_1087593c9d7e_4 e :=
  matched_iff check_1087593c9d7e_4 e
example : tests check_1087593c9d7e_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
