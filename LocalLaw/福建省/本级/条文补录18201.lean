import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第一条（节选）　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合我省实际，制定本规则。
地方制定条款中的本地实际
-/
def check_08620a7be872_1 : Rule :=
  ⟨"根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，", .circumstance, "结合我省实际", "制定本规则"⟩
theorem rule_08620a7be872_1 (e : Evidence) :
    review check_08620a7be872_1 e = .recorded ↔ e.scope check_08620a7be872_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_08620a7be872_1 e = .yes ∧ e.record check_08620a7be872_1.action = .yes ∧
      e.follows check_08620a7be872_1.basis check_08620a7be872_1.action = .yes :=
  recorded_iff check_08620a7be872_1 e
example : tests check_08620a7be872_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合我省实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_27c48bbf3fdd_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合我省实际", "制定本实施细则"⟩
theorem rule_27c48bbf3fdd_1 (e : Evidence) :
    review check_27c48bbf3fdd_1 e = .recorded ↔ e.scope check_27c48bbf3fdd_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_27c48bbf3fdd_1 e = .yes ∧ e.record check_27c48bbf3fdd_1.action = .yes ∧
      e.follows check_27c48bbf3fdd_1.basis check_27c48bbf3fdd_1.action = .yes :=
  recorded_iff check_27c48bbf3fdd_1 e
example : tests check_27c48bbf3fdd_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第一条（节选）　根据《中华人民共和国会计法》和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f07590512103_1 : Rule :=
  ⟨"根据《中华人民共和国会计法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f07590512103_1 (e : Evidence) :
    review check_f07590512103_1 e = .recorded ↔ e.scope check_f07590512103_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f07590512103_1 e = .yes ∧ e.record check_f07590512103_1.action = .yes ∧
      e.follows check_f07590512103_1.basis check_f07590512103_1.action = .yes :=
  recorded_iff check_f07590512103_1 e
example : tests check_f07590512103_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第一条（节选）　根据《中华人民共和国矿山安全法》（以下简称矿山安全法）第四十九条的规定，结合本省实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_536d3066d874_1 : Rule :=
  ⟨"根据《中华人民共和国矿山安全法》（以下简称矿山安全法）第四十九条的规定，", .circumstance, "结合本省实际情况", "制定本办法"⟩
theorem rule_536d3066d874_1 (e : Evidence) :
    review check_536d3066d874_1 e = .recorded ↔ e.scope check_536d3066d874_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_536d3066d874_1 e = .yes ∧ e.record check_536d3066d874_1.action = .yes ∧
      e.follows check_536d3066d874_1.basis check_536d3066d874_1.action = .yes :=
  recorded_iff check_536d3066d874_1 e
example : tests check_536d3066d874_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_cfc84faa2a5f_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_cfc84faa2a5f_1 (e : Evidence) :
    review check_cfc84faa2a5f_1 e = .recorded ↔ e.scope check_cfc84faa2a5f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cfc84faa2a5f_1 e = .yes ∧ e.record check_cfc84faa2a5f_1.action = .yes ∧
      e.follows check_cfc84faa2a5f_1.basis check_cfc84faa2a5f_1.action = .yes :=
  recorded_iff check_cfc84faa2a5f_1 e
example : tests check_cfc84faa2a5f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第一条（节选）　为加强森林和野生动物类型自然保护区的建设和管理，保护生物生存环境，拯救珍贵、濒危生物物种，推动生物多样性保护事业的发展，根据《中华人民共和国森林法》和《中华人民共和国野生动物保护法》等法律、法规规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_8c2a5e439b99_1 : Rule :=
  ⟨"为加强森林和野生动物类型自然保护区的建设和管理，保护生物生存环境，拯救珍贵、濒危生物物种，推动生物多样性保护事业的发展，根据《中华人民共和国森林法》和《中华人民共和国野生动物保护法》等法律、法规规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_8c2a5e439b99_1 (e : Evidence) :
    review check_8c2a5e439b99_1 e = .recorded ↔ e.scope check_8c2a5e439b99_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8c2a5e439b99_1 e = .yes ∧ e.record check_8c2a5e439b99_1.action = .yes ∧
      e.follows check_8c2a5e439b99_1.basis check_8c2a5e439b99_1.action = .yes :=
  recorded_iff check_8c2a5e439b99_1 e
example : tests check_8c2a5e439b99_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第一条（节选）　根据《中华人民共和国森林法》和《中华人民共和国森林法实施条例》，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_16e65e9f344c_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》和《中华人民共和国森林法实施条例》，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_16e65e9f344c_1 (e : Evidence) :
    review check_16e65e9f344c_1 e = .recorded ↔ e.scope check_16e65e9f344c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_16e65e9f344c_1 e = .yes ∧ e.record check_16e65e9f344c_1.action = .yes ∧
      e.follows check_16e65e9f344c_1.basis check_16e65e9f344c_1.action = .yes :=
  recorded_iff check_16e65e9f344c_1 e
example : tests check_16e65e9f344c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第一条（节选）　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，根据《中华人民共和国防洪法》等有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f0948cd3f72e_1 : Rule :=
  ⟨"为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，根据《中华人民共和国防洪法》等有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_f0948cd3f72e_1 (e : Evidence) :
    review check_f0948cd3f72e_1 e = .recorded ↔ e.scope check_f0948cd3f72e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f0948cd3f72e_1 e = .yes ∧ e.record check_f0948cd3f72e_1.action = .yes ∧
      e.follows check_f0948cd3f72e_1.basis check_f0948cd3f72e_1.action = .yes :=
  recorded_iff check_f0948cd3f72e_1 e
example : tests check_f0948cd3f72e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_184ed64d7549_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_184ed64d7549_1 (e : Evidence) :
    review check_184ed64d7549_1 e = .recorded ↔ e.scope check_184ed64d7549_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_184ed64d7549_1 e = .yes ∧ e.record check_184ed64d7549_1.action = .yes ∧
      e.follows check_184ed64d7549_1.basis check_184ed64d7549_1.action = .yes :=
  recorded_iff check_184ed64d7549_1 e
example : tests check_184ed64d7549_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
