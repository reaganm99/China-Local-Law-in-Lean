import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第十六条（节选）　议案审查委员会根据本办法的有关规定对代表议案进行审查。
明示办理依据和办理记录
-/
def check_14f0b318237e_16 : Rule :=
  ⟨"议案审查委员会", .standard, "根据本办法的有关规定", "对代表议案进行审查"⟩
theorem rule_14f0b318237e_16 (e : Evidence) :
    review check_14f0b318237e_16 e = .recorded ↔ e.scope check_14f0b318237e_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_14f0b318237e_16 e = .yes ∧ e.record check_14f0b318237e_16.action = .yes ∧
      e.follows check_14f0b318237e_16.basis check_14f0b318237e_16.action = .yes :=
  recorded_iff check_14f0b318237e_16 e
example : tests check_14f0b318237e_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第十五条（节选）　市人民代表大会会议交由常务委员会审议的议案，依照《朔州市人民代表大会代表议案的提出和处理办法》的有关规定办理。
明示办理依据和办理记录
-/
def check_75b84e53d7f9_15 : Rule :=
  ⟨"市人民代表大会会议交由常务委员会审议的议案，", .standard, "依照《朔州市人民代表大会代表议案的提出和处理办法》的有关规定", "办理"⟩
theorem rule_75b84e53d7f9_15 (e : Evidence) :
    review check_75b84e53d7f9_15 e = .recorded ↔ e.scope check_75b84e53d7f9_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75b84e53d7f9_15 e = .yes ∧ e.record check_75b84e53d7f9_15.action = .yes ∧
      e.follows check_75b84e53d7f9_15.basis check_75b84e53d7f9_15.action = .yes :=
  recorded_iff check_75b84e53d7f9_15 e
example : tests check_75b84e53d7f9_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六十条（节选）　市人民政府规章制定的具体程序，按照国务院和省人民政府规章制定程序的有关规定执行。
明示办理依据和办理记录
-/
def check_c616770fb9e7_60 : Rule :=
  ⟨"市人民政府规章制定的具体程序，", .standard, "按照国务院和省人民政府规章制定程序的有关规定", "执行"⟩
theorem rule_c616770fb9e7_60 (e : Evidence) :
    review check_c616770fb9e7_60 e = .recorded ↔ e.scope check_c616770fb9e7_60.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c616770fb9e7_60 e = .yes ∧ e.record check_c616770fb9e7_60.action = .yes ∧
      e.follows check_c616770fb9e7_60.basis check_c616770fb9e7_60.action = .yes :=
  recorded_iff check_c616770fb9e7_60 e
example : tests check_c616770fb9e7_60 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第七十二条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_c616770fb9e7_72 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_c616770fb9e7_72 (e : Evidence) :
    review check_c616770fb9e7_72 e = .recorded ↔ e.scope check_c616770fb9e7_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c616770fb9e7_72 e = .yes ∧ e.record check_c616770fb9e7_72.action = .yes ∧
      e.follows check_c616770fb9e7_72.basis check_c616770fb9e7_72.action = .yes :=
  recorded_iff check_c616770fb9e7_72 e
example : tests check_c616770fb9e7_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第十四条（节选）　市、县（市、区）人民政府生态环境主管部门按照本行政区域内桑干河流域生态环境分区管控制度的规定和要求，负责实施生态保护红线、环境质量底线、资源利用上线和生态环境准入清单措施。
明示办理依据和办理记录
-/
def check_adbd0f335c7d_14 : Rule :=
  ⟨"市、县（市、区）人民政府生态环境主管部门", .standard, "按照本行政区域内桑干河流域生态环境分区管控制度的规定和要求", "负责实施生态保护红线、环境质量底线、资源利用上线和生态环境准入清单措施"⟩
theorem rule_adbd0f335c7d_14 (e : Evidence) :
    review check_adbd0f335c7d_14 e = .recorded ↔ e.scope check_adbd0f335c7d_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_adbd0f335c7d_14 e = .yes ∧ e.record check_adbd0f335c7d_14.action = .yes ∧
      e.follows check_adbd0f335c7d_14.basis check_adbd0f335c7d_14.action = .yes :=
  recorded_iff check_adbd0f335c7d_14 e
example : tests check_adbd0f335c7d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十八条（节选）　在神头泉域范围内，从事饮用水水源地保护活动的，依照《朔州市饮用水水源地保护条例》的规定执行。
明示办理依据和办理记录
-/
def check_06ea2ab4fc2d_38 : Rule :=
  ⟨"在神头泉域范围内，从事饮用水水源地保护活动的，", .standard, "依照《朔州市饮用水水源地保护条例》的规定", "执行"⟩
theorem rule_06ea2ab4fc2d_38 (e : Evidence) :
    review check_06ea2ab4fc2d_38 e = .recorded ↔ e.scope check_06ea2ab4fc2d_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_06ea2ab4fc2d_38 e = .yes ∧ e.record check_06ea2ab4fc2d_38.action = .yes ∧
      e.follows check_06ea2ab4fc2d_38.basis check_06ea2ab4fc2d_38.action = .yes :=
  recorded_iff check_06ea2ab4fc2d_38 e
example : tests check_06ea2ab4fc2d_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
