import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第一条（节选）　根据《中华人民共和国产品质量法》以及有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_cc2341f87d88_1 : Rule :=
  ⟨"根据《中华人民共和国产品质量法》以及有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_cc2341f87d88_1 (e : Evidence) :
    review check_cc2341f87d88_1 e = .recorded ↔ e.scope check_cc2341f87d88_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cc2341f87d88_1 e = .yes ∧ e.record check_cc2341f87d88_1.action = .yes ∧
      e.follows check_cc2341f87d88_1.basis check_cc2341f87d88_1.action = .yes :=
  recorded_iff check_cc2341f87d88_1 e
example : tests check_cc2341f87d88_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8d42223c7d3d_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_8d42223c7d3d_1 (e : Evidence) :
    review check_8d42223c7d3d_1 e = .recorded ↔ e.scope check_8d42223c7d3d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d42223c7d3d_1 e = .yes ∧ e.record check_8d42223c7d3d_1.action = .yes ∧
      e.follows check_8d42223c7d3d_1.basis check_8d42223c7d3d_1.action = .yes :=
  recorded_iff check_8d42223c7d3d_1 e
example : tests check_8d42223c7d3d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第一条（节选）　根据《中华人民共和国土地管理法》及其实施条例，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_feb9c044a4c4_1 : Rule :=
  ⟨"根据《中华人民共和国土地管理法》及其实施条例，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_feb9c044a4c4_1 (e : Evidence) :
    review check_feb9c044a4c4_1 e = .recorded ↔ e.scope check_feb9c044a4c4_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_feb9c044a4c4_1 e = .yes ∧ e.record check_feb9c044a4c4_1.action = .yes ∧
      e.follows check_feb9c044a4c4_1.basis check_feb9c044a4c4_1.action = .yes :=
  recorded_iff check_feb9c044a4c4_1 e
example : tests check_feb9c044a4c4_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_4af06e34dada_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_4af06e34dada_1 (e : Evidence) :
    review check_4af06e34dada_1 e = .recorded ↔ e.scope check_4af06e34dada_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4af06e34dada_1 e = .yes ∧ e.record check_4af06e34dada_1.action = .yes ∧
      e.follows check_4af06e34dada_1.basis check_4af06e34dada_1.action = .yes :=
  recorded_iff check_4af06e34dada_1 e
example : tests check_4af06e34dada_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第一条（节选）　根据《中华人民共和国招标投标法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_6abcebca8cd5_1 : Rule :=
  ⟨"根据《中华人民共和国招标投标法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_6abcebca8cd5_1 (e : Evidence) :
    review check_6abcebca8cd5_1 e = .recorded ↔ e.scope check_6abcebca8cd5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6abcebca8cd5_1 e = .yes ∧ e.record check_6abcebca8cd5_1.action = .yes ∧
      e.follows check_6abcebca8cd5_1.basis check_6abcebca8cd5_1.action = .yes :=
  recorded_iff check_6abcebca8cd5_1 e
example : tests check_6abcebca8cd5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_6b19ac689f38_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_6b19ac689f38_1 (e : Evidence) :
    review check_6b19ac689f38_1 e = .recorded ↔ e.scope check_6b19ac689f38_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6b19ac689f38_1 e = .yes ∧ e.record check_6b19ac689f38_1.action = .yes ∧
      e.follows check_6b19ac689f38_1.basis check_6b19ac689f38_1.action = .yes :=
  recorded_iff check_6b19ac689f38_1 e
example : tests check_6b19ac689f38_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第一条（节选）　根据《中华人民共和国渔业法》等法律法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_18009cbf8e22_1 : Rule :=
  ⟨"根据《中华人民共和国渔业法》等法律法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_18009cbf8e22_1 (e : Evidence) :
    review check_18009cbf8e22_1 e = .recorded ↔ e.scope check_18009cbf8e22_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_18009cbf8e22_1 e = .yes ∧ e.record check_18009cbf8e22_1.action = .yes ∧
      e.follows check_18009cbf8e22_1.basis check_18009cbf8e22_1.action = .yes :=
  recorded_iff check_18009cbf8e22_1 e
example : tests check_18009cbf8e22_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第一条（节选）　根据《中华人民共和国煤炭法》和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f44f060c38a5_1 : Rule :=
  ⟨"根据《中华人民共和国煤炭法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f44f060c38a5_1 (e : Evidence) :
    review check_f44f060c38a5_1 e = .recorded ↔ e.scope check_f44f060c38a5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f44f060c38a5_1 e = .yes ∧ e.record check_f44f060c38a5_1.action = .yes ∧
      e.follows check_f44f060c38a5_1.basis check_f44f060c38a5_1.action = .yes :=
  recorded_iff check_f44f060c38a5_1 e
example : tests check_f44f060c38a5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f8d99323e4e3_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f8d99323e4e3_1 (e : Evidence) :
    review check_f8d99323e4e3_1 e = .recorded ↔ e.scope check_f8d99323e4e3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f8d99323e4e3_1 e = .yes ∧ e.record check_f8d99323e4e3_1.action = .yes ∧
      e.follows check_f8d99323e4e3_1.basis check_f8d99323e4e3_1.action = .yes :=
  recorded_iff check_f8d99323e4e3_1 e
example : tests check_f8d99323e4e3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第一条（节选）　为做好征兵工作，确保兵员质量，根据《中华人民共和国兵役法》和《征兵工作条例》，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_75da99fbd1ba_1 : Rule :=
  ⟨"为做好征兵工作，确保兵员质量，根据《中华人民共和国兵役法》和《征兵工作条例》，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_75da99fbd1ba_1 (e : Evidence) :
    review check_75da99fbd1ba_1 e = .recorded ↔ e.scope check_75da99fbd1ba_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75da99fbd1ba_1 e = .yes ∧ e.record check_75da99fbd1ba_1.action = .yes ∧
      e.follows check_75da99fbd1ba_1.basis check_75da99fbd1ba_1.action = .yes :=
  recorded_iff check_75da99fbd1ba_1 e
example : tests check_75da99fbd1ba_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第一条（节选）　为保护通信自由和通信秘密，保障邮政通信安全畅通，维护国家利益和用户及经营者的合法权益，促进邮政事业健康发展，根据《中华人民共和国邮政法》等法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e6384622f691_1 : Rule :=
  ⟨"为保护通信自由和通信秘密，保障邮政通信安全畅通，维护国家利益和用户及经营者的合法权益，促进邮政事业健康发展，根据《中华人民共和国邮政法》等法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e6384622f691_1 (e : Evidence) :
    review check_e6384622f691_1 e = .recorded ↔ e.scope check_e6384622f691_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e6384622f691_1 e = .yes ∧ e.record check_e6384622f691_1.action = .yes ∧
      e.follows check_e6384622f691_1.basis check_e6384622f691_1.action = .yes :=
  recorded_iff check_e6384622f691_1 e
example : tests check_e6384622f691_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b9015641e74c_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_b9015641e74c_1 (e : Evidence) :
    review check_b9015641e74c_1 e = .recorded ↔ e.scope check_b9015641e74c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b9015641e74c_1 e = .yes ∧ e.record check_b9015641e74c_1.action = .yes ∧
      e.follows check_b9015641e74c_1.basis check_b9015641e74c_1.action = .yes :=
  recorded_iff check_b9015641e74c_1 e
example : tests check_b9015641e74c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
