import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第一条（节选）　为了继承和发扬中医学，促进中医事业的发展，发挥中医在保障人民健康中的作用，根据有关法律、法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b10012f1c9bd_1 : Rule :=
  ⟨"为了继承和发扬中医学，促进中医事业的发展，发挥中医在保障人民健康中的作用，根据有关法律、法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_b10012f1c9bd_1 (e : Evidence) :
    review check_b10012f1c9bd_1 e = .recorded ↔ e.scope check_b10012f1c9bd_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b10012f1c9bd_1 e = .yes ∧ e.record check_b10012f1c9bd_1.action = .yes ∧
      e.follows check_b10012f1c9bd_1.basis check_b10012f1c9bd_1.action = .yes :=
  recorded_iff check_b10012f1c9bd_1 e
example : tests check_b10012f1c9bd_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《中华人民共和国民族区域自治法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合我区实际情况，制定本细则。
地方制定条款中的本地实际
-/
def check_da67b11b6fa3_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《中华人民共和国民族区域自治法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合我区实际情况", "制定本细则"⟩
theorem rule_da67b11b6fa3_1 (e : Evidence) :
    review check_da67b11b6fa3_1 e = .recorded ↔ e.scope check_da67b11b6fa3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_da67b11b6fa3_1 e = .yes ∧ e.record check_da67b11b6fa3_1.action = .yes ∧
      e.follows check_da67b11b6fa3_1.basis check_da67b11b6fa3_1.action = .yes :=
  recorded_iff check_da67b11b6fa3_1 e
example : tests check_da67b11b6fa3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第一条（节选）　根据《中华人民共和国农业技术推广法》（以下简称《农业技术推广法》），结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_70da0b228b39_1 : Rule :=
  ⟨"根据《中华人民共和国农业技术推广法》（以下简称《农业技术推广法》），", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_70da0b228b39_1 (e : Evidence) :
    review check_70da0b228b39_1 e = .recorded ↔ e.scope check_70da0b228b39_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_70da0b228b39_1 e = .yes ∧ e.record check_70da0b228b39_1.action = .yes ∧
      e.follows check_70da0b228b39_1.basis check_70da0b228b39_1.action = .yes :=
  recorded_iff check_70da0b228b39_1 e
example : tests check_70da0b228b39_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_db5c74670888_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_db5c74670888_1 (e : Evidence) :
    review check_db5c74670888_1 e = .recorded ↔ e.scope check_db5c74670888_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db5c74670888_1 e = .yes ∧ e.record check_db5c74670888_1.action = .yes ∧
      e.follows check_db5c74670888_1.basis check_db5c74670888_1.action = .yes :=
  recorded_iff check_db5c74670888_1 e
example : tests check_db5c74670888_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_a65552261a7d_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_a65552261a7d_1 (e : Evidence) :
    review check_a65552261a7d_1 e = .recorded ↔ e.scope check_a65552261a7d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a65552261a7d_1 e = .yes ∧ e.record check_a65552261a7d_1.action = .yes ∧
      e.follows check_a65552261a7d_1.basis check_a65552261a7d_1.action = .yes :=
  recorded_iff check_a65552261a7d_1 e
example : tests check_a65552261a7d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9726ff218fbc_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_9726ff218fbc_1 (e : Evidence) :
    review check_9726ff218fbc_1 e = .recorded ↔ e.scope check_9726ff218fbc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9726ff218fbc_1 e = .yes ∧ e.record check_9726ff218fbc_1.action = .yes ∧
      e.follows check_9726ff218fbc_1.basis check_9726ff218fbc_1.action = .yes :=
  recorded_iff check_9726ff218fbc_1 e
example : tests check_9726ff218fbc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第一条（节选）　根据《中华人民共和国水土保持法》和其他法律、行政法规的规定，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_3d1da0e2e8d2_1 : Rule :=
  ⟨"根据《中华人民共和国水土保持法》和其他法律、行政法规的规定，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_3d1da0e2e8d2_1 (e : Evidence) :
    review check_3d1da0e2e8d2_1 e = .recorded ↔ e.scope check_3d1da0e2e8d2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d1da0e2e8d2_1 e = .yes ∧ e.record check_3d1da0e2e8d2_1.action = .yes ∧
      e.follows check_3d1da0e2e8d2_1.basis check_3d1da0e2e8d2_1.action = .yes :=
  recorded_iff check_3d1da0e2e8d2_1 e
example : tests check_3d1da0e2e8d2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第一条（节选）　根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和《中华人民共和国矿山安全法实施条例》（以下简称《实施条例》），结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0e915245e41b_1 : Rule :=
  ⟨"根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和《中华人民共和国矿山安全法实施条例》（以下简称《实施条例》），", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_0e915245e41b_1 (e : Evidence) :
    review check_0e915245e41b_1 e = .recorded ↔ e.scope check_0e915245e41b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e915245e41b_1 e = .yes ∧ e.record check_0e915245e41b_1.action = .yes ∧
      e.follows check_0e915245e41b_1.basis check_0e915245e41b_1.action = .yes :=
  recorded_iff check_0e915245e41b_1 e
example : tests check_0e915245e41b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第一条（节选）　依据《中华人民共和国红十字会法》和有关法律、行政法规规定，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e27477af83f1_1 : Rule :=
  ⟨"依据《中华人民共和国红十字会法》和有关法律、行政法规规定，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_e27477af83f1_1 (e : Evidence) :
    review check_e27477af83f1_1 e = .recorded ↔ e.scope check_e27477af83f1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e27477af83f1_1 e = .yes ∧ e.record check_e27477af83f1_1.action = .yes ∧
      e.follows check_e27477af83f1_1.basis check_e27477af83f1_1.action = .yes :=
  recorded_iff check_e27477af83f1_1 e
example : tests check_e27477af83f1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第一条（节选）　为加强进出口商品检验和监督管理，保证进出口商品的质量，维护对外贸易各方的合法权益，促进对外经济贸易的顺利发展，根据《中华人民共和国进出口商品检验法》和《中华人民共和国进出口商品检验法实施条例》及有关法律、法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f48e19602511_1 : Rule :=
  ⟨"为加强进出口商品检验和监督管理，保证进出口商品的质量，维护对外贸易各方的合法权益，促进对外经济贸易的顺利发展，根据《中华人民共和国进出口商品检验法》和《中华人民共和国进出口商品检验法实施条例》及有关法律、法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_f48e19602511_1 (e : Evidence) :
    review check_f48e19602511_1 e = .recorded ↔ e.scope check_f48e19602511_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f48e19602511_1 e = .yes ∧ e.record check_f48e19602511_1.action = .yes ∧
      e.follows check_f48e19602511_1.basis check_f48e19602511_1.action = .yes :=
  recorded_iff check_f48e19602511_1 e
example : tests check_f48e19602511_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第一条（节选）　为了保护、发展和合理利用野生动物资源，维护生态平衡，根据《中华人民共和国野生动物保护法》（以下简称野生动物保护法），结合自治区的实际情况，制定本实施办法。
地方制定条款中的本地实际
-/
def check_0df778fd1941_1 : Rule :=
  ⟨"为了保护、发展和合理利用野生动物资源，维护生态平衡，根据《中华人民共和国野生动物保护法》（以下简称野生动物保护法），", .circumstance, "结合自治区的实际情况", "制定本实施办法"⟩
theorem rule_0df778fd1941_1 (e : Evidence) :
    review check_0df778fd1941_1 e = .recorded ↔ e.scope check_0df778fd1941_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0df778fd1941_1 e = .yes ∧ e.record check_0df778fd1941_1.action = .yes ∧
      e.follows check_0df778fd1941_1.basis check_0df778fd1941_1.action = .yes :=
  recorded_iff check_0df778fd1941_1 e
example : tests check_0df778fd1941_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命财产安全，根据《中华人民共和国防震减灾法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_32d46db29ecb_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命财产安全，根据《中华人民共和国防震减灾法》和有关法律、行政法规的规定，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_32d46db29ecb_1 (e : Evidence) :
    review check_32d46db29ecb_1 e = .recorded ↔ e.scope check_32d46db29ecb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_32d46db29ecb_1 e = .yes ∧ e.record check_32d46db29ecb_1.action = .yes ∧
      e.follows check_32d46db29ecb_1.basis check_32d46db29ecb_1.action = .yes :=
  recorded_iff check_32d46db29ecb_1 e
example : tests check_32d46db29ecb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
