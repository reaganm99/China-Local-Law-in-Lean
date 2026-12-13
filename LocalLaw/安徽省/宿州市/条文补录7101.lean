import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6504949c0f4e_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6504949c0f4e_1 (e : Evidence) :
    review check_6504949c0f4e_1 e = .allSupported ↔ aligned check_6504949c0f4e_1 e :=
  allSupported_iff check_6504949c0f4e_1 e
example : tests check_6504949c0f4e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第一条（节选）　为了促进公园的建设与管理，加快公园事业发展，改善生态和人居环境，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad63e44c3c02_1 : Rule :=
  ⟨"促进公园的建设与管理", "加快公园事业发展", ["改善生态和人居环境"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ad63e44c3c02_1 (e : Evidence) :
    review check_ad63e44c3c02_1 e = .allSupported ↔ aligned check_ad63e44c3c02_1 e :=
  allSupported_iff check_ad63e44c3c02_1 e
example : tests check_ad63e44c3c02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第一条（节选）　为了规范农村垃圾治理，改善农村生活环境，推进美丽乡村建设，根据《中华人民共和国生态环境法典》和有关法律、行政法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_224267fe70b0_1 : Rule :=
  ⟨"规范农村垃圾治理", "改善农村生活环境", ["推进美丽乡村建设"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规规定"), (some "结合本市实际")⟩
theorem rule_224267fe70b0_1 (e : Evidence) :
    review check_224267fe70b0_1 e = .allSupported ↔ aligned check_224267fe70b0_1 e :=
  allSupported_iff check_224267fe70b0_1 e
example : tests check_224267fe70b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第一条（节选）　为了加强夹沟香稻米保护，促进夹沟香稻米产业持续健康发展，根据《中华人民共和国农产品质量安全法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5457261f9b26_1 : Rule :=
  ⟨"加强夹沟香稻米保护", "促进夹沟香稻米产业持续健康发展", [], (some "根据《中华人民共和国农产品质量安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5457261f9b26_1 (e : Evidence) :
    review check_5457261f9b26_1 e = .allSupported ↔ aligned check_5457261f9b26_1 e :=
  allSupported_iff check_5457261f9b26_1 e
example : tests check_5457261f9b26_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第一条（节选）　为了加强淮海战役红色资源保护，传承红色基因，弘扬淮海战役精神，培育和践行社会主义核心价值观，根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_194f2de6a466_1 : Rule :=
  ⟨"加强淮海战役红色资源保护", "传承红色基因", ["弘扬淮海战役精神", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_194f2de6a466_1 (e : Evidence) :
    review check_194f2de6a466_1 e = .allSupported ↔ aligned check_194f2de6a466_1 e :=
  allSupported_iff check_194f2de6a466_1 e
example : tests check_194f2de6a466_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第一条（节选）　为了传承和弘扬符离集烧鸡文化，促进符离集烧鸡产业高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f1cb2e3f6ed_1 : Rule :=
  ⟨"传承和弘扬符离集烧鸡文化", "促进符离集烧鸡产业高质量发展", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0f1cb2e3f6ed_1 (e : Evidence) :
    review check_0f1cb2e3f6ed_1 e = .allSupported ↔ aligned check_0f1cb2e3f6ed_1 e :=
  allSupported_iff check_0f1cb2e3f6ed_1 e
example : tests check_0f1cb2e3f6ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第一条（节选）　为了修复采石场环境，促进经济社会和环境的协调发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c8d379578ef_1 : Rule :=
  ⟨"修复采石场环境", "促进经济社会和环境的协调发展", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5c8d379578ef_1 (e : Evidence) :
    review check_5c8d379578ef_1 e = .allSupported ↔ aligned check_5c8d379578ef_1 e :=
  allSupported_iff check_5c8d379578ef_1 e
example : tests check_5c8d379578ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第一条（节选）　为了保护非物质文化遗产，继承和弘扬中华民族优秀传统文化，推进文化强市建设，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_84a1fb93c52a_1 : Rule :=
  ⟨"保护非物质文化遗产", "继承和弘扬中华民族优秀传统文化", ["推进文化强市建设"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_84a1fb93c52a_1 (e : Evidence) :
    review check_84a1fb93c52a_1 e = .allSupported ↔ aligned check_84a1fb93c52a_1 e :=
  allSupported_iff check_84a1fb93c52a_1 e
example : tests check_84a1fb93c52a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，根据《中华人民共和国生态环境法典》《中华人民共和国水法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3287b0b949c7_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3287b0b949c7_1 (e : Evidence) :
    review check_3287b0b949c7_1 e = .allSupported ↔ aligned check_3287b0b949c7_1 e :=
  allSupported_iff check_3287b0b949c7_1 e
example : tests check_3287b0b949c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第一条（节选）　为了促进高标准农田建设和保护，提升粮食安全保障能力，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》《基本农田保护条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0245da39adc3_1 : Rule :=
  ⟨"促进高标准农田建设和保护", "提升粮食安全保障能力", [], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》《基本农田保护条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0245da39adc3_1 (e : Evidence) :
    review check_0245da39adc3_1 e = .allSupported ↔ aligned check_0245da39adc3_1 e :=
  allSupported_iff check_0245da39adc3_1 e
example : tests check_0245da39adc3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
