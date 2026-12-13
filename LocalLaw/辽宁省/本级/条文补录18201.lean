import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业传承创新发展，保护人民生命安全和身体健康，推进健康辽宁建设，根据《中华人民共和国中医药法》等法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_83c1cf6cfbdb_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业传承创新发展，保护人民生命安全和身体健康，推进健康辽宁建设，根据《中华人民共和国中医药法》等法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_83c1cf6cfbdb_1 (e : Evidence) :
    review check_83c1cf6cfbdb_1 e = .recorded ↔ e.scope check_83c1cf6cfbdb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_83c1cf6cfbdb_1 e = .yes ∧ e.record check_83c1cf6cfbdb_1.action = .yes ∧
      e.follows check_83c1cf6cfbdb_1.basis check_83c1cf6cfbdb_1.action = .yes :=
  recorded_iff check_83c1cf6cfbdb_1 e
example : tests check_83c1cf6cfbdb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第一条（节选）　为了加强公共安全技术防范，维护公共安全，保护公民、法人和其他组织的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e126017d3aba_1 : Rule :=
  ⟨"为了加强公共安全技术防范，维护公共安全，保护公民、法人和其他组织的合法权益，根据有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e126017d3aba_1 (e : Evidence) :
    review check_e126017d3aba_1 e = .recorded ↔ e.scope check_e126017d3aba_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e126017d3aba_1 e = .yes ∧ e.record check_e126017d3aba_1.action = .yes ∧
      e.follows check_e126017d3aba_1.basis check_e126017d3aba_1.action = .yes :=
  recorded_iff check_e126017d3aba_1 e
example : tests check_e126017d3aba_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）的规定，结合本省实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_d2e74a1f21c2_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）的规定，", .circumstance, "结合本省实际", "制定本实施细则"⟩
theorem rule_d2e74a1f21c2_1 (e : Evidence) :
    review check_d2e74a1f21c2_1 e = .recorded ↔ e.scope check_d2e74a1f21c2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d2e74a1f21c2_1 e = .yes ∧ e.record check_d2e74a1f21c2_1.action = .yes ∧
      e.follows check_d2e74a1f21c2_1.basis check_d2e74a1f21c2_1.action = .yes :=
  recorded_iff check_d2e74a1f21c2_1 e
example : tests check_d2e74a1f21c2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
原文节选
第一条（节选）　根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9c526e742e3f_1 : Rule :=
  ⟨"根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_9c526e742e3f_1 (e : Evidence) :
    review check_9c526e742e3f_1 e = .recorded ↔ e.scope check_9c526e742e3f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9c526e742e3f_1 e = .yes ∧ e.record check_9c526e742e3f_1.action = .yes ∧
      e.follows check_9c526e742e3f_1.basis check_9c526e742e3f_1.action = .yes :=
  recorded_iff check_9c526e742e3f_1 e
example : tests check_9c526e742e3f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第一条（节选）　根据《中华人民共和国土地管理法》和《中华人民共和国土地管理法实施条例》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_95eea9813571_1 : Rule :=
  ⟨"根据《中华人民共和国土地管理法》和《中华人民共和国土地管理法实施条例》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_95eea9813571_1 (e : Evidence) :
    review check_95eea9813571_1 e = .recorded ↔ e.scope check_95eea9813571_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_95eea9813571_1 e = .yes ∧ e.record check_95eea9813571_1.action = .yes ∧
      e.follows check_95eea9813571_1.basis check_95eea9813571_1.action = .yes :=
  recorded_iff check_95eea9813571_1 e
example : tests check_95eea9813571_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第一条（节选）　根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》），结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_13dc0411ae5a_1 : Rule :=
  ⟨"根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》），", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_13dc0411ae5a_1 (e : Evidence) :
    review check_13dc0411ae5a_1 e = .recorded ↔ e.scope check_13dc0411ae5a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_13dc0411ae5a_1 e = .yes ∧ e.record check_13dc0411ae5a_1.action = .yes ∧
      e.follows check_13dc0411ae5a_1.basis check_13dc0411ae5a_1.action = .yes :=
  recorded_iff check_13dc0411ae5a_1 e
example : tests check_13dc0411ae5a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》规定，结合我省的实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_db8fea1af39f_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》规定，", .circumstance, "结合我省的实际情况", "制定本办法"⟩
theorem rule_db8fea1af39f_1 (e : Evidence) :
    review check_db8fea1af39f_1 e = .recorded ↔ e.scope check_db8fea1af39f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db8fea1af39f_1 e = .yes ∧ e.record check_db8fea1af39f_1.action = .yes ∧
      e.follows check_db8fea1af39f_1.basis check_db8fea1af39f_1.action = .yes :=
  recorded_iff check_db8fea1af39f_1 e
example : tests check_db8fea1af39f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第一条（节选）　根据《中华人民共和国未成年人保护法》和其他有关法律、行政法规的规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_af323d6bc0c2_1 : Rule :=
  ⟨"根据《中华人民共和国未成年人保护法》和其他有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_af323d6bc0c2_1 (e : Evidence) :
    review check_af323d6bc0c2_1 e = .recorded ↔ e.scope check_af323d6bc0c2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af323d6bc0c2_1 e = .yes ∧ e.record check_af323d6bc0c2_1.action = .yes ∧
      e.follows check_af323d6bc0c2_1.basis check_af323d6bc0c2_1.action = .yes :=
  recorded_iff check_af323d6bc0c2_1 e
example : tests check_af323d6bc0c2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》，结合我省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c28e43681fd5_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》，", .circumstance, "结合我省实际", "制定本办法"⟩
theorem rule_c28e43681fd5_1 (e : Evidence) :
    review check_c28e43681fd5_1 e = .recorded ↔ e.scope check_c28e43681fd5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c28e43681fd5_1 e = .yes ∧ e.record check_c28e43681fd5_1.action = .yes ∧
      e.follows check_c28e43681fd5_1.basis check_c28e43681fd5_1.action = .yes :=
  recorded_iff check_c28e43681fd5_1 e
example : tests check_c28e43681fd5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第一条（节选）　根据《中华人民共和国残疾人保障法》和相关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2bc7a145b9b5_1 : Rule :=
  ⟨"根据《中华人民共和国残疾人保障法》和相关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_2bc7a145b9b5_1 (e : Evidence) :
    review check_2bc7a145b9b5_1 e = .recorded ↔ e.scope check_2bc7a145b9b5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2bc7a145b9b5_1 e = .yes ∧ e.record check_2bc7a145b9b5_1.action = .yes ∧
      e.follows check_2bc7a145b9b5_1.basis check_2bc7a145b9b5_1.action = .yes :=
  recorded_iff check_2bc7a145b9b5_1 e
example : tests check_2bc7a145b9b5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第一条（节选）　根据《中华人民共和国水法》（以下简称《水法》），结合我省实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_4f3523a4c652_1 : Rule :=
  ⟨"根据《中华人民共和国水法》（以下简称《水法》），", .circumstance, "结合我省实际情况", "制定本办法"⟩
theorem rule_4f3523a4c652_1 (e : Evidence) :
    review check_4f3523a4c652_1 e = .recorded ↔ e.scope check_4f3523a4c652_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4f3523a4c652_1 e = .yes ∧ e.record check_4f3523a4c652_1.action = .yes ∧
      e.follows check_4f3523a4c652_1.basis check_4f3523a4c652_1.action = .yes :=
  recorded_iff check_4f3523a4c652_1 e
example : tests check_4f3523a4c652_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第一条（节选）　根据《中华人民共和国科学技术进步法》和有关法律、法规，结合我省实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_6624395082bc_1 : Rule :=
  ⟨"根据《中华人民共和国科学技术进步法》和有关法律、法规，", .circumstance, "结合我省实际情况", "制定本办法"⟩
theorem rule_6624395082bc_1 (e : Evidence) :
    review check_6624395082bc_1 e = .recorded ↔ e.scope check_6624395082bc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6624395082bc_1 e = .yes ∧ e.record check_6624395082bc_1.action = .yes ∧
      e.follows check_6624395082bc_1.basis check_6624395082bc_1.action = .yes :=
  recorded_iff check_6624395082bc_1 e
example : tests check_6624395082bc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第一条（节选）　为保护、发展和合理利用野生动物资源，维护生态平衡，根据《中华人民共和国野生动物保护法》（简称《野生动物保护法》，下同），结合我省实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_031e4642103b_1 : Rule :=
  ⟨"为保护、发展和合理利用野生动物资源，维护生态平衡，根据《中华人民共和国野生动物保护法》（简称《野生动物保护法》，下同），", .circumstance, "结合我省实际情况", "制定本办法"⟩
theorem rule_031e4642103b_1 (e : Evidence) :
    review check_031e4642103b_1 e = .recorded ↔ e.scope check_031e4642103b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_031e4642103b_1 e = .yes ∧ e.record check_031e4642103b_1.action = .yes ∧
      e.follows check_031e4642103b_1.basis check_031e4642103b_1.action = .yes :=
  recorded_iff check_031e4642103b_1 e
example : tests check_031e4642103b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01888a3952864510
原文节选
第一条（节选）　根据《中华人民共和国行政处罚法》的有关规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_296f24263daf_1 : Rule :=
  ⟨"根据《中华人民共和国行政处罚法》的有关规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_296f24263daf_1 (e : Evidence) :
    review check_296f24263daf_1 e = .recorded ↔ e.scope check_296f24263daf_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_296f24263daf_1 e = .yes ∧ e.record check_296f24263daf_1.action = .yes ∧
      e.follows check_296f24263daf_1.basis check_296f24263daf_1.action = .yes :=
  recorded_iff check_296f24263daf_1 e
example : tests check_296f24263daf_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_9b485d3d8e26_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_9b485d3d8e26_1 (e : Evidence) :
    review check_9b485d3d8e26_1 e = .recorded ↔ e.scope check_9b485d3d8e26_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9b485d3d8e26_1 e = .yes ∧ e.record check_9b485d3d8e26_1.action = .yes ∧
      e.follows check_9b485d3d8e26_1.basis check_9b485d3d8e26_1.action = .yes :=
  recorded_iff check_9b485d3d8e26_1 e
example : tests check_9b485d3d8e26_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
