import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第一条（节选）　根据《中华人民共和国专利法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f5980266d9bc_1 : Rule :=
  ⟨"根据《中华人民共和国专利法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_f5980266d9bc_1 (e : Evidence) :
    review check_f5980266d9bc_1 e = .recorded ↔ e.scope check_f5980266d9bc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f5980266d9bc_1 e = .yes ∧ e.record check_f5980266d9bc_1.action = .yes ∧
      e.follows check_f5980266d9bc_1.basis check_f5980266d9bc_1.action = .yes :=
  recorded_iff check_f5980266d9bc_1 e
example : tests check_f5980266d9bc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_bf5cddcf6d71_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_bf5cddcf6d71_1 (e : Evidence) :
    review check_bf5cddcf6d71_1 e = .recorded ↔ e.scope check_bf5cddcf6d71_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bf5cddcf6d71_1 e = .yes ∧ e.record check_bf5cddcf6d71_1.action = .yes ∧
      e.follows check_bf5cddcf6d71_1.basis check_bf5cddcf6d71_1.action = .yes :=
  recorded_iff check_bf5cddcf6d71_1 e
example : tests check_bf5cddcf6d71_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第一条（节选）　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合我省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_c2c6ff74b783_1 : Rule :=
  ⟨"根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，", .circumstance, "结合我省实际", "制定本条例"⟩
theorem rule_c2c6ff74b783_1 (e : Evidence) :
    review check_c2c6ff74b783_1 e = .recorded ↔ e.scope check_c2c6ff74b783_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2c6ff74b783_1 e = .yes ∧ e.record check_c2c6ff74b783_1.action = .yes ∧
      e.follows check_c2c6ff74b783_1.basis check_c2c6ff74b783_1.action = .yes :=
  recorded_iff check_c2c6ff74b783_1 e
example : tests check_c2c6ff74b783_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法），结合我省的实际情况，制定本实施细则。
地方制定条款中的本地实际
-/
def check_8238333422ae_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法），", .circumstance, "结合我省的实际情况", "制定本实施细则"⟩
theorem rule_8238333422ae_1 (e : Evidence) :
    review check_8238333422ae_1 e = .recorded ↔ e.scope check_8238333422ae_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8238333422ae_1 e = .yes ∧ e.record check_8238333422ae_1.action = .yes ∧
      e.follows check_8238333422ae_1.basis check_8238333422ae_1.action = .yes :=
  recorded_iff check_8238333422ae_1 e
example : tests check_8238333422ae_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第一条（节选）　根据《中华人民共和国义务教育法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_32660792da83_1 : Rule :=
  ⟨"根据《中华人民共和国义务教育法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_32660792da83_1 (e : Evidence) :
    review check_32660792da83_1 e = .recorded ↔ e.scope check_32660792da83_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_32660792da83_1 e = .yes ∧ e.record check_32660792da83_1.action = .yes ∧
      e.follows check_32660792da83_1.basis check_32660792da83_1.action = .yes :=
  recorded_iff check_32660792da83_1 e
example : tests check_32660792da83_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第一条（节选）　根据《中华人民共和国乡村振兴促进法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2a24444358fe_1 : Rule :=
  ⟨"根据《中华人民共和国乡村振兴促进法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_2a24444358fe_1 (e : Evidence) :
    review check_2a24444358fe_1 e = .recorded ↔ e.scope check_2a24444358fe_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a24444358fe_1 e = .yes ∧ e.record check_2a24444358fe_1.action = .yes ∧
      e.follows check_2a24444358fe_1.basis check_2a24444358fe_1.action = .yes :=
  recorded_iff check_2a24444358fe_1 e
example : tests check_2a24444358fe_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第一条（节选）　根据《中华人民共和国体育法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e178674ad6ff_1 : Rule :=
  ⟨"根据《中华人民共和国体育法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_e178674ad6ff_1 (e : Evidence) :
    review check_e178674ad6ff_1 e = .recorded ↔ e.scope check_e178674ad6ff_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e178674ad6ff_1 e = .yes ∧ e.record check_e178674ad6ff_1.action = .yes ∧
      e.follows check_e178674ad6ff_1.basis check_e178674ad6ff_1.action = .yes :=
  recorded_iff check_e178674ad6ff_1 e
example : tests check_e178674ad6ff_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称《代表法》）的规定，结合本省实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_18ed021294cb_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称《代表法》）的规定，", .circumstance, "结合本省实际情况", "制定本办法"⟩
theorem rule_18ed021294cb_1 (e : Evidence) :
    review check_18ed021294cb_1 e = .recorded ↔ e.scope check_18ed021294cb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_18ed021294cb_1 e = .yes ∧ e.record check_18ed021294cb_1.action = .yes ∧
      e.follows check_18ed021294cb_1.basis check_18ed021294cb_1.action = .yes :=
  recorded_iff check_18ed021294cb_1 e
example : tests check_18ed021294cb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第一条（节选）　根据《中华人民共和国公共图书馆法》等法律，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_497408186716_1 : Rule :=
  ⟨"根据《中华人民共和国公共图书馆法》等法律，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_497408186716_1 (e : Evidence) :
    review check_497408186716_1 e = .recorded ↔ e.scope check_497408186716_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_497408186716_1 e = .yes ∧ e.record check_497408186716_1.action = .yes ∧
      e.follows check_497408186716_1.basis check_497408186716_1.action = .yes :=
  recorded_iff check_497408186716_1 e
example : tests check_497408186716_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f13257741bc5_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f13257741bc5_1 (e : Evidence) :
    review check_f13257741bc5_1 e = .recorded ↔ e.scope check_f13257741bc5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f13257741bc5_1 e = .yes ∧ e.record check_f13257741bc5_1.action = .yes ∧
      e.follows check_f13257741bc5_1.basis check_f13257741bc5_1.action = .yes :=
  recorded_iff check_f13257741bc5_1 e
example : tests check_f13257741bc5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第一条（节选）　根据《中华人民共和国农民专业合作社法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_df2309c455d7_1 : Rule :=
  ⟨"根据《中华人民共和国农民专业合作社法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_df2309c455d7_1 (e : Evidence) :
    review check_df2309c455d7_1 e = .recorded ↔ e.scope check_df2309c455d7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_df2309c455d7_1 e = .yes ∧ e.record check_df2309c455d7_1.action = .yes ∧
      e.follows check_df2309c455d7_1.basis check_df2309c455d7_1.action = .yes :=
  recorded_iff check_df2309c455d7_1 e
example : tests check_df2309c455d7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第一条（节选）　根据《中华人民共和国反家庭暴力法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_d3fa09ece13e_1 : Rule :=
  ⟨"根据《中华人民共和国反家庭暴力法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_d3fa09ece13e_1 (e : Evidence) :
    review check_d3fa09ece13e_1 e = .recorded ↔ e.scope check_d3fa09ece13e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d3fa09ece13e_1 e = .yes ∧ e.record check_d3fa09ece13e_1.action = .yes ∧
      e.follows check_d3fa09ece13e_1.basis check_d3fa09ece13e_1.action = .yes :=
  recorded_iff check_d3fa09ece13e_1 e
example : tests check_d3fa09ece13e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第一条（节选）　根据《中华人民共和国固体废物污染环境防治法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0f9032ecef29_1 : Rule :=
  ⟨"根据《中华人民共和国固体废物污染环境防治法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_0f9032ecef29_1 (e : Evidence) :
    review check_0f9032ecef29_1 e = .recorded ↔ e.scope check_0f9032ecef29_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0f9032ecef29_1 e = .yes ∧ e.record check_0f9032ecef29_1.action = .yes ∧
      e.follows check_0f9032ecef29_1.basis check_0f9032ecef29_1.action = .yes :=
  recorded_iff check_0f9032ecef29_1 e
example : tests check_0f9032ecef29_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第一条（节选）　根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9f8569187095_1 : Rule :=
  ⟨"根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_9f8569187095_1 (e : Evidence) :
    review check_9f8569187095_1 e = .recorded ↔ e.scope check_9f8569187095_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9f8569187095_1 e = .yes ∧ e.record check_9f8569187095_1.action = .yes ∧
      e.follows check_9f8569187095_1.basis check_9f8569187095_1.action = .yes :=
  recorded_iff check_9f8569187095_1 e
example : tests check_9f8569187095_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第一条（节选）　根据《中华人民共和国土壤污染防治法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f81f171ae96c_1 : Rule :=
  ⟨"根据《中华人民共和国土壤污染防治法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f81f171ae96c_1 (e : Evidence) :
    review check_f81f171ae96c_1 e = .recorded ↔ e.scope check_f81f171ae96c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f81f171ae96c_1 e = .yes ∧ e.record check_f81f171ae96c_1.action = .yes ∧
      e.follows check_f81f171ae96c_1.basis check_f81f171ae96c_1.action = .yes :=
  recorded_iff check_f81f171ae96c_1 e
example : tests check_f81f171ae96c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第一条（节选）　根据《中华人民共和国妇女权益保障法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_a8e4bc7c704c_1 : Rule :=
  ⟨"根据《中华人民共和国妇女权益保障法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_a8e4bc7c704c_1 (e : Evidence) :
    review check_a8e4bc7c704c_1 e = .recorded ↔ e.scope check_a8e4bc7c704c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a8e4bc7c704c_1 e = .yes ∧ e.record check_a8e4bc7c704c_1.action = .yes ∧
      e.follows check_a8e4bc7c704c_1.basis check_a8e4bc7c704c_1.action = .yes :=
  recorded_iff check_a8e4bc7c704c_1 e
example : tests check_a8e4bc7c704c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第一条（节选）　根据《中华人民共和国慈善法》和其他有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_60c3ae8f77e9_1 : Rule :=
  ⟨"根据《中华人民共和国慈善法》和其他有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_60c3ae8f77e9_1 (e : Evidence) :
    review check_60c3ae8f77e9_1 e = .recorded ↔ e.scope check_60c3ae8f77e9_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_60c3ae8f77e9_1 e = .yes ∧ e.record check_60c3ae8f77e9_1.action = .yes ∧
      e.follows check_60c3ae8f77e9_1.basis check_60c3ae8f77e9_1.action = .yes :=
  recorded_iff check_60c3ae8f77e9_1 e
example : tests check_60c3ae8f77e9_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第一条（节选）　根据《中华人民共和国招标投标法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_a387c888d0f2_1 : Rule :=
  ⟨"根据《中华人民共和国招标投标法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_a387c888d0f2_1 (e : Evidence) :
    review check_a387c888d0f2_1 e = .recorded ↔ e.scope check_a387c888d0f2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a387c888d0f2_1 e = .yes ∧ e.record check_a387c888d0f2_1.action = .yes ∧
      e.follows check_a387c888d0f2_1.basis check_a387c888d0f2_1.action = .yes :=
  recorded_iff check_a387c888d0f2_1 e
example : tests check_a387c888d0f2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第一条（节选）　根据《中华人民共和国文物保护法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_13b2d9a92c3e_1 : Rule :=
  ⟨"根据《中华人民共和国文物保护法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_13b2d9a92c3e_1 (e : Evidence) :
    review check_13b2d9a92c3e_1 e = .recorded ↔ e.scope check_13b2d9a92c3e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_13b2d9a92c3e_1 e = .yes ∧ e.record check_13b2d9a92c3e_1.action = .yes ∧
      e.follows check_13b2d9a92c3e_1.basis check_13b2d9a92c3e_1.action = .yes :=
  recorded_iff check_13b2d9a92c3e_1 e
example : tests check_13b2d9a92c3e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第一条（节选）　根据《中华人民共和国标准化法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_bf4738d333a2_1 : Rule :=
  ⟨"根据《中华人民共和国标准化法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_bf4738d333a2_1 (e : Evidence) :
    review check_bf4738d333a2_1 e = .recorded ↔ e.scope check_bf4738d333a2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bf4738d333a2_1 e = .yes ∧ e.record check_bf4738d333a2_1.action = .yes ∧
      e.follows check_bf4738d333a2_1.basis check_bf4738d333a2_1.action = .yes :=
  recorded_iff check_bf4738d333a2_1 e
example : tests check_bf4738d333a2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第一条（节选）　根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2e0a6486a30a_1 : Rule :=
  ⟨"根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_2e0a6486a30a_1 (e : Evidence) :
    review check_2e0a6486a30a_1 e = .recorded ↔ e.scope check_2e0a6486a30a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2e0a6486a30a_1 e = .yes ∧ e.record check_2e0a6486a30a_1.action = .yes ∧
      e.follows check_2e0a6486a30a_1.basis check_2e0a6486a30a_1.action = .yes :=
  recorded_iff check_2e0a6486a30a_1 e
example : tests check_2e0a6486a30a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第一条（节选）　根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_772ad1cc7705_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_772ad1cc7705_1 (e : Evidence) :
    review check_772ad1cc7705_1 e = .recorded ↔ e.scope check_772ad1cc7705_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_772ad1cc7705_1 e = .yes ∧ e.record check_772ad1cc7705_1.action = .yes ∧
      e.follows check_772ad1cc7705_1.basis check_772ad1cc7705_1.action = .yes :=
  recorded_iff check_772ad1cc7705_1 e
example : tests check_772ad1cc7705_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第一条（节选）　根据《中华人民共和国民营经济促进法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_3156a40e9e32_1 : Rule :=
  ⟨"根据《中华人民共和国民营经济促进法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_3156a40e9e32_1 (e : Evidence) :
    review check_3156a40e9e32_1 e = .recorded ↔ e.scope check_3156a40e9e32_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3156a40e9e32_1 e = .yes ∧ e.record check_3156a40e9e32_1.action = .yes ∧
      e.follows check_3156a40e9e32_1.basis check_3156a40e9e32_1.action = .yes :=
  recorded_iff check_3156a40e9e32_1 e
example : tests check_3156a40e9e32_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第一条（节选）　根据《中华人民共和国水土保持法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_7613982e552a_1 : Rule :=
  ⟨"根据《中华人民共和国水土保持法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_7613982e552a_1 (e : Evidence) :
    review check_7613982e552a_1 e = .recorded ↔ e.scope check_7613982e552a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7613982e552a_1 e = .yes ∧ e.record check_7613982e552a_1.action = .yes ∧
      e.follows check_7613982e552a_1.basis check_7613982e552a_1.action = .yes :=
  recorded_iff check_7613982e552a_1 e
example : tests check_7613982e552a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第一条（节选）　根据《中华人民共和国湿地保护法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_cfc8f1578083_1 : Rule :=
  ⟨"根据《中华人民共和国湿地保护法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_cfc8f1578083_1 (e : Evidence) :
    review check_cfc8f1578083_1 e = .recorded ↔ e.scope check_cfc8f1578083_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cfc8f1578083_1 e = .yes ∧ e.record check_cfc8f1578083_1.action = .yes ∧
      e.follows check_cfc8f1578083_1.basis check_cfc8f1578083_1.action = .yes :=
  recorded_iff check_cfc8f1578083_1 e
example : tests check_cfc8f1578083_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第一条（节选）　根据《中华人民共和国献血法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b50419df9aef_1 : Rule :=
  ⟨"根据《中华人民共和国献血法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_b50419df9aef_1 (e : Evidence) :
    review check_b50419df9aef_1 e = .recorded ↔ e.scope check_b50419df9aef_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b50419df9aef_1 e = .yes ∧ e.record check_b50419df9aef_1.action = .yes ∧
      e.follows check_b50419df9aef_1.basis check_b50419df9aef_1.action = .yes :=
  recorded_iff check_b50419df9aef_1 e
example : tests check_b50419df9aef_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第一条（节选）　根据《中华人民共和国环境影响评价法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_ae52862f7280_1 : Rule :=
  ⟨"根据《中华人民共和国环境影响评价法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_ae52862f7280_1 (e : Evidence) :
    review check_ae52862f7280_1 e = .recorded ↔ e.scope check_ae52862f7280_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ae52862f7280_1 e = .yes ∧ e.record check_ae52862f7280_1.action = .yes ∧
      e.follows check_ae52862f7280_1.basis check_ae52862f7280_1.action = .yes :=
  recorded_iff check_ae52862f7280_1 e
example : tests check_ae52862f7280_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第一条（节选）　根据《中华人民共和国电力法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b06286f3bb1d_1 : Rule :=
  ⟨"根据《中华人民共和国电力法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_b06286f3bb1d_1 (e : Evidence) :
    review check_b06286f3bb1d_1 e = .recorded ↔ e.scope check_b06286f3bb1d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b06286f3bb1d_1 e = .yes ∧ e.record check_b06286f3bb1d_1.action = .yes ∧
      e.follows check_b06286f3bb1d_1.basis check_b06286f3bb1d_1.action = .yes :=
  recorded_iff check_b06286f3bb1d_1 e
example : tests check_b06286f3bb1d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第一条（节选）　根据《中华人民共和国粮食安全保障法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_6af9ac4b316a_1 : Rule :=
  ⟨"根据《中华人民共和国粮食安全保障法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_6af9ac4b316a_1 (e : Evidence) :
    review check_6af9ac4b316a_1 e = .recorded ↔ e.scope check_6af9ac4b316a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6af9ac4b316a_1 e = .yes ∧ e.record check_6af9ac4b316a_1.action = .yes ∧
      e.follows check_6af9ac4b316a_1.basis check_6af9ac4b316a_1.action = .yes :=
  recorded_iff check_6af9ac4b316a_1 e
example : tests check_6af9ac4b316a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第一条（节选）　根据《中华人民共和国红十字会法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_91d7f8d04b25_1 : Rule :=
  ⟨"根据《中华人民共和国红十字会法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_91d7f8d04b25_1 (e : Evidence) :
    review check_91d7f8d04b25_1 e = .recorded ↔ e.scope check_91d7f8d04b25_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_91d7f8d04b25_1 e = .yes ∧ e.record check_91d7f8d04b25_1.action = .yes ∧
      e.follows check_91d7f8d04b25_1.basis check_91d7f8d04b25_1.action = .yes :=
  recorded_iff check_91d7f8d04b25_1 e
example : tests check_91d7f8d04b25_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第一条（节选）　根据《中华人民共和国统计法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_dcaaf31cb32e_1 : Rule :=
  ⟨"根据《中华人民共和国统计法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_dcaaf31cb32e_1 (e : Evidence) :
    review check_dcaaf31cb32e_1 e = .recorded ↔ e.scope check_dcaaf31cb32e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dcaaf31cb32e_1 e = .yes ∧ e.record check_dcaaf31cb32e_1.action = .yes ∧
      e.follows check_dcaaf31cb32e_1.basis check_dcaaf31cb32e_1.action = .yes :=
  recorded_iff check_dcaaf31cb32e_1 e
example : tests check_dcaaf31cb32e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第一条（节选）　根据《中华人民共和国老年人权益保障法》和有关法律、行政法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c7d8836680aa_1 : Rule :=
  ⟨"根据《中华人民共和国老年人权益保障法》和有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_c7d8836680aa_1 (e : Evidence) :
    review check_c7d8836680aa_1 e = .recorded ↔ e.scope check_c7d8836680aa_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c7d8836680aa_1 e = .yes ∧ e.record check_c7d8836680aa_1.action = .yes ∧
      e.follows check_c7d8836680aa_1.basis check_c7d8836680aa_1.action = .yes :=
  recorded_iff check_c7d8836680aa_1 e
example : tests check_c7d8836680aa_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第一条（节选）　根据《中华人民共和国职业教育法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_43547675e9f6_1 : Rule :=
  ⟨"根据《中华人民共和国职业教育法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_43547675e9f6_1 (e : Evidence) :
    review check_43547675e9f6_1 e = .recorded ↔ e.scope check_43547675e9f6_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_43547675e9f6_1 e = .yes ∧ e.record check_43547675e9f6_1.action = .yes ∧
      e.follows check_43547675e9f6_1.basis check_43547675e9f6_1.action = .yes :=
  recorded_iff check_43547675e9f6_1 e
example : tests check_43547675e9f6_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第一条（节选）　根据《中华人民共和国航道法》和有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b3248b2e4633_1 : Rule :=
  ⟨"根据《中华人民共和国航道法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_b3248b2e4633_1 (e : Evidence) :
    review check_b3248b2e4633_1 e = .recorded ↔ e.scope check_b3248b2e4633_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b3248b2e4633_1 e = .yes ∧ e.record check_b3248b2e4633_1.action = .yes ∧
      e.follows check_b3248b2e4633_1.basis check_b3248b2e4633_1.action = .yes :=
  recorded_iff check_b3248b2e4633_1 e
example : tests check_b3248b2e4633_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第一条（节选）　根据《中华人民共和国预防未成年人犯罪法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_fc1e13203ac4_1 : Rule :=
  ⟨"根据《中华人民共和国预防未成年人犯罪法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_fc1e13203ac4_1 (e : Evidence) :
    review check_fc1e13203ac4_1 e = .recorded ↔ e.scope check_fc1e13203ac4_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fc1e13203ac4_1 e = .yes ∧ e.record check_fc1e13203ac4_1.action = .yes ∧
      e.follows check_fc1e13203ac4_1.basis check_fc1e13203ac4_1.action = .yes :=
  recorded_iff check_fc1e13203ac4_1 e
example : tests check_fc1e13203ac4_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第一条（节选）　根据《中华人民共和国突发事件应对法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_afac3910cb48_1 : Rule :=
  ⟨"根据《中华人民共和国突发事件应对法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_afac3910cb48_1 (e : Evidence) :
    review check_afac3910cb48_1 e = .recorded ↔ e.scope check_afac3910cb48_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_afac3910cb48_1 e = .yes ∧ e.record check_afac3910cb48_1.action = .yes ∧
      e.follows check_afac3910cb48_1.basis check_afac3910cb48_1.action = .yes :=
  recorded_iff check_afac3910cb48_1 e
example : tests check_afac3910cb48_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074668dfa10d4
原文节选
第一条（节选）　根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，结合本省实际情况，制定本规定。
地方制定条款中的本地实际
-/
def check_ac66b35af08c_1 : Rule :=
  ⟨"根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，", .circumstance, "结合本省实际情况", "制定本规定"⟩
theorem rule_ac66b35af08c_1 (e : Evidence) :
    review check_ac66b35af08c_1 e = .recorded ↔ e.scope check_ac66b35af08c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ac66b35af08c_1 e = .yes ∧ e.record check_ac66b35af08c_1.action = .yes ∧
      e.follows check_ac66b35af08c_1.basis check_ac66b35af08c_1.action = .yes :=
  recorded_iff check_ac66b35af08c_1 e
example : tests check_ac66b35af08c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民群众生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ef08af2fbc0a_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民群众生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_ef08af2fbc0a_1 (e : Evidence) :
    review check_ef08af2fbc0a_1 e = .recorded ↔ e.scope check_ef08af2fbc0a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ef08af2fbc0a_1 e = .yes ∧ e.record check_ef08af2fbc0a_1.action = .yes ∧
      e.follows check_ef08af2fbc0a_1.basis check_ef08af2fbc0a_1.action = .yes :=
  recorded_iff check_ef08af2fbc0a_1 e
example : tests check_ef08af2fbc0a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
