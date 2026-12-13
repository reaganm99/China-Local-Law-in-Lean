import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第一条（节选）　为了继承、创新和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_bcead7c4429f_1 : Rule :=
  ⟨"为了继承、创新和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_bcead7c4429f_1 (e : Evidence) :
    review check_bcead7c4429f_1 e = .recorded ↔ e.scope check_bcead7c4429f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bcead7c4429f_1 e = .yes ∧ e.record check_bcead7c4429f_1.action = .yes ∧
      e.follows check_bcead7c4429f_1.basis check_bcead7c4429f_1.action = .yes :=
  recorded_iff check_bcead7c4429f_1 e
example : tests check_bcead7c4429f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第一条（节选）　根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8e9e37f1adf5_1 : Rule :=
  ⟨"根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_8e9e37f1adf5_1 (e : Evidence) :
    review check_8e9e37f1adf5_1 e = .recorded ↔ e.scope check_8e9e37f1adf5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8e9e37f1adf5_1 e = .yes ∧ e.record check_8e9e37f1adf5_1.action = .yes ∧
      e.follows check_8e9e37f1adf5_1.basis check_8e9e37f1adf5_1.action = .yes :=
  recorded_iff check_8e9e37f1adf5_1 e
example : tests check_8e9e37f1adf5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第一条（节选）　根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ea300d78147b_1 : Rule :=
  ⟨"根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_ea300d78147b_1 (e : Evidence) :
    review check_ea300d78147b_1 e = .recorded ↔ e.scope check_ea300d78147b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ea300d78147b_1 e = .yes ∧ e.record check_ea300d78147b_1.action = .yes ∧
      e.follows check_ea300d78147b_1.basis check_ea300d78147b_1.action = .yes :=
  recorded_iff check_ea300d78147b_1 e
example : tests check_ea300d78147b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法），结合本省实际情况，制定本细则。
地方制定条款中的本地实际
-/
def check_4d4f4eb0ccae_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法），", .circumstance, "结合本省实际情况", "制定本细则"⟩
theorem rule_4d4f4eb0ccae_1 (e : Evidence) :
    review check_4d4f4eb0ccae_1 e = .recorded ↔ e.scope check_4d4f4eb0ccae_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4d4f4eb0ccae_1 e = .yes ∧ e.record check_4d4f4eb0ccae_1.action = .yes ∧
      e.follows check_4d4f4eb0ccae_1.basis check_4d4f4eb0ccae_1.action = .yes :=
  recorded_iff check_4d4f4eb0ccae_1 e
example : tests check_4d4f4eb0ccae_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第一条（节选）　根据《中华人民共和国突发事件应对法》、《地质灾害防治条例》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_97375abc40cf_1 : Rule :=
  ⟨"根据《中华人民共和国突发事件应对法》、《地质灾害防治条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_97375abc40cf_1 (e : Evidence) :
    review check_97375abc40cf_1 e = .recorded ↔ e.scope check_97375abc40cf_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_97375abc40cf_1 e = .yes ∧ e.record check_97375abc40cf_1.action = .yes ∧
      e.follows check_97375abc40cf_1.basis check_97375abc40cf_1.action = .yes :=
  recorded_iff check_97375abc40cf_1 e
example : tests check_97375abc40cf_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》等有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_75338733373c_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_75338733373c_1 (e : Evidence) :
    review check_75338733373c_1 e = .recorded ↔ e.scope check_75338733373c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75338733373c_1 e = .yes ∧ e.record check_75338733373c_1.action = .yes ∧
      e.follows check_75338733373c_1.basis check_75338733373c_1.action = .yes :=
  recorded_iff check_75338733373c_1 e
example : tests check_75338733373c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_17149e0ce26b_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_17149e0ce26b_1 (e : Evidence) :
    review check_17149e0ce26b_1 e = .recorded ↔ e.scope check_17149e0ce26b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_17149e0ce26b_1 e = .yes ∧ e.record check_17149e0ce26b_1.action = .yes ∧
      e.follows check_17149e0ce26b_1.basis check_17149e0ce26b_1.action = .yes :=
  recorded_iff check_17149e0ce26b_1 e
example : tests check_17149e0ce26b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第一条（节选）　根据民办教育促进法及其实施条例，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_047247a013ef_1 : Rule :=
  ⟨"根据民办教育促进法及其实施条例，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_047247a013ef_1 (e : Evidence) :
    review check_047247a013ef_1 e = .recorded ↔ e.scope check_047247a013ef_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_047247a013ef_1 e = .yes ∧ e.record check_047247a013ef_1.action = .yes ∧
      e.follows check_047247a013ef_1.basis check_047247a013ef_1.action = .yes :=
  recorded_iff check_047247a013ef_1 e
example : tests check_047247a013ef_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_4729a5747ba5_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_4729a5747ba5_1 (e : Evidence) :
    review check_4729a5747ba5_1 e = .recorded ↔ e.scope check_4729a5747ba5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4729a5747ba5_1 e = .yes ∧ e.record check_4729a5747ba5_1.action = .yes ∧
      e.follows check_4729a5747ba5_1.basis check_4729a5747ba5_1.action = .yes :=
  recorded_iff check_4729a5747ba5_1 e
example : tests check_4729a5747ba5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第一条（节选）　根据《中华人民共和国野生动物保护法》（以下简称《野生动物保护法》）和《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》（以下简称《决定》），以及《中华人民共和国陆生野生动物保护实施条例》（以下简称《实施条例》）等法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_d9f667b498b0_1 : Rule :=
  ⟨"根据《中华人民共和国野生动物保护法》（以下简称《野生动物保护法》）和《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》（以下简称《决定》），以及《中华人民共和国陆生野生动物保护实施条例》（以下简称《实施条例》）等法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_d9f667b498b0_1 (e : Evidence) :
    review check_d9f667b498b0_1 e = .recorded ↔ e.scope check_d9f667b498b0_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d9f667b498b0_1 e = .yes ∧ e.record check_d9f667b498b0_1.action = .yes ∧
      e.follows check_d9f667b498b0_1.basis check_d9f667b498b0_1.action = .yes :=
  recorded_iff check_d9f667b498b0_1 e
example : tests check_d9f667b498b0_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第一条（节选）　根据《中华人民共和国水法》和《中华人民共和国抗旱条例》等法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_8f1c61244536_1 : Rule :=
  ⟨"根据《中华人民共和国水法》和《中华人民共和国抗旱条例》等法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_8f1c61244536_1 (e : Evidence) :
    review check_8f1c61244536_1 e = .recorded ↔ e.scope check_8f1c61244536_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f1c61244536_1 e = .yes ∧ e.record check_8f1c61244536_1.action = .yes ∧
      e.follows check_8f1c61244536_1.basis check_8f1c61244536_1.action = .yes :=
  recorded_iff check_8f1c61244536_1 e
example : tests check_8f1c61244536_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第一条（节选）　根据《中华人民共和国突发事件应对法》等有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_3b529a425401_1 : Rule :=
  ⟨"根据《中华人民共和国突发事件应对法》等有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_3b529a425401_1 (e : Evidence) :
    review check_3b529a425401_1 e = .recorded ↔ e.scope check_3b529a425401_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3b529a425401_1 e = .yes ∧ e.record check_3b529a425401_1.action = .yes ∧
      e.follows check_3b529a425401_1.basis check_3b529a425401_1.action = .yes :=
  recorded_iff check_3b529a425401_1 e
example : tests check_3b529a425401_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第一条（节选）　为防御和减轻地震灾害，保护人身和财产安全，根据《中华人民共和国防震减灾法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b45f786b6136_1 : Rule :=
  ⟨"为防御和减轻地震灾害，保护人身和财产安全，根据《中华人民共和国防震减灾法》和其他有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_b45f786b6136_1 (e : Evidence) :
    review check_b45f786b6136_1 e = .recorded ↔ e.scope check_b45f786b6136_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b45f786b6136_1 e = .yes ∧ e.record check_b45f786b6136_1.action = .yes ∧
      e.follows check_b45f786b6136_1.basis check_b45f786b6136_1.action = .yes :=
  recorded_iff check_b45f786b6136_1 e
example : tests check_b45f786b6136_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
