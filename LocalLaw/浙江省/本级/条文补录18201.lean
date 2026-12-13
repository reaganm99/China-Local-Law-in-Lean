import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第一条（节选）　根据《中华人民共和国人口与计划生育法》和其他有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_d62b7261030a_1 : Rule :=
  ⟨"根据《中华人民共和国人口与计划生育法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_d62b7261030a_1 (e : Evidence) :
    review check_d62b7261030a_1 e = .recorded ↔ e.scope check_d62b7261030a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d62b7261030a_1 e = .yes ∧ e.record check_d62b7261030a_1.action = .yes ∧
      e.follows check_d62b7261030a_1.basis check_d62b7261030a_1.action = .yes :=
  recorded_iff check_d62b7261030a_1 e
example : tests check_d62b7261030a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a
原文节选
第一条（节选）　根据《中华人民共和国行政处罚法》第十四条第二款的规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_b8df2c8b4fc3_1 : Rule :=
  ⟨"根据《中华人民共和国行政处罚法》第十四条第二款的规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_b8df2c8b4fc3_1 (e : Evidence) :
    review check_b8df2c8b4fc3_1 e = .recorded ↔ e.scope check_b8df2c8b4fc3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b8df2c8b4fc3_1 e = .yes ∧ e.record check_b8df2c8b4fc3_1.action = .yes ∧
      e.follows check_b8df2c8b4fc3_1.basis check_b8df2c8b4fc3_1.action = .yes :=
  recorded_iff check_b8df2c8b4fc3_1 e
example : tests check_b8df2c8b4fc3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第一条（节选）　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定，结合本省实际，制定本规则。
地方制定条款中的本地实际
-/
def check_47248d851c8c_1 : Rule :=
  ⟨"根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定，", .circumstance, "结合本省实际", "制定本规则"⟩
theorem rule_47248d851c8c_1 (e : Evidence) :
    review check_47248d851c8c_1 e = .recorded ↔ e.scope check_47248d851c8c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47248d851c8c_1 e = .yes ∧ e.record check_47248d851c8c_1.action = .yes ∧
      e.follows check_47248d851c8c_1.basis check_47248d851c8c_1.action = .yes :=
  recorded_iff check_47248d851c8c_1 e
example : tests check_47248d851c8c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第一条（节选）　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本省实际，制定本规则。
地方制定条款中的本地实际
-/
def check_c378060d1ceb_1 : Rule :=
  ⟨"根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，", .circumstance, "结合本省实际", "制定本规则"⟩
theorem rule_c378060d1ceb_1 (e : Evidence) :
    review check_c378060d1ceb_1 e = .recorded ↔ e.scope check_c378060d1ceb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c378060d1ceb_1 e = .yes ∧ e.record check_c378060d1ceb_1.action = .yes ∧
      e.follows check_c378060d1ceb_1.basis check_c378060d1ceb_1.action = .yes :=
  recorded_iff check_c378060d1ceb_1 e
example : tests check_c378060d1ceb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）和其他有关法律的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_476f77a6b93b_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）和其他有关法律的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_476f77a6b93b_1 (e : Evidence) :
    review check_476f77a6b93b_1 e = .recorded ↔ e.scope check_476f77a6b93b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_476f77a6b93b_1 e = .yes ∧ e.record check_476f77a6b93b_1.action = .yes ∧
      e.follows check_476f77a6b93b_1.basis check_476f77a6b93b_1.action = .yes :=
  recorded_iff check_476f77a6b93b_1 e
example : tests check_476f77a6b93b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》等法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_368ae3638870_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》等法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_368ae3638870_1 (e : Evidence) :
    review check_368ae3638870_1 e = .recorded ↔ e.scope check_368ae3638870_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_368ae3638870_1 e = .yes ∧ e.record check_368ae3638870_1.action = .yes ∧
      e.follows check_368ae3638870_1.basis check_368ae3638870_1.action = .yes :=
  recorded_iff check_368ae3638870_1 e
example : tests check_368ae3638870_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》《中华人民共和国归侨侨眷权益保护法实施办法》规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_964c4b0f9b44_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》《中华人民共和国归侨侨眷权益保护法实施办法》规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_964c4b0f9b44_1 (e : Evidence) :
    review check_964c4b0f9b44_1 e = .recorded ↔ e.scope check_964c4b0f9b44_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_964c4b0f9b44_1 e = .yes ∧ e.record check_964c4b0f9b44_1.action = .yes ∧
      e.follows check_964c4b0f9b44_1.basis check_964c4b0f9b44_1.action = .yes :=
  recorded_iff check_964c4b0f9b44_1 e
example : tests check_964c4b0f9b44_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第一条（节选）　根据《中华人民共和国慈善法》（以下简称慈善法）和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_1d33ab4920b9_1 : Rule :=
  ⟨"根据《中华人民共和国慈善法》（以下简称慈善法）和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_1d33ab4920b9_1 (e : Evidence) :
    review check_1d33ab4920b9_1 e = .recorded ↔ e.scope check_1d33ab4920b9_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1d33ab4920b9_1 e = .yes ∧ e.record check_1d33ab4920b9_1.action = .yes ∧
      e.follows check_1d33ab4920b9_1.basis check_1d33ab4920b9_1.action = .yes :=
  recorded_iff check_1d33ab4920b9_1 e
example : tests check_1d33ab4920b9_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第一条（节选）　根据《中华人民共和国消费者权益保护法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_6e24f15f4f76_1 : Rule :=
  ⟨"根据《中华人民共和国消费者权益保护法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_6e24f15f4f76_1 (e : Evidence) :
    review check_6e24f15f4f76_1 e = .recorded ↔ e.scope check_6e24f15f4f76_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e24f15f4f76_1 e = .yes ∧ e.record check_6e24f15f4f76_1.action = .yes ∧
      e.follows check_6e24f15f4f76_1.basis check_6e24f15f4f76_1.action = .yes :=
  recorded_iff check_6e24f15f4f76_1 e
example : tests check_6e24f15f4f76_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第一条（节选）　根据《中华人民共和国献血法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_652dc64df345_1 : Rule :=
  ⟨"根据《中华人民共和国献血法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_652dc64df345_1 (e : Evidence) :
    review check_652dc64df345_1 e = .recorded ↔ e.scope check_652dc64df345_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_652dc64df345_1 e = .yes ∧ e.record check_652dc64df345_1.action = .yes ∧
      e.follows check_652dc64df345_1.basis check_652dc64df345_1.action = .yes :=
  recorded_iff check_652dc64df345_1 e
example : tests check_652dc64df345_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第一条（节选）　根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和其他有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_faaa796157c7_1 : Rule :=
  ⟨"根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和其他有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_faaa796157c7_1 (e : Evidence) :
    review check_faaa796157c7_1 e = .recorded ↔ e.scope check_faaa796157c7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_faaa796157c7_1 e = .yes ∧ e.record check_faaa796157c7_1.action = .yes ∧
      e.follows check_faaa796157c7_1.basis check_faaa796157c7_1.action = .yes :=
  recorded_iff check_faaa796157c7_1 e
example : tests check_faaa796157c7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第一条（节选）　根据《中华人民共和国老年人权益保障法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_a606f180ae58_1 : Rule :=
  ⟨"根据《中华人民共和国老年人权益保障法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_a606f180ae58_1 (e : Evidence) :
    review check_a606f180ae58_1 e = .recorded ↔ e.scope check_a606f180ae58_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a606f180ae58_1 e = .yes ∧ e.record check_a606f180ae58_1.action = .yes ∧
      e.follows check_a606f180ae58_1.basis check_a606f180ae58_1.action = .yes :=
  recorded_iff check_a606f180ae58_1 e
example : tests check_a606f180ae58_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》（以下简称道路交通安全法）、《中华人民共和国道路交通安全法实施条例》（以下简称道路交通安全法实施条例），结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8466f6c8c5a3_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》（以下简称道路交通安全法）、《中华人民共和国道路交通安全法实施条例》（以下简称道路交通安全法实施条例），", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_8466f6c8c5a3_1 (e : Evidence) :
    review check_8466f6c8c5a3_1 e = .recorded ↔ e.scope check_8466f6c8c5a3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8466f6c8c5a3_1 e = .yes ∧ e.record check_8466f6c8c5a3_1.action = .yes ∧
      e.follows check_8466f6c8c5a3_1.basis check_8466f6c8c5a3_1.action = .yes :=
  recorded_iff check_8466f6c8c5a3_1 e
example : tests check_8466f6c8c5a3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第一条（节选）　根据《中华人民共和国文物保护法》（以下简称文物保护法）、《中华人民共和国文物保护法实施条例》（以下简称文物保护法实施条例）及其他有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_50e39c7537f2_1 : Rule :=
  ⟨"根据《中华人民共和国文物保护法》（以下简称文物保护法）、《中华人民共和国文物保护法实施条例》（以下简称文物保护法实施条例）及其他有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_50e39c7537f2_1 (e : Evidence) :
    review check_50e39c7537f2_1 e = .recorded ↔ e.scope check_50e39c7537f2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_50e39c7537f2_1 e = .yes ∧ e.record check_50e39c7537f2_1.action = .yes ∧
      e.follows check_50e39c7537f2_1.basis check_50e39c7537f2_1.action = .yes :=
  recorded_iff check_50e39c7537f2_1 e
example : tests check_50e39c7537f2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第一条（节选）　根据《中华人民共和国水土保持法》，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_db26658be02c_1 : Rule :=
  ⟨"根据《中华人民共和国水土保持法》，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_db26658be02c_1 (e : Evidence) :
    review check_db26658be02c_1 e = .recorded ↔ e.scope check_db26658be02c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db26658be02c_1 e = .yes ∧ e.record check_db26658be02c_1.action = .yes ∧
      e.follows check_db26658be02c_1.basis check_db26658be02c_1.action = .yes :=
  recorded_iff check_db26658be02c_1 e
example : tests check_db26658be02c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第一条（节选）　为了提升海塘抵御风暴潮等灾害能力，提高海塘岸线生态功能，促进海塘融合建设，加强海塘综合保护，保障人民生命财产安全，根据《中华人民共和国水法》《中华人民共和国防洪法》《建设工程质量管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_6ee22d207577_1 : Rule :=
  ⟨"为了提升海塘抵御风暴潮等灾害能力，提高海塘岸线生态功能，促进海塘融合建设，加强海塘综合保护，保障人民生命财产安全，根据《中华人民共和国水法》《中华人民共和国防洪法》《建设工程质量管理条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_6ee22d207577_1 (e : Evidence) :
    review check_6ee22d207577_1 e = .recorded ↔ e.scope check_6ee22d207577_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6ee22d207577_1 e = .yes ∧ e.record check_6ee22d207577_1.action = .yes ∧
      e.follows check_6ee22d207577_1.basis check_6ee22d207577_1.action = .yes :=
  recorded_iff check_6ee22d207577_1 e
example : tests check_6ee22d207577_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第一条（节选）　为了加强红色资源保护传承，发扬红色传统，传承红色基因，培育和践行社会主义核心价值观，彰显浙江“红色根脉”的历史地位，汇聚奋力打造中国特色社会主义共同富裕先行和省域现代化先行的强大精神力量，根据有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_a0a93f3d2fce_1 : Rule :=
  ⟨"为了加强红色资源保护传承，发扬红色传统，传承红色基因，培育和践行社会主义核心价值观，彰显浙江“红色根脉”的历史地位，汇聚奋力打造中国特色社会主义共同富裕先行和省域现代化先行的强大精神力量，根据有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_a0a93f3d2fce_1 (e : Evidence) :
    review check_a0a93f3d2fce_1 e = .recorded ↔ e.scope check_a0a93f3d2fce_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a0a93f3d2fce_1 e = .yes ∧ e.record check_a0a93f3d2fce_1.action = .yes ∧
      e.follows check_a0a93f3d2fce_1.basis check_a0a93f3d2fce_1.action = .yes :=
  recorded_iff check_a0a93f3d2fce_1 e
example : tests check_a0a93f3d2fce_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第一条（节选）　为了防御和减轻洪涝、台风、干旱等自然灾害，保障人民生命财产安全，根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》《中华人民共和国防汛条例》《中华人民共和国抗旱条例》《自然灾害救助条例》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_95084866da84_1 : Rule :=
  ⟨"为了防御和减轻洪涝、台风、干旱等自然灾害，保障人民生命财产安全，根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》《中华人民共和国防汛条例》《中华人民共和国抗旱条例》《自然灾害救助条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_95084866da84_1 (e : Evidence) :
    review check_95084866da84_1 e = .recorded ↔ e.scope check_95084866da84_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_95084866da84_1 e = .yes ∧ e.record check_95084866da84_1.action = .yes ∧
      e.follows check_95084866da84_1.basis check_95084866da84_1.action = .yes :=
  recorded_iff check_95084866da84_1 e
example : tests check_95084866da84_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_3c5f1e60fb23_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_3c5f1e60fb23_1 (e : Evidence) :
    review check_3c5f1e60fb23_1 e = .recorded ↔ e.scope check_3c5f1e60fb23_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3c5f1e60fb23_1 e = .yes ∧ e.record check_3c5f1e60fb23_1.action = .yes ∧
      e.follows check_3c5f1e60fb23_1.basis check_3c5f1e60fb23_1.action = .yes :=
  recorded_iff check_3c5f1e60fb23_1 e
example : tests check_3c5f1e60fb23_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
