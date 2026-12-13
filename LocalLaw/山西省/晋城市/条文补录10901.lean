import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十七条（节选）　投资建设较大规模的养老机构实行以奖代补政策，符合条件的社会力量从银行获得的专项用于投资建设养老基础设施和从事养老服务的项目贷款，按照相关规定享受财政贴息。
明示办理依据和办理记录
-/
def check_63739f6a5d7f_47 : Rule :=
  ⟨"投资建设较大规模的养老机构实行以奖代补政策，符合条件的社会力量从银行获得的专项用于投资建设养老基础设施和从事养老服务的项目贷款，", .standard, "按照相关规定", "享受财政贴息"⟩
theorem rule_63739f6a5d7f_47 (e : Evidence) :
    review check_63739f6a5d7f_47 e = .recorded ↔ e.scope check_63739f6a5d7f_47.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_63739f6a5d7f_47 e = .yes ∧ e.record check_63739f6a5d7f_47.action = .yes ∧
      e.follows check_63739f6a5d7f_47.basis check_63739f6a5d7f_47.action = .yes :=
  recorded_iff check_63739f6a5d7f_47 e
example : tests check_63739f6a5d7f_47 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第二十五条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_a4984693d1e8_25 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_a4984693d1e8_25 (e : Evidence) :
    review check_a4984693d1e8_25 e = .recorded ↔ e.scope check_a4984693d1e8_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a4984693d1e8_25 e = .yes ∧ e.record check_a4984693d1e8_25.action = .yes ∧
      e.follows check_a4984693d1e8_25.basis check_a4984693d1e8_25.action = .yes :=
  recorded_iff check_a4984693d1e8_25 e
example : tests check_a4984693d1e8_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第八十条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_a4984693d1e8_80 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_a4984693d1e8_80 (e : Evidence) :
    review check_a4984693d1e8_80 e = .recorded ↔ e.scope check_a4984693d1e8_80.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a4984693d1e8_80 e = .yes ∧ e.record check_a4984693d1e8_80.action = .yes ∧
      e.follows check_a4984693d1e8_80.basis check_a4984693d1e8_80.action = .yes :=
  recorded_iff check_a4984693d1e8_80 e
example : tests check_a4984693d1e8_80 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第十一条（节选）　市人民政府根据需要与上游同级人民政府在政府规章制定、规划编制、监督执法等方面建立协作机制。
明示办理依据和办理记录
-/
def check_597826c4111f_11 : Rule :=
  ⟨"市人民政府", .standard, "根据需要与上游同级人民政府在政府规章制定、规划", "编制、监督执法等方面建立协作机制"⟩
theorem rule_597826c4111f_11 (e : Evidence) :
    review check_597826c4111f_11 e = .recorded ↔ e.scope check_597826c4111f_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_597826c4111f_11 e = .yes ∧ e.record check_597826c4111f_11.action = .yes ∧
      e.follows check_597826c4111f_11.basis check_597826c4111f_11.action = .yes :=
  recorded_iff check_597826c4111f_11 e
example : tests check_597826c4111f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
