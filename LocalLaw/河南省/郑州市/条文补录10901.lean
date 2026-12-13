import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十一条（节选）　县（市）、区人民政府根据实际安排相应的资金，支持会展业发展。
所据情况和办理记录
-/
def check_a8758115b564_11 : Rule :=
  ⟨"县（市）、区人民政府", .circumstance, "根据实际", "安排相应的资金，支持会展业发展"⟩
theorem rule_a8758115b564_11 (e : Evidence) :
    review check_a8758115b564_11 e = .recorded ↔ e.scope check_a8758115b564_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a8758115b564_11 e = .yes ∧ e.record check_a8758115b564_11.action = .yes ∧
      e.follows check_a8758115b564_11.basis check_a8758115b564_11.action = .yes :=
  recorded_iff check_a8758115b564_11 e
example : tests check_a8758115b564_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第六条（节选）　市、县（市）、区公路路政管理机构依照有关规定负责分管区域内路政管理的具体工作。
明示办理依据和办理记录
-/
def check_af0f8ff53a8a_6 : Rule :=
  ⟨"市、县（市）、区公路路政管理机构", .standard, "依照有关规定", "负责分管区域内路政管理的具体工作"⟩
theorem rule_af0f8ff53a8a_6 (e : Evidence) :
    review check_af0f8ff53a8a_6 e = .recorded ↔ e.scope check_af0f8ff53a8a_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af0f8ff53a8a_6 e = .yes ∧ e.record check_af0f8ff53a8a_6.action = .yes ∧
      e.follows check_af0f8ff53a8a_6.basis check_af0f8ff53a8a_6.action = .yes :=
  recorded_iff check_af0f8ff53a8a_6 e
example : tests check_af0f8ff53a8a_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第六十四条（节选）　对本市地方性法规、市人民政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_c00845561029_64 : Rule :=
  ⟨"对本市地方性法规、市人民政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_c00845561029_64 (e : Evidence) :
    review check_c00845561029_64 e = .recorded ↔ e.scope check_c00845561029_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c00845561029_64 e = .yes ∧ e.record check_c00845561029_64.action = .yes ∧
      e.follows check_c00845561029_64.basis check_c00845561029_64.action = .yes :=
  recorded_iff check_c00845561029_64 e
example : tests check_c00845561029_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第九条（节选）　房地产开发项目资本金占项目总投资的比例，按照国家规定的标准执行。
明示办理依据和办理记录
-/
def check_5ff23682b654_9 : Rule :=
  ⟨"房地产开发项目资本金占项目总投资的比例，", .standard, "按照国家规定的标准", "执行"⟩
theorem rule_5ff23682b654_9 (e : Evidence) :
    review check_5ff23682b654_9 e = .recorded ↔ e.scope check_5ff23682b654_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5ff23682b654_9 e = .yes ∧ e.record check_5ff23682b654_9.action = .yes ∧
      e.follows check_5ff23682b654_9.basis check_5ff23682b654_9.action = .yes :=
  recorded_iff check_5ff23682b654_9 e
example : tests check_5ff23682b654_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
