import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）、《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》（以下简称《若干规定》）和有关法律的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e5d95655f0a8_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）、《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》（以下简称《若干规定》）和有关法律的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e5d95655f0a8_1 (e : Evidence) :
    review check_e5d95655f0a8_1 e = .recorded ↔ e.scope check_e5d95655f0a8_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e5d95655f0a8_1 e = .yes ∧ e.record check_e5d95655f0a8_1.action = .yes ∧
      e.follows check_e5d95655f0a8_1.basis check_e5d95655f0a8_1.action = .yes :=
  recorded_iff check_e5d95655f0a8_1 e
example : tests check_e5d95655f0a8_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第一条（节选）　为了加强安全技术防范管理工作，保障国家、集体财产和公民生命、财产安全及其他合法权益，维护公共安全和社会治安秩序稳定，根据有关法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_5f40d56fd4fe_1 : Rule :=
  ⟨"为了加强安全技术防范管理工作，保障国家、集体财产和公民生命、财产安全及其他合法权益，维护公共安全和社会治安秩序稳定，根据有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_5f40d56fd4fe_1 (e : Evidence) :
    review check_5f40d56fd4fe_1 e = .recorded ↔ e.scope check_5f40d56fd4fe_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5f40d56fd4fe_1 e = .yes ∧ e.record check_5f40d56fd4fe_1.action = .yes ∧
      e.follows check_5f40d56fd4fe_1.basis check_5f40d56fd4fe_1.action = .yes :=
  recorded_iff check_5f40d56fd4fe_1 e
example : tests check_5f40d56fd4fe_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》和有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_39e9a4982da2_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》和有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_39e9a4982da2_1 (e : Evidence) :
    review check_39e9a4982da2_1 e = .recorded ↔ e.scope check_39e9a4982da2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_39e9a4982da2_1 e = .yes ∧ e.record check_39e9a4982da2_1.action = .yes ∧
      e.follows check_39e9a4982da2_1.basis check_39e9a4982da2_1.action = .yes :=
  recorded_iff check_39e9a4982da2_1 e
example : tests check_39e9a4982da2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》和有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9c33de8baf07_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》和有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_9c33de8baf07_1 (e : Evidence) :
    review check_9c33de8baf07_1 e = .recorded ↔ e.scope check_9c33de8baf07_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9c33de8baf07_1 e = .yes ∧ e.record check_9c33de8baf07_1.action = .yes ∧
      e.follows check_9c33de8baf07_1.basis check_9c33de8baf07_1.action = .yes :=
  recorded_iff check_9c33de8baf07_1 e
example : tests check_9c33de8baf07_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
原文节选
第一条（节选）　根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_35c3f41f8056_1 : Rule :=
  ⟨"根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_35c3f41f8056_1 (e : Evidence) :
    review check_35c3f41f8056_1 e = .recorded ↔ e.scope check_35c3f41f8056_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_35c3f41f8056_1 e = .yes ∧ e.record check_35c3f41f8056_1.action = .yes ∧
      e.follows check_35c3f41f8056_1.basis check_35c3f41f8056_1.action = .yes :=
  recorded_iff check_35c3f41f8056_1 e
example : tests check_35c3f41f8056_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_38af5d638033_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_38af5d638033_1 (e : Evidence) :
    review check_38af5d638033_1 e = .recorded ↔ e.scope check_38af5d638033_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_38af5d638033_1 e = .yes ∧ e.record check_38af5d638033_1.action = .yes ∧
      e.follows check_38af5d638033_1.basis check_38af5d638033_1.action = .yes :=
  recorded_iff check_38af5d638033_1 e
example : tests check_38af5d638033_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第一条（节选）　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，保障和促进经济、社会的可持续发展，根据《中华人民共和国防洪法》和有关法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_a817a50ad380_1 : Rule :=
  ⟨"为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，保障和促进经济、社会的可持续发展，根据《中华人民共和国防洪法》和有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_a817a50ad380_1 (e : Evidence) :
    review check_a817a50ad380_1 e = .recorded ↔ e.scope check_a817a50ad380_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a817a50ad380_1 e = .yes ∧ e.record check_a817a50ad380_1.action = .yes ∧
      e.follows check_a817a50ad380_1.basis check_a817a50ad380_1.action = .yes :=
  recorded_iff check_a817a50ad380_1 e
example : tests check_a817a50ad380_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第一条（节选）　为了防御与减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b1002372d816_1 : Rule :=
  ⟨"为了防御与减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_b1002372d816_1 (e : Evidence) :
    review check_b1002372d816_1 e = .recorded ↔ e.scope check_b1002372d816_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b1002372d816_1 e = .yes ∧ e.record check_b1002372d816_1.action = .yes ∧
      e.follows check_b1002372d816_1.basis check_b1002372d816_1.action = .yes :=
  recorded_iff check_b1002372d816_1 e
example : tests check_b1002372d816_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
