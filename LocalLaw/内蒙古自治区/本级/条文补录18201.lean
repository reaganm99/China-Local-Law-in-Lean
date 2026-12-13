import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第一条（节选）　为了继承和发扬中医药学，促进中医药事业全面发展，提高公民健康水平，根据国家有关法律、法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ee63266b09b3_1 : Rule :=
  ⟨"为了继承和发扬中医药学，促进中医药事业全面发展，提高公民健康水平，根据国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_ee63266b09b3_1 (e : Evidence) :
    review check_ee63266b09b3_1 e = .recorded ↔ e.scope check_ee63266b09b3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ee63266b09b3_1 e = .yes ∧ e.record check_ee63266b09b3_1.action = .yes ∧
      e.follows check_ee63266b09b3_1.basis check_ee63266b09b3_1.action = .yes :=
  recorded_iff check_ee63266b09b3_1 e
example : tests check_ee63266b09b3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第一条（节选）　为加强安全技术防范管理，维护公共安全和社会治安秩序，保护公民、法人和其他组织的合法权益，根据国家有关法律、法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_6747831494dc_1 : Rule :=
  ⟨"为加强安全技术防范管理，维护公共安全和社会治安秩序，保护公民、法人和其他组织的合法权益，根据国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_6747831494dc_1 (e : Evidence) :
    review check_6747831494dc_1 e = .recorded ↔ e.scope check_6747831494dc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6747831494dc_1 e = .yes ∧ e.record check_6747831494dc_1.action = .yes ∧
      e.follows check_6747831494dc_1.basis check_6747831494dc_1.action = .yes :=
  recorded_iff check_6747831494dc_1 e
example : tests check_6747831494dc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等国家有关法律、法规，结合自治区实际，制定本细则。
地方制定条款中的本地实际
-/
def check_7af522fa468a_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本细则"⟩
theorem rule_7af522fa468a_1 (e : Evidence) :
    review check_7af522fa468a_1 e = .recorded ↔ e.scope check_7af522fa468a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7af522fa468a_1 e = .yes ∧ e.record check_7af522fa468a_1.action = .yes ∧
      e.follows check_7af522fa468a_1.basis check_7af522fa468a_1.action = .yes :=
  recorded_iff check_7af522fa468a_1 e
example : tests check_7af522fa468a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第一条（节选）　为了高质量推进大青山国家级自然保护区（以下简称保护区）建设，加强对保护区的保护和管理，保护生物多样性，维护区域生态安全，根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等国家有关法律、法规，结合保护区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f312c8f03281_1 : Rule :=
  ⟨"为了高质量推进大青山国家级自然保护区（以下简称保护区）建设，加强对保护区的保护和管理，保护生物多样性，维护区域生态安全，根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等国家有关法律、法规，", .circumstance, "结合保护区实际", "制定本条例"⟩
theorem rule_f312c8f03281_1 (e : Evidence) :
    review check_f312c8f03281_1 e = .recorded ↔ e.scope check_f312c8f03281_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f312c8f03281_1 e = .yes ∧ e.record check_f312c8f03281_1.action = .yes ∧
      e.follows check_f312c8f03281_1.basis check_f312c8f03281_1.action = .yes :=
  recorded_iff check_f312c8f03281_1 e
example : tests check_f312c8f03281_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第一条（节选）　根据《中华人民共和国乡村振兴促进法》和国家有关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_fdeaff023468_1 : Rule :=
  ⟨"根据《中华人民共和国乡村振兴促进法》和国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_fdeaff023468_1 (e : Evidence) :
    review check_fdeaff023468_1 e = .recorded ↔ e.scope check_fdeaff023468_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fdeaff023468_1 e = .yes ∧ e.record check_fdeaff023468_1.action = .yes ∧
      e.follows check_fdeaff023468_1.basis check_fdeaff023468_1.action = .yes :=
  recorded_iff check_fdeaff023468_1 e
example : tests check_fdeaff023468_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第一条（节选）　根据《中华人民共和国体育法》和国家有关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_35eaa63dfc74_1 : Rule :=
  ⟨"根据《中华人民共和国体育法》和国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_35eaa63dfc74_1 (e : Evidence) :
    review check_35eaa63dfc74_1 e = .recorded ↔ e.scope check_35eaa63dfc74_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_35eaa63dfc74_1 e = .yes ∧ e.record check_35eaa63dfc74_1.action = .yes ∧
      e.follows check_35eaa63dfc74_1.basis check_35eaa63dfc74_1.action = .yes :=
  recorded_iff check_35eaa63dfc74_1 e
example : tests check_35eaa63dfc74_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和国家有关法律，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_527de15b9cc5_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和国家有关法律，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_527de15b9cc5_1 (e : Evidence) :
    review check_527de15b9cc5_1 e = .recorded ↔ e.scope check_527de15b9cc5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_527de15b9cc5_1 e = .yes ∧ e.record check_527de15b9cc5_1.action = .yes ∧
      e.follows check_527de15b9cc5_1.basis check_527de15b9cc5_1.action = .yes :=
  recorded_iff check_527de15b9cc5_1 e
example : tests check_527de15b9cc5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第一条（节选）　根据《中华人民共和国农村土地承包法》和国家有关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b4e427d19eb2_1 : Rule :=
  ⟨"根据《中华人民共和国农村土地承包法》和国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_b4e427d19eb2_1 (e : Evidence) :
    review check_b4e427d19eb2_1 e = .recorded ↔ e.scope check_b4e427d19eb2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b4e427d19eb2_1 e = .yes ∧ e.record check_b4e427d19eb2_1.action = .yes ∧
      e.follows check_b4e427d19eb2_1.basis check_b4e427d19eb2_1.action = .yes :=
  recorded_iff check_b4e427d19eb2_1 e
example : tests check_b4e427d19eb2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第一条（节选）　根据《中华人民共和国妇女权益保障法》和国家有关法律、法规的规定，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f4b089e6a679_1 : Rule :=
  ⟨"根据《中华人民共和国妇女权益保障法》和国家有关法律、法规的规定，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_f4b089e6a679_1 (e : Evidence) :
    review check_f4b089e6a679_1 e = .recorded ↔ e.scope check_f4b089e6a679_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f4b089e6a679_1 e = .yes ∧ e.record check_f4b089e6a679_1.action = .yes ∧
      e.follows check_f4b089e6a679_1.basis check_f4b089e6a679_1.action = .yes :=
  recorded_iff check_f4b089e6a679_1 e
example : tests check_f4b089e6a679_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第一条（节选）　根据《中华人民共和国工会法》等国家有关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f543a1a9dfc6_1 : Rule :=
  ⟨"根据《中华人民共和国工会法》等国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_f543a1a9dfc6_1 (e : Evidence) :
    review check_f543a1a9dfc6_1 e = .recorded ↔ e.scope check_f543a1a9dfc6_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f543a1a9dfc6_1 e = .yes ∧ e.record check_f543a1a9dfc6_1.action = .yes ∧
      e.follows check_f543a1a9dfc6_1.basis check_f543a1a9dfc6_1.action = .yes :=
  recorded_iff check_f543a1a9dfc6_1 e
example : tests check_f543a1a9dfc6_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》等国家有关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_a6b2de6fe3bb_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》等国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_a6b2de6fe3bb_1 (e : Evidence) :
    review check_a6b2de6fe3bb_1 e = .recorded ↔ e.scope check_a6b2de6fe3bb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a6b2de6fe3bb_1 e = .yes ∧ e.record check_a6b2de6fe3bb_1.action = .yes ∧
      e.follows check_a6b2de6fe3bb_1.basis check_a6b2de6fe3bb_1.action = .yes :=
  recorded_iff check_a6b2de6fe3bb_1 e
example : tests check_a6b2de6fe3bb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_701d4899eb57_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_701d4899eb57_1 (e : Evidence) :
    review check_701d4899eb57_1 e = .recorded ↔ e.scope check_701d4899eb57_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_701d4899eb57_1 e = .yes ∧ e.record check_701d4899eb57_1.action = .yes ∧
      e.follows check_701d4899eb57_1.basis check_701d4899eb57_1.action = .yes :=
  recorded_iff check_701d4899eb57_1 e
example : tests check_701d4899eb57_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第一条（节选）　根据《中华人民共和国森林法》和国家有关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_b5fc6387a56f_1 : Rule :=
  ⟨"根据《中华人民共和国森林法》和国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_b5fc6387a56f_1 (e : Evidence) :
    review check_b5fc6387a56f_1 e = .recorded ↔ e.scope check_b5fc6387a56f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b5fc6387a56f_1 e = .yes ∧ e.record check_b5fc6387a56f_1.action = .yes ∧
      e.follows check_b5fc6387a56f_1.basis check_b5fc6387a56f_1.action = .yes :=
  recorded_iff check_b5fc6387a56f_1 e
example : tests check_b5fc6387a56f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第一条（节选）　根据《中华人民共和国水法》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f3810f119ebd_1 : Rule :=
  ⟨"根据《中华人民共和国水法》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_f3810f119ebd_1 (e : Evidence) :
    review check_f3810f119ebd_1 e = .recorded ↔ e.scope check_f3810f119ebd_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f3810f119ebd_1 e = .yes ∧ e.record check_f3810f119ebd_1.action = .yes ∧
      e.follows check_f3810f119ebd_1.basis check_f3810f119ebd_1.action = .yes :=
  recorded_iff check_f3810f119ebd_1 e
example : tests check_f3810f119ebd_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第一条（节选）　根据《中华人民共和国献血法》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e00354ccbff2_1 : Rule :=
  ⟨"根据《中华人民共和国献血法》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_e00354ccbff2_1 (e : Evidence) :
    review check_e00354ccbff2_1 e = .recorded ↔ e.scope check_e00354ccbff2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e00354ccbff2_1 e = .yes ∧ e.record check_e00354ccbff2_1.action = .yes ∧
      e.follows check_e00354ccbff2_1.basis check_e00354ccbff2_1.action = .yes :=
  recorded_iff check_e00354ccbff2_1 e
example : tests check_e00354ccbff2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第一条（节选）　根据《中华人民共和国节约能源法》和国家有关法律、法规的规定，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_bba3928a378a_1 : Rule :=
  ⟨"根据《中华人民共和国节约能源法》和国家有关法律、法规的规定，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_bba3928a378a_1 (e : Evidence) :
    review check_bba3928a378a_1 e = .recorded ↔ e.scope check_bba3928a378a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bba3928a378a_1 e = .yes ∧ e.record check_bba3928a378a_1.action = .yes ∧
      e.follows check_bba3928a378a_1.basis check_bba3928a378a_1.action = .yes :=
  recorded_iff check_bba3928a378a_1 e
example : tests check_bba3928a378a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第一条（节选）　根据《中华人民共和国药品管理法》和《中华人民共和国药品管理法实施条例》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_a3bd5ca8520a_1 : Rule :=
  ⟨"根据《中华人民共和国药品管理法》和《中华人民共和国药品管理法实施条例》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_a3bd5ca8520a_1 (e : Evidence) :
    review check_a3bd5ca8520a_1 e = .recorded ↔ e.scope check_a3bd5ca8520a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a3bd5ca8520a_1 e = .yes ∧ e.record check_a3bd5ca8520a_1.action = .yes ∧
      e.follows check_a3bd5ca8520a_1.basis check_a3bd5ca8520a_1.action = .yes :=
  recorded_iff check_a3bd5ca8520a_1 e
example : tests check_a3bd5ca8520a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第一条（节选）　根据《中华人民共和国行政复议法》和国家有关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_87f5d04844de_1 : Rule :=
  ⟨"根据《中华人民共和国行政复议法》和国家有关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_87f5d04844de_1 (e : Evidence) :
    review check_87f5d04844de_1 e = .recorded ↔ e.scope check_87f5d04844de_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_87f5d04844de_1 e = .yes ∧ e.record check_87f5d04844de_1.action = .yes ∧
      e.follows check_87f5d04844de_1.basis check_87f5d04844de_1.action = .yes :=
  recorded_iff check_87f5d04844de_1 e
example : tests check_87f5d04844de_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_01492ff1935c_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_01492ff1935c_1 (e : Evidence) :
    review check_01492ff1935c_1 e = .recorded ↔ e.scope check_01492ff1935c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_01492ff1935c_1 e = .yes ∧ e.record check_01492ff1935c_1.action = .yes ∧
      e.follows check_01492ff1935c_1.basis check_01492ff1935c_1.action = .yes :=
  recorded_iff check_01492ff1935c_1 e
example : tests check_01492ff1935c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10cb77f9e
原文节选
第一条（节选）　根据《中华人民共和国行政处罚法》第十四条的规定，结合自治区实际，制定本规定。
地方制定条款中的本地实际
-/
def check_ce9a5ed0a651_1 : Rule :=
  ⟨"根据《中华人民共和国行政处罚法》第十四条的规定，", .circumstance, "结合自治区实际", "制定本规定"⟩
theorem rule_ce9a5ed0a651_1 (e : Evidence) :
    review check_ce9a5ed0a651_1 e = .recorded ↔ e.scope check_ce9a5ed0a651_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce9a5ed0a651_1 e = .yes ∧ e.record check_ce9a5ed0a651_1.action = .yes ∧
      e.follows check_ce9a5ed0a651_1.basis check_ce9a5ed0a651_1.action = .yes :=
  recorded_iff check_ce9a5ed0a651_1 e
example : tests check_ce9a5ed0a651_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第一条（节选）　为了规范道路运输经营和管理行为，保障道路运输安全，保护当事人的合法权益，根据国家有关法律、法规，结合自治区实际，制订本条例。
地方制定条款中的本地实际
-/
def check_71cb0ec0684f_1 : Rule :=
  ⟨"为了规范道路运输经营和管理行为，保障道路运输安全，保护当事人的合法权益，根据国家有关法律、法规，", .circumstance, "结合自治区实际", "制订本条例"⟩
theorem rule_71cb0ec0684f_1 (e : Evidence) :
    review check_71cb0ec0684f_1 e = .recorded ↔ e.scope check_71cb0ec0684f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_71cb0ec0684f_1 e = .yes ∧ e.record check_71cb0ec0684f_1.action = .yes ∧
      e.follows check_71cb0ec0684f_1.basis check_71cb0ec0684f_1.action = .yes :=
  recorded_iff check_71cb0ec0684f_1 e
example : tests check_71cb0ec0684f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_92768b507d8b_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_92768b507d8b_1 (e : Evidence) :
    review check_92768b507d8b_1 e = .recorded ↔ e.scope check_92768b507d8b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_92768b507d8b_1 e = .yes ∧ e.record check_92768b507d8b_1.action = .yes ∧
      e.follows check_92768b507d8b_1.basis check_92768b507d8b_1.action = .yes :=
  recorded_iff check_92768b507d8b_1 e
example : tests check_92768b507d8b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
