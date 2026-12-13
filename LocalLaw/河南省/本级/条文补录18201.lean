import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第一条（节选）　为了维护公共安全，保护公民、法人和其他组织的合法权益，规范公共安全技术防范（以下简称技防）管理，根据有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_c5560bdb8e23_1 : Rule :=
  ⟨"为了维护公共安全，保护公民、法人和其他组织的合法权益，规范公共安全技术防范（以下简称技防）管理，根据有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_c5560bdb8e23_1 (e : Evidence) :
    review check_c5560bdb8e23_1 e = .recorded ↔ e.scope check_c5560bdb8e23_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c5560bdb8e23_1 e = .yes ∧ e.record check_c5560bdb8e23_1.action = .yes ∧
      e.follows check_c5560bdb8e23_1.basis check_c5560bdb8e23_1.action = .yes :=
  recorded_iff check_c5560bdb8e23_1 e
example : tests check_c5560bdb8e23_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第一条（节选）　为了实施创新驱动、科教兴省、人才强省战略，促进河南省医学科学院创新发展，建设具有国内外影响力的医学科学创新和生物医药产业高地，推动医疗卫生事业高质量发展，满足人民群众对优质医疗资源的需求，根据有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_724feb0f9d73_1 : Rule :=
  ⟨"为了实施创新驱动、科教兴省、人才强省战略，促进河南省医学科学院创新发展，建设具有国内外影响力的医学科学创新和生物医药产业高地，推动医疗卫生事业高质量发展，满足人民群众对优质医疗资源的需求，根据有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_724feb0f9d73_1 (e : Evidence) :
    review check_724feb0f9d73_1 e = .recorded ↔ e.scope check_724feb0f9d73_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_724feb0f9d73_1 e = .yes ∧ e.record check_724feb0f9d73_1.action = .yes ∧
      e.follows check_724feb0f9d73_1.basis check_724feb0f9d73_1.action = .yes :=
  recorded_iff check_724feb0f9d73_1 e
example : tests check_724feb0f9d73_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合本省实际情况，制定本细则。
地方制定条款中的本地实际
-/
def check_e172c3ca7463_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合本省实际情况", "制定本细则"⟩
theorem rule_e172c3ca7463_1 (e : Evidence) :
    review check_e172c3ca7463_1 e = .recorded ↔ e.scope check_e172c3ca7463_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e172c3ca7463_1 e = .yes ∧ e.record check_e172c3ca7463_1.action = .yes ∧
      e.follows check_e172c3ca7463_1.basis check_e172c3ca7463_1.action = .yes :=
  recorded_iff check_e172c3ca7463_1 e
example : tests check_e172c3ca7463_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第一条（节选）　根据《中华人民共和国妇女权益保障法》和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_cdbfca7e26ee_1 : Rule :=
  ⟨"根据《中华人民共和国妇女权益保障法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_cdbfca7e26ee_1 (e : Evidence) :
    review check_cdbfca7e26ee_1 e = .recorded ↔ e.scope check_cdbfca7e26ee_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cdbfca7e26ee_1 e = .yes ∧ e.record check_cdbfca7e26ee_1.action = .yes ∧
      e.follows check_cdbfca7e26ee_1.basis check_cdbfca7e26ee_1.action = .yes :=
  recorded_iff check_cdbfca7e26ee_1 e
example : tests check_cdbfca7e26ee_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第一条（节选）　根据《中华人民共和国招标投标法》（以下简称招标投标法）及有关法律法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_25a91bd07b24_1 : Rule :=
  ⟨"根据《中华人民共和国招标投标法》（以下简称招标投标法）及有关法律法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_25a91bd07b24_1 (e : Evidence) :
    review check_25a91bd07b24_1 e = .recorded ↔ e.scope check_25a91bd07b24_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_25a91bd07b24_1 e = .yes ∧ e.record check_25a91bd07b24_1.action = .yes ∧
      e.follows check_25a91bd07b24_1.basis check_25a91bd07b24_1.action = .yes :=
  recorded_iff check_25a91bd07b24_1 e
example : tests check_25a91bd07b24_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第一条（节选）　根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国森林法实施条例》（以下简称《实施条例》）等有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e22dfacb51db_1 : Rule :=
  ⟨"根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》（以下简称《森林法》）、《中华人民共和国森林法实施条例》（以下简称《实施条例》）等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_e22dfacb51db_1 (e : Evidence) :
    review check_e22dfacb51db_1 e = .recorded ↔ e.scope check_e22dfacb51db_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e22dfacb51db_1 e = .yes ∧ e.record check_e22dfacb51db_1.action = .yes ∧
      e.follows check_e22dfacb51db_1.basis check_e22dfacb51db_1.action = .yes :=
  recorded_iff check_e22dfacb51db_1 e
example : tests check_e22dfacb51db_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第一条（节选）　根据《中华人民共和国残疾人保障法》（以下简称《残疾人保障法》）和国家有关法律、法规的规定，结合我省实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_69a281abd2c7_1 : Rule :=
  ⟨"根据《中华人民共和国残疾人保障法》（以下简称《残疾人保障法》）和国家有关法律、法规的规定，", .circumstance, "结合我省实际情况", "制定本办法"⟩
theorem rule_69a281abd2c7_1 (e : Evidence) :
    review check_69a281abd2c7_1 e = .recorded ↔ e.scope check_69a281abd2c7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_69a281abd2c7_1 e = .yes ∧ e.record check_69a281abd2c7_1.action = .yes ∧
      e.follows check_69a281abd2c7_1.basis check_69a281abd2c7_1.action = .yes :=
  recorded_iff check_69a281abd2c7_1 e
example : tests check_69a281abd2c7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第一条（节选）　根据《中华人民共和国种子法》（以下简称《种子法》）和有关法律、法规的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_58f859f8a158_1 : Rule :=
  ⟨"根据《中华人民共和国种子法》（以下简称《种子法》）和有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_58f859f8a158_1 (e : Evidence) :
    review check_58f859f8a158_1 e = .recorded ↔ e.scope check_58f859f8a158_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_58f859f8a158_1 e = .yes ∧ e.record check_58f859f8a158_1.action = .yes ∧
      e.follows check_58f859f8a158_1.basis check_58f859f8a158_1.action = .yes :=
  recorded_iff check_58f859f8a158_1 e
example : tests check_58f859f8a158_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第一条（节选）　根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》等有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e509b97f3bfb_1 : Rule :=
  ⟨"根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_e509b97f3bfb_1 (e : Evidence) :
    review check_e509b97f3bfb_1 e = .recorded ↔ e.scope check_e509b97f3bfb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e509b97f3bfb_1 e = .yes ∧ e.record check_e509b97f3bfb_1.action = .yes ∧
      e.follows check_e509b97f3bfb_1.basis check_e509b97f3bfb_1.action = .yes :=
  recorded_iff check_e509b97f3bfb_1 e
example : tests check_e509b97f3bfb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第一条（节选）　根据《中华人民共和国气象法》和国家有关规定，结合我省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_62eec632d8a4_1 : Rule :=
  ⟨"根据《中华人民共和国气象法》和国家有关规定，", .circumstance, "结合我省实际", "制定本条例"⟩
theorem rule_62eec632d8a4_1 (e : Evidence) :
    review check_62eec632d8a4_1 e = .recorded ↔ e.scope check_62eec632d8a4_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_62eec632d8a4_1 e = .yes ∧ e.record check_62eec632d8a4_1.action = .yes ∧
      e.follows check_62eec632d8a4_1.basis check_62eec632d8a4_1.action = .yes :=
  recorded_iff check_62eec632d8a4_1 e
example : tests check_62eec632d8a4_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第一条（节选）　为了禁止赌博活动，维护社会治安秩序，促进社会主义精神文明建设，根据《中华人民共和国刑法》、《中华人民共和国治安管理处罚法》等法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_0c0869e07a9b_1 : Rule :=
  ⟨"为了禁止赌博活动，维护社会治安秩序，促进社会主义精神文明建设，根据《中华人民共和国刑法》、《中华人民共和国治安管理处罚法》等法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_0c0869e07a9b_1 (e : Evidence) :
    review check_0c0869e07a9b_1 e = .recorded ↔ e.scope check_0c0869e07a9b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c0869e07a9b_1 e = .yes ∧ e.record check_0c0869e07a9b_1.action = .yes ∧
      e.follows check_0c0869e07a9b_1.basis check_0c0869e07a9b_1.action = .yes :=
  recorded_iff check_0c0869e07a9b_1 e
example : tests check_0c0869e07a9b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec13092bc6
原文节选
第一条（节选）　根据《中华人民共和国行政处罚法》、《中华人民共和国立法法》等法律的有关规定，结合我省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_18ccb12271f1_1 : Rule :=
  ⟨"根据《中华人民共和国行政处罚法》、《中华人民共和国立法法》等法律的有关规定，", .circumstance, "结合我省实际", "制定本规定"⟩
theorem rule_18ccb12271f1_1 (e : Evidence) :
    review check_18ccb12271f1_1 e = .recorded ↔ e.scope check_18ccb12271f1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_18ccb12271f1_1 e = .yes ∧ e.record check_18ccb12271f1_1.action = .yes ∧
      e.follows check_18ccb12271f1_1.basis check_18ccb12271f1_1.action = .yes :=
  recorded_iff check_18ccb12271f1_1 e
example : tests check_18ccb12271f1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、行政法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_3964195a0ce9_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_3964195a0ce9_1 (e : Evidence) :
    review check_3964195a0ce9_1 e = .recorded ↔ e.scope check_3964195a0ce9_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3964195a0ce9_1 e = .yes ∧ e.record check_3964195a0ce9_1.action = .yes ∧
      e.follows check_3964195a0ce9_1.basis check_3964195a0ce9_1.action = .yes :=
  recorded_iff check_3964195a0ce9_1 e
example : tests check_3964195a0ce9_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_8ce0bf711ffe_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_8ce0bf711ffe_1 (e : Evidence) :
    review check_8ce0bf711ffe_1 e = .recorded ↔ e.scope check_8ce0bf711ffe_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8ce0bf711ffe_1 e = .yes ∧ e.record check_8ce0bf711ffe_1.action = .yes ∧
      e.follows check_8ce0bf711ffe_1.basis check_8ce0bf711ffe_1.action = .yes :=
  recorded_iff check_8ce0bf711ffe_1 e
example : tests check_8ce0bf711ffe_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第一条（节选）　为了做好黄河防汛工作，保障人民生命财产安全和经济社会发展，根据《中华人民共和国防洪法》、《中华人民共和国防汛条例》、《中华人民共和国河道管理条例》等法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ae42efeacc0d_1 : Rule :=
  ⟨"为了做好黄河防汛工作，保障人民生命财产安全和经济社会发展，根据《中华人民共和国防洪法》、《中华人民共和国防汛条例》、《中华人民共和国河道管理条例》等法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_ae42efeacc0d_1 (e : Evidence) :
    review check_ae42efeacc0d_1 e = .recorded ↔ e.scope check_ae42efeacc0d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ae42efeacc0d_1 e = .yes ∧ e.record check_ae42efeacc0d_1.action = .yes ∧
      e.follows check_ae42efeacc0d_1.basis check_ae42efeacc0d_1.action = .yes :=
  recorded_iff check_ae42efeacc0d_1 e
example : tests check_ae42efeacc0d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
