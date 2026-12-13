import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第一条（节选）　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_7056a9596333_1 : Rule :=
  ⟨"根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_7056a9596333_1 (e : Evidence) :
    review check_7056a9596333_1 e = .recorded ↔ e.scope check_7056a9596333_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7056a9596333_1 e = .yes ∧ e.record check_7056a9596333_1.action = .yes ∧
      e.follows check_7056a9596333_1.basis check_7056a9596333_1.action = .yes :=
  recorded_iff check_7056a9596333_1 e
example : tests check_7056a9596333_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0e45163ae4
原文节选
第一条（节选）　根据《中华人民共和国行政处罚法》的规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_e2e202db301c_1 : Rule :=
  ⟨"根据《中华人民共和国行政处罚法》的规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_e2e202db301c_1 (e : Evidence) :
    review check_e2e202db301c_1 e = .recorded ↔ e.scope check_e2e202db301c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e2e202db301c_1 e = .yes ∧ e.record check_e2e202db301c_1.action = .yes ∧
      e.follows check_e2e202db301c_1.basis check_e2e202db301c_1.action = .yes :=
  recorded_iff check_e2e202db301c_1 e
example : tests check_e2e202db301c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本省实际，制定本规则。
地方制定条款中的本地实际
-/
def check_5b9d75f7c1e4_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，", .circumstance, "结合本省实际", "制定本规则"⟩
theorem rule_5b9d75f7c1e4_1 (e : Evidence) :
    review check_5b9d75f7c1e4_1 e = .recorded ↔ e.scope check_5b9d75f7c1e4_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5b9d75f7c1e4_1 e = .yes ∧ e.record check_5b9d75f7c1e4_1.action = .yes ∧
      e.follows check_5b9d75f7c1e4_1.basis check_5b9d75f7c1e4_1.action = .yes :=
  recorded_iff check_5b9d75f7c1e4_1 e
example : tests check_5b9d75f7c1e4_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关规定和省人民代表大会的实践经验，制定本规则。
地方制定条款所引依据
-/
def check_c00bf9c04d49_1 : Rule :=
  ⟨"本法规的制定背景与适用版本", .standard, "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关规定和省人民代表大会的实践经验", "制定本规则"⟩
theorem rule_c00bf9c04d49_1 (e : Evidence) :
    review check_c00bf9c04d49_1 e = .recorded ↔ e.scope check_c00bf9c04d49_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c00bf9c04d49_1 e = .yes ∧ e.record check_c00bf9c04d49_1.action = .yes ∧
      e.follows check_c00bf9c04d49_1.basis check_c00bf9c04d49_1.action = .yes :=
  recorded_iff check_c00bf9c04d49_1 e
example : tests check_c00bf9c04d49_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》(以下简称选举法)的规定，结合本省实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_a29e12877af3_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》(以下简称选举法)的规定，", .circumstance, "结合本省实际", "制定本实施细则"⟩
theorem rule_a29e12877af3_1 (e : Evidence) :
    review check_a29e12877af3_1 e = .recorded ↔ e.scope check_a29e12877af3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a29e12877af3_1 e = .yes ∧ e.record check_a29e12877af3_1.action = .yes ∧
      e.follows check_a29e12877af3_1.basis check_a29e12877af3_1.action = .yes :=
  recorded_iff check_a29e12877af3_1 e
example : tests check_a29e12877af3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第一条（节选）　根据《中华人民共和国农业技术推广法》（以下简称《农业技术推广法》）和国家有关规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_87477599c5d5_1 : Rule :=
  ⟨"根据《中华人民共和国农业技术推广法》（以下简称《农业技术推广法》）和国家有关规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_87477599c5d5_1 (e : Evidence) :
    review check_87477599c5d5_1 e = .recorded ↔ e.scope check_87477599c5d5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_87477599c5d5_1 e = .yes ∧ e.record check_87477599c5d5_1.action = .yes ∧
      e.follows check_87477599c5d5_1.basis check_87477599c5d5_1.action = .yes :=
  recorded_iff check_87477599c5d5_1 e
example : tests check_87477599c5d5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》（以下简称《土地承包法》）和其他有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e091b4510f99_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》（以下简称《土地承包法》）和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_e091b4510f99_1 (e : Evidence) :
    review check_e091b4510f99_1 e = .recorded ↔ e.scope check_e091b4510f99_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e091b4510f99_1 e = .yes ∧ e.record check_e091b4510f99_1.action = .yes ∧
      e.follows check_e091b4510f99_1.basis check_e091b4510f99_1.action = .yes :=
  recorded_iff check_e091b4510f99_1 e
example : tests check_e091b4510f99_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_cd1eb8dfc463_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_cd1eb8dfc463_1 (e : Evidence) :
    review check_cd1eb8dfc463_1 e = .recorded ↔ e.scope check_cd1eb8dfc463_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cd1eb8dfc463_1 e = .yes ∧ e.record check_cd1eb8dfc463_1.action = .yes ∧
      e.follows check_cd1eb8dfc463_1.basis check_cd1eb8dfc463_1.action = .yes :=
  recorded_iff check_cd1eb8dfc463_1 e
example : tests check_cd1eb8dfc463_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第一条（节选）　根据《中华人民共和国红十字会法》（以下简称《红十字会法》）和其他有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_161d08e058a3_1 : Rule :=
  ⟨"根据《中华人民共和国红十字会法》（以下简称《红十字会法》）和其他有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_161d08e058a3_1 (e : Evidence) :
    review check_161d08e058a3_1 e = .recorded ↔ e.scope check_161d08e058a3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_161d08e058a3_1 e = .yes ∧ e.record check_161d08e058a3_1.action = .yes ∧
      e.follows check_161d08e058a3_1.basis check_161d08e058a3_1.action = .yes :=
  recorded_iff check_161d08e058a3_1 e
example : tests check_161d08e058a3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第一条（节选）　根据《中华人民共和国野生动物保护法》和其他有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_ef334dbfde52_1 : Rule :=
  ⟨"根据《中华人民共和国野生动物保护法》和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_ef334dbfde52_1 (e : Evidence) :
    review check_ef334dbfde52_1 e = .recorded ↔ e.scope check_ef334dbfde52_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ef334dbfde52_1 e = .yes ∧ e.record check_ef334dbfde52_1.action = .yes ∧
      e.follows check_ef334dbfde52_1.basis check_ef334dbfde52_1.action = .yes :=
  recorded_iff check_ef334dbfde52_1 e
example : tests check_ef334dbfde52_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第一条（节选）　根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合我省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0244fceb1a24_1 : Rule :=
  ⟨"根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，", .circumstance, "结合我省实际", "制定本办法"⟩
theorem rule_0244fceb1a24_1 (e : Evidence) :
    review check_0244fceb1a24_1 e = .recorded ↔ e.scope check_0244fceb1a24_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0244fceb1a24_1 e = .yes ∧ e.record check_0244fceb1a24_1.action = .yes ∧
      e.follows check_0244fceb1a24_1.basis check_0244fceb1a24_1.action = .yes :=
  recorded_iff check_0244fceb1a24_1 e
example : tests check_0244fceb1a24_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第一条（节选）　为了防御与减轻地震灾害，保护人民生命和财产安全，保障经济建设和社会发展顺利进行，根据《中华人民共和国防震减灾法》等有关法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ee0c0e3e8790_1 : Rule :=
  ⟨"为了防御与减轻地震灾害，保护人民生命和财产安全，保障经济建设和社会发展顺利进行，根据《中华人民共和国防震减灾法》等有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_ee0c0e3e8790_1 (e : Evidence) :
    review check_ee0c0e3e8790_1 e = .recorded ↔ e.scope check_ee0c0e3e8790_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ee0c0e3e8790_1 e = .yes ∧ e.record check_ee0c0e3e8790_1.action = .yes ∧
      e.follows check_ee0c0e3e8790_1.basis check_ee0c0e3e8790_1.action = .yes :=
  recorded_iff check_ee0c0e3e8790_1 e
example : tests check_ee0c0e3e8790_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
