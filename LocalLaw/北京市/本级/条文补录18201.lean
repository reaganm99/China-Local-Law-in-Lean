import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业发展，发挥中医药在医疗卫生与健康事业中的独特作用，增进人民健康，促进健康北京建设，根据《中华人民共和国中医药法》等有关法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_45fd5cbb52ca_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业发展，发挥中医药在医疗卫生与健康事业中的独特作用，增进人民健康，促进健康北京建设，根据《中华人民共和国中医药法》等有关法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_45fd5cbb52ca_1 (e : Evidence) :
    review check_45fd5cbb52ca_1 e = .recorded ↔ e.scope check_45fd5cbb52ca_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45fd5cbb52ca_1 e = .yes ∧ e.record check_45fd5cbb52ca_1.action = .yes ∧
      e.follows check_45fd5cbb52ca_1.basis check_45fd5cbb52ca_1.action = .yes :=
  recorded_iff check_45fd5cbb52ca_1 e
example : tests check_45fd5cbb52ca_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合本市具体情况，制定本实施细则。
地方制定条款中的本地实际
-/
def check_ca5e1d356da0_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合本市具体情况", "制定本实施细则"⟩
theorem rule_ca5e1d356da0_1 (e : Evidence) :
    review check_ca5e1d356da0_1 e = .recorded ↔ e.scope check_ca5e1d356da0_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ca5e1d356da0_1 e = .yes ∧ e.record check_ca5e1d356da0_1.action = .yes ∧
      e.follows check_ca5e1d356da0_1.basis check_ca5e1d356da0_1.action = .yes :=
  recorded_iff check_ca5e1d356da0_1 e
example : tests check_ca5e1d356da0_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第一条（节选）　为了落实北京城市总体规划，以新时代首都发展为统领推动城市更新，加强“四个中心”功能建设，提高“四个服务”水平，优化城市功能和空间布局，改善人居环境，加强历史文化保护传承，激发城市活力，促进城市高质量发展，建设国际一流的和谐宜居之都，根据有关法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_491eeed24ef3_1 : Rule :=
  ⟨"为了落实北京城市总体规划，以新时代首都发展为统领推动城市更新，加强“四个中心”功能建设，提高“四个服务”水平，优化城市功能和空间布局，改善人居环境，加强历史文化保护传承，激发城市活力，促进城市高质量发展，建设国际一流的和谐宜居之都，根据有关法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_491eeed24ef3_1 (e : Evidence) :
    review check_491eeed24ef3_1 e = .recorded ↔ e.scope check_491eeed24ef3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_491eeed24ef3_1 e = .yes ∧ e.record check_491eeed24ef3_1.action = .yes ∧
      e.follows check_491eeed24ef3_1.basis check_491eeed24ef3_1.action = .yes :=
  recorded_iff check_491eeed24ef3_1 e
example : tests check_491eeed24ef3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第一条（节选）　根据《中华人民共和国渔业法》，结合本市实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_a9d6f84a4a88_1 : Rule :=
  ⟨"根据《中华人民共和国渔业法》，", .circumstance, "结合本市实际情况", "制定本办法"⟩
theorem rule_a9d6f84a4a88_1 (e : Evidence) :
    review check_a9d6f84a4a88_1 e = .recorded ↔ e.scope check_a9d6f84a4a88_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a9d6f84a4a88_1 e = .yes ∧ e.record check_a9d6f84a4a88_1.action = .yes ∧
      e.follows check_a9d6f84a4a88_1.basis check_a9d6f84a4a88_1.action = .yes :=
  recorded_iff check_a9d6f84a4a88_1 e
example : tests check_a9d6f84a4a88_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第一条（节选）　为了加强社会主义精神文明建设，维护社会治安秩序，严厉禁止赌博活动，根据国家有关法律、法规，结合本市实际情况，制定本条例。
地方制定条款中的本地实际
-/
def check_2b21dabd7d8d_1 : Rule :=
  ⟨"为了加强社会主义精神文明建设，维护社会治安秩序，严厉禁止赌博活动，根据国家有关法律、法规，", .circumstance, "结合本市实际情况", "制定本条例"⟩
theorem rule_2b21dabd7d8d_1 (e : Evidence) :
    review check_2b21dabd7d8d_1 e = .recorded ↔ e.scope check_2b21dabd7d8d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b21dabd7d8d_1 e = .yes ∧ e.record check_2b21dabd7d8d_1.action = .yes ∧
      e.follows check_2b21dabd7d8d_1.basis check_2b21dabd7d8d_1.action = .yes :=
  recorded_iff check_2b21dabd7d8d_1 e
example : tests check_2b21dabd7d8d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98
原文节选
第一条（节选）　根据《中华人民共和国行政处罚法》第十三条的规定，结合本市实际情况，制定本规定。
地方制定条款中的本地实际
-/
def check_6c11a0c25025_1 : Rule :=
  ⟨"根据《中华人民共和国行政处罚法》第十三条的规定，", .circumstance, "结合本市实际情况", "制定本规定"⟩
theorem rule_6c11a0c25025_1 (e : Evidence) :
    review check_6c11a0c25025_1 e = .recorded ↔ e.scope check_6c11a0c25025_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6c11a0c25025_1 e = .yes ∧ e.record check_6c11a0c25025_1.action = .yes ∧
      e.follows check_6c11a0c25025_1.basis check_6c11a0c25025_1.action = .yes :=
  recorded_iff check_6c11a0c25025_1 e
example : tests check_6c11a0c25025_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第一条（节选）　为了加强野生动物保护管理，维护生物多样性和生态平衡，保障人民群众身体健康和公共卫生安全，推进首都生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》等法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_57c160480a31_1 : Rule :=
  ⟨"为了加强野生动物保护管理，维护生物多样性和生态平衡，保障人民群众身体健康和公共卫生安全，推进首都生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》等法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_57c160480a31_1 (e : Evidence) :
    review check_57c160480a31_1 e = .recorded ↔ e.scope check_57c160480a31_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_57c160480a31_1 e = .yes ∧ e.record check_57c160480a31_1.action = .yes ∧
      e.follows check_57c160480a31_1.basis check_57c160480a31_1.action = .yes :=
  recorded_iff check_57c160480a31_1 e
example : tests check_57c160480a31_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
