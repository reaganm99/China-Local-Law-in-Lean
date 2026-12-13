import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第一条（节选）　为了推进和保障中国（重庆）自由贸易试验区建设，根据有关法律、行政法规和国务院《中国（重庆）自由贸易试验区总体方案》（以下简称总体方案），结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_13bb0ee18277_1 : Rule :=
  ⟨"为了推进和保障中国（重庆）自由贸易试验区建设，根据有关法律、行政法规和国务院《中国（重庆）自由贸易试验区总体方案》（以下简称总体方案），", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_13bb0ee18277_1 (e : Evidence) :
    review check_13bb0ee18277_1 e = .recorded ↔ e.scope check_13bb0ee18277_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_13bb0ee18277_1 e = .yes ∧ e.record check_13bb0ee18277_1.action = .yes ∧
      e.follows check_13bb0ee18277_1.basis check_13bb0ee18277_1.action = .yes :=
  recorded_iff check_13bb0ee18277_1 e
example : tests check_13bb0ee18277_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进本市中医药事业发展，提高公民健康水平，根据《中华人民共和国中医药法》、《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_d630eb2dfddc_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进本市中医药事业发展，提高公民健康水平，根据《中华人民共和国中医药法》、《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_d630eb2dfddc_1 (e : Evidence) :
    review check_d630eb2dfddc_1 e = .recorded ↔ e.scope check_d630eb2dfddc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d630eb2dfddc_1 e = .yes ∧ e.record check_d630eb2dfddc_1.action = .yes ∧
      e.follows check_d630eb2dfddc_1.basis check_d630eb2dfddc_1.action = .yes :=
  recorded_iff check_d630eb2dfddc_1 e
example : tests check_d630eb2dfddc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第一条（节选）　根据《中华人民共和国农业技术推广法》的规定，结合本市实际，制定本办法。
地方制定条款中的本地实际
-/
def check_103868b70616_1 : Rule :=
  ⟨"根据《中华人民共和国农业技术推广法》的规定，", .circumstance, "结合本市实际", "制定本办法"⟩
theorem rule_103868b70616_1 (e : Evidence) :
    review check_103868b70616_1 e = .recorded ↔ e.scope check_103868b70616_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_103868b70616_1 e = .yes ∧ e.record check_103868b70616_1.action = .yes ∧
      e.follows check_103868b70616_1.basis check_103868b70616_1.action = .yes :=
  recorded_iff check_103868b70616_1 e
example : tests check_103868b70616_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第一条（节选）　为了实施《中华人民共和国反家庭暴力法》，结合本市实际，制定本办法。
地方制定条款中的本地实际
-/
def check_dc0456dfb0b0_1 : Rule :=
  ⟨"为了实施《中华人民共和国反家庭暴力法》，", .circumstance, "结合本市实际", "制定本办法"⟩
theorem rule_dc0456dfb0b0_1 (e : Evidence) :
    review check_dc0456dfb0b0_1 e = .recorded ↔ e.scope check_dc0456dfb0b0_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dc0456dfb0b0_1 e = .yes ∧ e.record check_dc0456dfb0b0_1.action = .yes ∧
      e.follows check_dc0456dfb0b0_1.basis check_dc0456dfb0b0_1.action = .yes :=
  recorded_iff check_dc0456dfb0b0_1 e
example : tests check_dc0456dfb0b0_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第一条（节选）　根据《中华人民共和国教师法》（以下简称教师法）和有关法律、行政法规，结合本市实际，制定本办法。
地方制定条款中的本地实际
-/
def check_24fccb016346_1 : Rule :=
  ⟨"根据《中华人民共和国教师法》（以下简称教师法）和有关法律、行政法规，", .circumstance, "结合本市实际", "制定本办法"⟩
theorem rule_24fccb016346_1 (e : Evidence) :
    review check_24fccb016346_1 e = .recorded ↔ e.scope check_24fccb016346_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_24fccb016346_1 e = .yes ∧ e.record check_24fccb016346_1.action = .yes ∧
      e.follows check_24fccb016346_1.basis check_24fccb016346_1.action = .yes :=
  recorded_iff check_24fccb016346_1 e
example : tests check_24fccb016346_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》，结合本市实际，制定本办法。
地方制定条款中的本地实际
-/
def check_ec5f7c1f0bbc_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》，", .circumstance, "结合本市实际", "制定本办法"⟩
theorem rule_ec5f7c1f0bbc_1 (e : Evidence) :
    review check_ec5f7c1f0bbc_1 e = .recorded ↔ e.scope check_ec5f7c1f0bbc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ec5f7c1f0bbc_1 e = .yes ∧ e.record check_ec5f7c1f0bbc_1.action = .yes ∧
      e.follows check_ec5f7c1f0bbc_1.basis check_ec5f7c1f0bbc_1.action = .yes :=
  recorded_iff check_ec5f7c1f0bbc_1 e
example : tests check_ec5f7c1f0bbc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第一条（节选）　根据《中华人民共和国渔业法》和有关法律、行政法规，结合本市实际，制定本办法。
地方制定条款中的本地实际
-/
def check_d8770e9b5b00_1 : Rule :=
  ⟨"根据《中华人民共和国渔业法》和有关法律、行政法规，", .circumstance, "结合本市实际", "制定本办法"⟩
theorem rule_d8770e9b5b00_1 (e : Evidence) :
    review check_d8770e9b5b00_1 e = .recorded ↔ e.scope check_d8770e9b5b00_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d8770e9b5b00_1 e = .yes ∧ e.record check_d8770e9b5b00_1.action = .yes ∧
      e.follows check_d8770e9b5b00_1.basis check_d8770e9b5b00_1.action = .yes :=
  recorded_iff check_d8770e9b5b00_1 e
example : tests check_d8770e9b5b00_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第一条（节选）　根据《中华人民共和国未成年人保护法》和《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_3319b6f498f7_1 : Rule :=
  ⟨"根据《中华人民共和国未成年人保护法》和《中华人民共和国预防未成年人犯罪法》等法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_3319b6f498f7_1 (e : Evidence) :
    review check_3319b6f498f7_1 e = .recorded ↔ e.scope check_3319b6f498f7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3319b6f498f7_1 e = .yes ∧ e.record check_3319b6f498f7_1.action = .yes ∧
      e.follows check_3319b6f498f7_1.basis check_3319b6f498f7_1.action = .yes :=
  recorded_iff check_3319b6f498f7_1 e
example : tests check_3319b6f498f7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第一条（节选）　根据《中华人民共和国残疾人保障法》等有关法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f2bf49c1e2d0_1 : Rule :=
  ⟨"根据《中华人民共和国残疾人保障法》等有关法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_f2bf49c1e2d0_1 (e : Evidence) :
    review check_f2bf49c1e2d0_1 e = .recorded ↔ e.scope check_f2bf49c1e2d0_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f2bf49c1e2d0_1 e = .yes ∧ e.record check_f2bf49c1e2d0_1.action = .yes ∧
      e.follows check_f2bf49c1e2d0_1.basis check_f2bf49c1e2d0_1.action = .yes :=
  recorded_iff check_f2bf49c1e2d0_1 e
example : tests check_f2bf49c1e2d0_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命财产安全，促进我市经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_552d0ab6a9d8_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命财产安全，促进我市经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_552d0ab6a9d8_1 (e : Evidence) :
    review check_552d0ab6a9d8_1 e = .recorded ↔ e.scope check_552d0ab6a9d8_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_552d0ab6a9d8_1 e = .yes ∧ e.record check_552d0ab6a9d8_1.action = .yes ∧
      e.follows check_552d0ab6a9d8_1.basis check_552d0ab6a9d8_1.action = .yes :=
  recorded_iff check_552d0ab6a9d8_1 e
example : tests check_552d0ab6a9d8_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
