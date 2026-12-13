import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第一条（节选）　为了加强吉林向海国家级自然保护区的管理，保护保护区内野生动植物资源及其栖息繁殖环境，维护生态平衡，促进科学研究，根据《中华人民共和国野生动物保护法》、《中华人民共和国森林法》和《中华人民共和国自然保护区条例》等法律法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_a52e78b2d8da_1 : Rule :=
  ⟨"为了加强吉林向海国家级自然保护区的管理，保护保护区内野生动植物资源及其栖息繁殖环境，维护生态平衡，促进科学研究，根据《中华人民共和国野生动物保护法》、《中华人民共和国森林法》和《中华人民共和国自然保护区条例》等法律法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_a52e78b2d8da_1 (e : Evidence) :
    review check_a52e78b2d8da_1 e = .recorded ↔ e.scope check_a52e78b2d8da_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a52e78b2d8da_1 e = .yes ∧ e.record check_a52e78b2d8da_1.action = .yes ∧
      e.follows check_a52e78b2d8da_1.basis check_a52e78b2d8da_1.action = .yes :=
  recorded_iff check_a52e78b2d8da_1 e
example : tests check_a52e78b2d8da_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》和相关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e13ee705a9d1_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》和相关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e13ee705a9d1_1 (e : Evidence) :
    review check_e13ee705a9d1_1 e = .recorded ↔ e.scope check_e13ee705a9d1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e13ee705a9d1_1 e = .yes ∧ e.record check_e13ee705a9d1_1.action = .yes ∧
      e.follows check_e13ee705a9d1_1.basis check_e13ee705a9d1_1.action = .yes :=
  recorded_iff check_e13ee705a9d1_1 e
example : tests check_e13ee705a9d1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》，结合本省实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_b609e7393bec_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》，", .circumstance, "结合本省实际", "制定本实施细则"⟩
theorem rule_b609e7393bec_1 (e : Evidence) :
    review check_b609e7393bec_1 e = .recorded ↔ e.scope check_b609e7393bec_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b609e7393bec_1 e = .yes ∧ e.record check_b609e7393bec_1.action = .yes ∧
      e.follows check_b609e7393bec_1.basis check_b609e7393bec_1.action = .yes :=
  recorded_iff check_b609e7393bec_1 e
example : tests check_b609e7393bec_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第一条（节选）　为了加强红色资源保护传承，充分发挥以“三地三摇篮”为标识的吉林省红色资源优势，传承红色基因、赓续红色血脉，培育和践行社会主义核心价值观，激发实现中华民族伟大复兴的强大精神力量，根据有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_72d025b3457e_1 : Rule :=
  ⟨"为了加强红色资源保护传承，充分发挥以“三地三摇篮”为标识的吉林省红色资源优势，传承红色基因、赓续红色血脉，培育和践行社会主义核心价值观，激发实现中华民族伟大复兴的强大精神力量，根据有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_72d025b3457e_1 (e : Evidence) :
    review check_72d025b3457e_1 e = .recorded ↔ e.scope check_72d025b3457e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_72d025b3457e_1 e = .yes ∧ e.record check_72d025b3457e_1.action = .yes ∧
      e.follows check_72d025b3457e_1.basis check_72d025b3457e_1.action = .yes :=
  recorded_iff check_72d025b3457e_1 e
example : tests check_72d025b3457e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第一条（节选）　为了做好防汛抗洪工作，保障人民生活财产安全和经济建设的顺利进行，根据《中华人民共和国水法》、《中华人民共和国防汛条例》等法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b7f3355d82a7_1 : Rule :=
  ⟨"为了做好防汛抗洪工作，保障人民生活财产安全和经济建设的顺利进行，根据《中华人民共和国水法》、《中华人民共和国防汛条例》等法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_b7f3355d82a7_1 (e : Evidence) :
    review check_b7f3355d82a7_1 e = .recorded ↔ e.scope check_b7f3355d82a7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b7f3355d82a7_1 e = .yes ∧ e.record check_b7f3355d82a7_1.action = .yes ∧
      e.follows check_b7f3355d82a7_1.basis check_b7f3355d82a7_1.action = .yes :=
  recorded_iff check_b7f3355d82a7_1 e
example : tests check_b7f3355d82a7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第一条（节选）　为了防御和减轻地震、火山灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_2d817a16367d_1 : Rule :=
  ⟨"为了防御和减轻地震、火山灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_2d817a16367d_1 (e : Evidence) :
    review check_2d817a16367d_1 e = .recorded ↔ e.scope check_2d817a16367d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2d817a16367d_1 e = .yes ∧ e.record check_2d817a16367d_1.action = .yes ∧
      e.follows check_2d817a16367d_1.basis check_2d817a16367d_1.action = .yes :=
  recorded_iff check_2d817a16367d_1 e
example : tests check_2d817a16367d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
