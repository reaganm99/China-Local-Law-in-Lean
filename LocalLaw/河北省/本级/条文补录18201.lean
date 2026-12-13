import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第一条（节选）　为了加强检察公益诉讼工作，充分发挥检察机关法律监督职能，促进依法行政、严格执法，维护社会公平正义，维护国家和社会公共利益，保障公民权益，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》和有关法律，结合本省实际，制定本决定。
地方制定条款中的本地实际
-/
def check_8d9f8ee866f8_1 : Rule :=
  ⟨"为了加强检察公益诉讼工作，充分发挥检察机关法律监督职能，促进依法行政、严格执法，维护社会公平正义，维护国家和社会公共利益，保障公民权益，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》和有关法律，", .circumstance, "结合本省实际", "制定本决定"⟩
theorem rule_8d9f8ee866f8_1 (e : Evidence) :
    review check_8d9f8ee866f8_1 e = .recorded ↔ e.scope check_8d9f8ee866f8_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d9f8ee866f8_1 e = .yes ∧ e.record check_8d9f8ee866f8_1.action = .yes ∧
      e.follows check_8d9f8ee866f8_1.basis check_8d9f8ee866f8_1.action = .yes :=
  recorded_iff check_8d9f8ee866f8_1 e
example : tests check_8d9f8ee866f8_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本省实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_8cc259167bfe_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，", .circumstance, "结合本省实际", "制定本实施细则"⟩
theorem rule_8cc259167bfe_1 (e : Evidence) :
    review check_8cc259167bfe_1 e = .recorded ↔ e.scope check_8cc259167bfe_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8cc259167bfe_1 e = .yes ∧ e.record check_8cc259167bfe_1.action = .yes ∧
      e.follows check_8cc259167bfe_1.basis check_8cc259167bfe_1.action = .yes :=
  recorded_iff check_8cc259167bfe_1 e
example : tests check_8cc259167bfe_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第一条（节选）　根据《中华人民共和国农业技术推广法》和国家有关规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f2771b2e03d4_1 : Rule :=
  ⟨"根据《中华人民共和国农业技术推广法》和国家有关规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f2771b2e03d4_1 (e : Evidence) :
    review check_f2771b2e03d4_1 e = .recorded ↔ e.scope check_f2771b2e03d4_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f2771b2e03d4_1 e = .yes ∧ e.record check_f2771b2e03d4_1.action = .yes ∧
      e.follows check_f2771b2e03d4_1.basis check_f2771b2e03d4_1.action = .yes :=
  recorded_iff check_f2771b2e03d4_1 e
example : tests check_f2771b2e03d4_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和有关法律规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_5f2a07c0d2c5_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和有关法律规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_5f2a07c0d2c5_1 (e : Evidence) :
    review check_5f2a07c0d2c5_1 e = .recorded ↔ e.scope check_5f2a07c0d2c5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5f2a07c0d2c5_1 e = .yes ∧ e.record check_5f2a07c0d2c5_1.action = .yes ∧
      e.follows check_5f2a07c0d2c5_1.basis check_5f2a07c0d2c5_1.action = .yes :=
  recorded_iff check_5f2a07c0d2c5_1 e
example : tests check_5f2a07c0d2c5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第一条（节选）　根据《中华人民共和国招标投标法》和有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8362e02d1fea_1 : Rule :=
  ⟨"根据《中华人民共和国招标投标法》和有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_8362e02d1fea_1 (e : Evidence) :
    review check_8362e02d1fea_1 e = .recorded ↔ e.scope check_8362e02d1fea_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8362e02d1fea_1 e = .yes ∧ e.record check_8362e02d1fea_1.action = .yes ∧
      e.follows check_8362e02d1fea_1.basis check_8362e02d1fea_1.action = .yes :=
  recorded_iff check_8362e02d1fea_1 e
example : tests check_8362e02d1fea_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第一条（节选）　根据《中华人民共和国教师法》和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_63b1c111e238_1 : Rule :=
  ⟨"根据《中华人民共和国教师法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_63b1c111e238_1 (e : Evidence) :
    review check_63b1c111e238_1 e = .recorded ↔ e.scope check_63b1c111e238_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_63b1c111e238_1 e = .yes ∧ e.record check_63b1c111e238_1.action = .yes ∧
      e.follows check_63b1c111e238_1.basis check_63b1c111e238_1.action = .yes :=
  recorded_iff check_63b1c111e238_1 e
example : tests check_63b1c111e238_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第一条（节选）　根据《中华人民共和国未成年人保护法》第五十五条第二款的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_49adac10ca29_1 : Rule :=
  ⟨"根据《中华人民共和国未成年人保护法》第五十五条第二款的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_49adac10ca29_1 (e : Evidence) :
    review check_49adac10ca29_1 e = .recorded ↔ e.scope check_49adac10ca29_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_49adac10ca29_1 e = .yes ∧ e.record check_49adac10ca29_1.action = .yes ∧
      e.follows check_49adac10ca29_1.basis check_49adac10ca29_1.action = .yes :=
  recorded_iff check_49adac10ca29_1 e
example : tests check_49adac10ca29_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第一条（节选）　根据《中华人民共和国水法》等有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_68cbbe0d7045_1 : Rule :=
  ⟨"根据《中华人民共和国水法》等有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_68cbbe0d7045_1 (e : Evidence) :
    review check_68cbbe0d7045_1 e = .recorded ↔ e.scope check_68cbbe0d7045_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_68cbbe0d7045_1 e = .yes ∧ e.record check_68cbbe0d7045_1.action = .yes ∧
      e.follows check_68cbbe0d7045_1.basis check_68cbbe0d7045_1.action = .yes :=
  recorded_iff check_68cbbe0d7045_1 e
example : tests check_68cbbe0d7045_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第一条（节选）　根据《中华人民共和国矿山安全法》及有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c27ae4528192_1 : Rule :=
  ⟨"根据《中华人民共和国矿山安全法》及有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_c27ae4528192_1 (e : Evidence) :
    review check_c27ae4528192_1 e = .recorded ↔ e.scope check_c27ae4528192_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c27ae4528192_1 e = .yes ∧ e.record check_c27ae4528192_1.action = .yes ∧
      e.follows check_c27ae4528192_1.basis check_c27ae4528192_1.action = .yes :=
  recorded_iff check_c27ae4528192_1 e
example : tests check_c27ae4528192_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_50416c5d08e1_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_50416c5d08e1_1 (e : Evidence) :
    review check_50416c5d08e1_1 e = .recorded ↔ e.scope check_50416c5d08e1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_50416c5d08e1_1 e = .yes ∧ e.record check_50416c5d08e1_1.action = .yes ∧
      e.follows check_50416c5d08e1_1.basis check_50416c5d08e1_1.action = .yes :=
  recorded_iff check_50416c5d08e1_1 e
example : tests check_50416c5d08e1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第一条（节选）　为了禁止赌博，维护社会安定，促进社会主义物质文明和精神文明建设，根据《中华人民共和国刑法》、《中华人民共和国治安管理处罚法》等有关法律的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_993d59fb52a0_1 : Rule :=
  ⟨"为了禁止赌博，维护社会安定，促进社会主义物质文明和精神文明建设，根据《中华人民共和国刑法》、《中华人民共和国治安管理处罚法》等有关法律的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_993d59fb52a0_1 (e : Evidence) :
    review check_993d59fb52a0_1 e = .recorded ↔ e.scope check_993d59fb52a0_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_993d59fb52a0_1 e = .yes ∧ e.record check_993d59fb52a0_1.action = .yes ∧
      e.follows check_993d59fb52a0_1.basis check_993d59fb52a0_1.action = .yes :=
  recorded_iff check_993d59fb52a0_1 e
example : tests check_993d59fb52a0_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济建设和社会发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_61f683a2d737_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济建设和社会发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_61f683a2d737_1 (e : Evidence) :
    review check_61f683a2d737_1 e = .recorded ↔ e.scope check_61f683a2d737_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_61f683a2d737_1 e = .yes ∧ e.record check_61f683a2d737_1.action = .yes ∧
      e.follows check_61f683a2d737_1.basis check_61f683a2d737_1.action = .yes :=
  recorded_iff check_61f683a2d737_1 e
example : tests check_61f683a2d737_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第一条（节选）　为了修复好、保护好白洋淀，发挥白洋淀的生态功能、防洪功能，保障河北雄安新区防洪排涝和生态安全，促进河北雄安新区高标准、高质量建设与发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国防洪法》等法律、行政法规和河北雄安新区总体规划、白洋淀生态环境治理和保护规划等规划，制定本条例。
地方制定条款所引依据
-/
def check_907bf1a50a3d_1 : Rule :=
  ⟨"为了修复好、保护好白洋淀，发挥白洋淀的生态功能、防洪功能，保障河北雄安新区防洪排涝和生态安全，促进河北雄安新区高标准、高质量建设与发展，", .standard, "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国防洪法》等法律、行政法规和河北雄安新区总体规划、白洋淀生态环境治理和保护规划等规划", "制定本条例"⟩
theorem rule_907bf1a50a3d_1 (e : Evidence) :
    review check_907bf1a50a3d_1 e = .recorded ↔ e.scope check_907bf1a50a3d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_907bf1a50a3d_1 e = .yes ∧ e.record check_907bf1a50a3d_1.action = .yes ∧
      e.follows check_907bf1a50a3d_1.basis check_907bf1a50a3d_1.action = .yes :=
  recorded_iff check_907bf1a50a3d_1 e
example : tests check_907bf1a50a3d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
