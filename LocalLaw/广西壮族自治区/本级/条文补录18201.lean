import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第一条（节选）　为了推进和保障中国（广西）自由贸易试验区建设和发展，根据有关法律、行政法规和国务院批准的《中国（广西）自由贸易试验区总体方案》（以下简称《总体方案》），结合本自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_c0adb6b0108b_1 : Rule :=
  ⟨"为了推进和保障中国（广西）自由贸易试验区建设和发展，根据有关法律、行政法规和国务院批准的《中国（广西）自由贸易试验区总体方案》（以下简称《总体方案》），", .circumstance, "结合本自治区实际", "制定本条例"⟩
theorem rule_c0adb6b0108b_1 (e : Evidence) :
    review check_c0adb6b0108b_1 e = .recorded ↔ e.scope check_c0adb6b0108b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c0adb6b0108b_1 e = .yes ∧ e.record check_c0adb6b0108b_1.action = .yes ∧
      e.follows check_c0adb6b0108b_1.basis check_c0adb6b0108b_1.action = .yes :=
  recorded_iff check_c0adb6b0108b_1 e
example : tests check_c0adb6b0108b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第一条（节选）　为了公正、及时处理劳动人事争议，规范争议处理程序，保护当事人的合法权益，促进劳动人事关系和谐稳定，根据《中华人民共和国劳动争议调解仲裁法》《事业单位人事管理条例》《中国人民解放军文职人员条例》等法律、法规，结合本自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ee0877faad2f_1 : Rule :=
  ⟨"为了公正、及时处理劳动人事争议，规范争议处理程序，保护当事人的合法权益，促进劳动人事关系和谐稳定，根据《中华人民共和国劳动争议调解仲裁法》《事业单位人事管理条例》《中国人民解放军文职人员条例》等法律、法规，", .circumstance, "结合本自治区实际", "制定本条例"⟩
theorem rule_ee0877faad2f_1 (e : Evidence) :
    review check_ee0877faad2f_1 e = .recorded ↔ e.scope check_ee0877faad2f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ee0877faad2f_1 e = .yes ∧ e.record check_ee0877faad2f_1.action = .yes ∧
      e.follows check_ee0877faad2f_1.basis check_ee0877faad2f_1.action = .yes :=
  recorded_iff check_ee0877faad2f_1 e
example : tests check_ee0877faad2f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和有关法律、法规的规定，结合本自治区实际情况，制定本实施细则。
地方制定条款中的本地实际
-/
def check_d618a471594d_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和有关法律、法规的规定，", .circumstance, "结合本自治区实际情况", "制定本实施细则"⟩
theorem rule_d618a471594d_1 (e : Evidence) :
    review check_d618a471594d_1 e = .recorded ↔ e.scope check_d618a471594d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d618a471594d_1 e = .yes ∧ e.record check_d618a471594d_1.action = .yes ∧
      e.follows check_d618a471594d_1.basis check_d618a471594d_1.action = .yes :=
  recorded_iff check_d618a471594d_1 e
example : tests check_d618a471594d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第一条（节选）　根据《中华人民共和国义务教育法》，结合本自治区实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_ef1d1c65a24d_1 : Rule :=
  ⟨"根据《中华人民共和国义务教育法》，", .circumstance, "结合本自治区实际情况", "制定本办法"⟩
theorem rule_ef1d1c65a24d_1 (e : Evidence) :
    review check_ef1d1c65a24d_1 e = .recorded ↔ e.scope check_ef1d1c65a24d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ef1d1c65a24d_1 e = .yes ∧ e.record check_ef1d1c65a24d_1.action = .yes ∧
      e.follows check_ef1d1c65a24d_1.basis check_ef1d1c65a24d_1.action = .yes :=
  recorded_iff check_ef1d1c65a24d_1 e
example : tests check_ef1d1c65a24d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第一条（节选）　根据《中华人民共和国公路法》，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_88f858509487_1 : Rule :=
  ⟨"根据《中华人民共和国公路法》，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_88f858509487_1 (e : Evidence) :
    review check_88f858509487_1 e = .recorded ↔ e.scope check_88f858509487_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_88f858509487_1 e = .yes ∧ e.record check_88f858509487_1.action = .yes ∧
      e.follows check_88f858509487_1.basis check_88f858509487_1.action = .yes :=
  recorded_iff check_88f858509487_1 e
example : tests check_88f858509487_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》的规定，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f322ead241b9_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》的规定，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_f322ead241b9_1 (e : Evidence) :
    review check_f322ead241b9_1 e = .recorded ↔ e.scope check_f322ead241b9_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f322ead241b9_1 e = .yes ∧ e.record check_f322ead241b9_1.action = .yes ∧
      e.follows check_f322ead241b9_1.basis check_f322ead241b9_1.action = .yes :=
  recorded_iff check_f322ead241b9_1 e
example : tests check_f322ead241b9_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第一条（节选）　根据《中华人民共和国妇女权益保障法》，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_33663d30cb0a_1 : Rule :=
  ⟨"根据《中华人民共和国妇女权益保障法》，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_33663d30cb0a_1 (e : Evidence) :
    review check_33663d30cb0a_1 e = .recorded ↔ e.scope check_33663d30cb0a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_33663d30cb0a_1 e = .yes ∧ e.record check_33663d30cb0a_1.action = .yes ∧
      e.follows check_33663d30cb0a_1.basis check_33663d30cb0a_1.action = .yes :=
  recorded_iff check_33663d30cb0a_1 e
example : tests check_33663d30cb0a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》的规定，结合本自治区实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_fc59ea3c9b87_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》的规定，", .circumstance, "结合本自治区实际情况", "制定本办法"⟩
theorem rule_fc59ea3c9b87_1 (e : Evidence) :
    review check_fc59ea3c9b87_1 e = .recorded ↔ e.scope check_fc59ea3c9b87_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fc59ea3c9b87_1 e = .yes ∧ e.record check_fc59ea3c9b87_1.action = .yes ∧
      e.follows check_fc59ea3c9b87_1.basis check_fc59ea3c9b87_1.action = .yes :=
  recorded_iff check_fc59ea3c9b87_1 e
example : tests check_fc59ea3c9b87_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》的规定，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_3eb5c590b56d_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》的规定，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_3eb5c590b56d_1 (e : Evidence) :
    review check_3eb5c590b56d_1 e = .recorded ↔ e.scope check_3eb5c590b56d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3eb5c590b56d_1 e = .yes ∧ e.record check_3eb5c590b56d_1.action = .yes ∧
      e.follows check_3eb5c590b56d_1.basis check_3eb5c590b56d_1.action = .yes :=
  recorded_iff check_3eb5c590b56d_1 e
example : tests check_3eb5c590b56d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第一条（节选）　根据《中华人民共和国森林法》和《中华人民共和国森林法实施条例》，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_62b6d113b4d1_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》和《中华人民共和国森林法实施条例》，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_62b6d113b4d1_1 (e : Evidence) :
    review check_62b6d113b4d1_1 e = .recorded ↔ e.scope check_62b6d113b4d1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_62b6d113b4d1_1 e = .yes ∧ e.record check_62b6d113b4d1_1.action = .yes ∧
      e.follows check_62b6d113b4d1_1.basis check_62b6d113b4d1_1.action = .yes :=
  recorded_iff check_62b6d113b4d1_1 e
example : tests check_62b6d113b4d1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第一条（节选）　根据《中华人民共和国残疾人保障法》和有关法律、行政法规的规定，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_aabcd80cb4c1_1 : Rule :=
  ⟨"根据《中华人民共和国残疾人保障法》和有关法律、行政法规的规定，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_aabcd80cb4c1_1 (e : Evidence) :
    review check_aabcd80cb4c1_1 e = .recorded ↔ e.scope check_aabcd80cb4c1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_aabcd80cb4c1_1 e = .yes ∧ e.record check_aabcd80cb4c1_1.action = .yes ∧
      e.follows check_aabcd80cb4c1_1.basis check_aabcd80cb4c1_1.action = .yes :=
  recorded_iff check_aabcd80cb4c1_1 e
example : tests check_aabcd80cb4c1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第一条（节选）　根据《中华人民共和国渔业法》及有关法律、行政法规的规定，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c58b2087891c_1 : Rule :=
  ⟨"根据《中华人民共和国渔业法》及有关法律、行政法规的规定，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_c58b2087891c_1 (e : Evidence) :
    review check_c58b2087891c_1 e = .recorded ↔ e.scope check_c58b2087891c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c58b2087891c_1 e = .yes ∧ e.record check_c58b2087891c_1.action = .yes ∧
      e.follows check_c58b2087891c_1.basis check_c58b2087891c_1.action = .yes :=
  recorded_iff check_c58b2087891c_1 e
example : tests check_c58b2087891c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第一条（节选）　根据《中华人民共和国突发事件应对法》，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_1f21668d2bba_1 : Rule :=
  ⟨"根据《中华人民共和国突发事件应对法》，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_1f21668d2bba_1 (e : Evidence) :
    review check_1f21668d2bba_1 e = .recorded ↔ e.scope check_1f21668d2bba_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1f21668d2bba_1 e = .yes ∧ e.record check_1f21668d2bba_1.action = .yes ∧
      e.follows check_1f21668d2bba_1.basis check_1f21668d2bba_1.action = .yes :=
  recorded_iff check_1f21668d2bba_1 e
example : tests check_1f21668d2bba_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第一条（节选）　根据《中华人民共和国节约能源法》和有关法律、行政法规，结合本自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_42a2ead5104d_1 : Rule :=
  ⟨"根据《中华人民共和国节约能源法》和有关法律、行政法规，", .circumstance, "结合本自治区实际", "制定本办法"⟩
theorem rule_42a2ead5104d_1 (e : Evidence) :
    review check_42a2ead5104d_1 e = .recorded ↔ e.scope check_42a2ead5104d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_42a2ead5104d_1 e = .yes ∧ e.record check_42a2ead5104d_1.action = .yes ∧
      e.follows check_42a2ead5104d_1.basis check_42a2ead5104d_1.action = .yes :=
  recorded_iff check_42a2ead5104d_1 e
example : tests check_42a2ead5104d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第一条（节选）　为了动员全社会参与爱国卫生运动，改善人居环境，预防控制疾病，提高公民健康素养和健康水平，推进健康广西建设，根据有关法律、行政法规，结合本自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ffdad61ffdf1_1 : Rule :=
  ⟨"为了动员全社会参与爱国卫生运动，改善人居环境，预防控制疾病，提高公民健康素养和健康水平，推进健康广西建设，根据有关法律、行政法规，", .circumstance, "结合本自治区实际", "制定本条例"⟩
theorem rule_ffdad61ffdf1_1 (e : Evidence) :
    review check_ffdad61ffdf1_1 e = .recorded ↔ e.scope check_ffdad61ffdf1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ffdad61ffdf1_1 e = .yes ∧ e.record check_ffdad61ffdf1_1.action = .yes ∧
      e.follows check_ffdad61ffdf1_1.basis check_ffdad61ffdf1_1.action = .yes :=
  recorded_iff check_ffdad61ffdf1_1 e
example : tests check_ffdad61ffdf1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92c19cf34662
原文节选
第一条（节选）　根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，结合本自治区实际，制定本规定。
地方制定条款中的本地实际
-/
def check_94065afd3386_1 : Rule :=
  ⟨"根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，", .circumstance, "结合本自治区实际", "制定本规定"⟩
theorem rule_94065afd3386_1 (e : Evidence) :
    review check_94065afd3386_1 e = .recorded ↔ e.scope check_94065afd3386_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_94065afd3386_1 e = .yes ∧ e.record check_94065afd3386_1.action = .yes ∧
      e.follows check_94065afd3386_1.basis check_94065afd3386_1.action = .yes :=
  recorded_iff check_94065afd3386_1 e
example : tests check_94065afd3386_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，结合本自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_1bc0869c33b6_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，", .circumstance, "结合本自治区实际", "制定本条例"⟩
theorem rule_1bc0869c33b6_1 (e : Evidence) :
    review check_1bc0869c33b6_1 e = .recorded ↔ e.scope check_1bc0869c33b6_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1bc0869c33b6_1 e = .yes ∧ e.record check_1bc0869c33b6_1.action = .yes ∧
      e.follows check_1bc0869c33b6_1.basis check_1bc0869c33b6_1.action = .yes :=
  recorded_iff check_1bc0869c33b6_1 e
example : tests check_1bc0869c33b6_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第一条（节选）　为了保障和促进海峡两岸（广西玉林）农业合作试验区的建设与发展，根据国家有关法律、法规，结合本自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f121466f2ac8_1 : Rule :=
  ⟨"为了保障和促进海峡两岸（广西玉林）农业合作试验区的建设与发展，根据国家有关法律、法规，", .circumstance, "结合本自治区实际", "制定本条例"⟩
theorem rule_f121466f2ac8_1 (e : Evidence) :
    review check_f121466f2ac8_1 e = .recorded ↔ e.scope check_f121466f2ac8_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f121466f2ac8_1 e = .yes ∧ e.record check_f121466f2ac8_1.action = .yes ∧
      e.follows check_f121466f2ac8_1.basis check_f121466f2ac8_1.action = .yes :=
  recorded_iff check_f121466f2ac8_1 e
example : tests check_f121466f2ac8_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
