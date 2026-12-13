import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十一条（节选）　法规案的提出和审议，依照《忻州市地方立法条例》执行。
明示办理依据和办理记录
-/
def check_7984eee300de_31 : Rule :=
  ⟨"法规案的提出和审议，", .standard, "依照《忻州市地方立法条例》", "执行"⟩
theorem rule_7984eee300de_31 (e : Evidence) :
    review check_7984eee300de_31 e = .recorded ↔ e.scope check_7984eee300de_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7984eee300de_31 e = .yes ∧ e.record check_7984eee300de_31.action = .yes ∧
      e.follows check_7984eee300de_31.basis check_7984eee300de_31.action = .yes :=
  recorded_iff check_7984eee300de_31 e
example : tests check_7984eee300de_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第六十四条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_d7404f1a78c8_64 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_d7404f1a78c8_64 (e : Evidence) :
    review check_d7404f1a78c8_64 e = .recorded ↔ e.scope check_d7404f1a78c8_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d7404f1a78c8_64 e = .yes ∧ e.record check_d7404f1a78c8_64.action = .yes ∧
      e.follows check_d7404f1a78c8_64.basis check_d7404f1a78c8_64.action = .yes :=
  recorded_iff check_d7404f1a78c8_64 e
example : tests check_d7404f1a78c8_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第六十五条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_d7404f1a78c8_65 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_d7404f1a78c8_65 (e : Evidence) :
    review check_d7404f1a78c8_65 e = .recorded ↔ e.scope check_d7404f1a78c8_65.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d7404f1a78c8_65 e = .yes ∧ e.record check_d7404f1a78c8_65.action = .yes ∧
      e.follows check_d7404f1a78c8_65.basis check_d7404f1a78c8_65.action = .yes :=
  recorded_iff check_d7404f1a78c8_65 e
example : tests check_d7404f1a78c8_65 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第三条（节选）　长城保护范围和建设控制地带，按照山西省人民政府公布的范围执行。
明示办理依据和办理记录
-/
def check_b2f38f12b7e2_3 : Rule :=
  ⟨"长城保护范围和建设控制地带，", .standard, "按照山西省人民政府公布的范围", "执行"⟩
theorem rule_b2f38f12b7e2_3 (e : Evidence) :
    review check_b2f38f12b7e2_3 e = .recorded ↔ e.scope check_b2f38f12b7e2_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b2f38f12b7e2_3 e = .yes ∧ e.record check_b2f38f12b7e2_3.action = .yes ∧
      e.follows check_b2f38f12b7e2_3.basis check_b2f38f12b7e2_3.action = .yes :=
  recorded_iff check_b2f38f12b7e2_3 e
example : tests check_b2f38f12b7e2_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第四条（节选）　乡镇人民政府、街道办事处按照本条例规定的职责，协助做好食品小作坊、小经营店和小摊点的监督管理相关工作。
授权范围和办理记录
-/
def check_c120e6d173dc_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .authorization, "按照本条例规定的职责", "协助做好食品小作坊、小经营店和小摊点的监督管理相关工作"⟩
theorem rule_c120e6d173dc_4 (e : Evidence) :
    review check_c120e6d173dc_4 e = .recorded ↔ e.scope check_c120e6d173dc_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c120e6d173dc_4 e = .yes ∧ e.record check_c120e6d173dc_4.action = .yes ∧
      e.follows check_c120e6d173dc_4.basis check_c120e6d173dc_4.action = .yes :=
  recorded_iff check_c120e6d173dc_4 e
example : tests check_c120e6d173dc_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
