import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法）、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）和有关法律、法规的规定，结合本省实际，制定本细则。
地方制定条款中的本地实际
-/
def check_85a0262c198f_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法）、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）和有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本细则"⟩
theorem rule_85a0262c198f_1 (e : Evidence) :
    review check_85a0262c198f_1 e = .recorded ↔ e.scope check_85a0262c198f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_85a0262c198f_1 e = .yes ∧ e.record check_85a0262c198f_1.action = .yes ∧
      e.follows check_85a0262c198f_1.basis check_85a0262c198f_1.action = .yes :=
  recorded_iff check_85a0262c198f_1 e
example : tests check_85a0262c198f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第一条（节选）　根据《中华人民共和国森林法》（以下简称森林法）和《中华人民共和国森林法实施条例》（以下简称实施条例）及其他有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_00d744c7fbe9_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》（以下简称森林法）和《中华人民共和国森林法实施条例》（以下简称实施条例）及其他有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_00d744c7fbe9_1 (e : Evidence) :
    review check_00d744c7fbe9_1 e = .recorded ↔ e.scope check_00d744c7fbe9_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_00d744c7fbe9_1 e = .yes ∧ e.record check_00d744c7fbe9_1.action = .yes ∧
      e.follows check_00d744c7fbe9_1.basis check_00d744c7fbe9_1.action = .yes :=
  recorded_iff check_00d744c7fbe9_1 e
example : tests check_00d744c7fbe9_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第一条（节选）　根据《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_2ec49ccdef84_1 : Rule :=
  ⟨"根据《中华人民共和国水法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_2ec49ccdef84_1 (e : Evidence) :
    review check_2ec49ccdef84_1 e = .recorded ↔ e.scope check_2ec49ccdef84_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2ec49ccdef84_1 e = .yes ∧ e.record check_2ec49ccdef84_1.action = .yes ∧
      e.follows check_2ec49ccdef84_1.basis check_2ec49ccdef84_1.action = .yes :=
  recorded_iff check_2ec49ccdef84_1 e
example : tests check_2ec49ccdef84_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性、生态平衡和公共卫生安全，推进生态文明建设，根据《中华人民共和国野生动物保护法》、《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》、《中华人民共和国陆生野生动物保护实施条例》、《中华人民共和国水生野生动物保护实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_cb938474e9d3_1 : Rule :=
  ⟨"为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性、生态平衡和公共卫生安全，推进生态文明建设，根据《中华人民共和国野生动物保护法》、《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》、《中华人民共和国陆生野生动物保护实施条例》、《中华人民共和国水生野生动物保护实施条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_cb938474e9d3_1 (e : Evidence) :
    review check_cb938474e9d3_1 e = .recorded ↔ e.scope check_cb938474e9d3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cb938474e9d3_1 e = .yes ∧ e.record check_cb938474e9d3_1.action = .yes ∧
      e.follows check_cb938474e9d3_1.basis check_cb938474e9d3_1.action = .yes :=
  recorded_iff check_cb938474e9d3_1 e
example : tests check_cb938474e9d3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第一条（节选）　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，保障社会主义现代化建设顺利进行，根据《中华人民共和国防洪法》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_3744af96fb70_1 : Rule :=
  ⟨"为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，保障社会主义现代化建设顺利进行，根据《中华人民共和国防洪法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_3744af96fb70_1 (e : Evidence) :
    review check_3744af96fb70_1 e = .recorded ↔ e.scope check_3744af96fb70_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3744af96fb70_1 e = .yes ∧ e.record check_3744af96fb70_1.action = .yes ∧
      e.follows check_3744af96fb70_1.basis check_3744af96fb70_1.action = .yes :=
  recorded_iff check_3744af96fb70_1 e
example : tests check_3744af96fb70_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_63d1cbdae674_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_63d1cbdae674_1 (e : Evidence) :
    review check_63d1cbdae674_1 e = .recorded ↔ e.scope check_63d1cbdae674_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_63d1cbdae674_1 e = .yes ∧ e.record check_63d1cbdae674_1.action = .yes ∧
      e.follows check_63d1cbdae674_1.basis check_63d1cbdae674_1.action = .yes :=
  recorded_iff check_63d1cbdae674_1 e
example : tests check_63d1cbdae674_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
