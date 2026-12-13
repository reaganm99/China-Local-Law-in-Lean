import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第八十条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点以及基层立法联络单位，深入听取基层群众和有关方面对立法工作的意见，充分发挥基层立法联系点和基层立法联络单位在立法规划计划意见建议收集、法规草案征求意见、法规实施评估、法治宣传等方面的作用。
所据情况和办理记录
-/
def check_77da23ff9927_80 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点以及基层立法联络单位，深入听取基层群众和有关方面对立法工作的意见，充分发挥基层立法联系点和基层立法联络单位在立法规划计划意见建议收集、法规草案征求意见、法规实施评估、法治宣传等方面的作用"⟩
theorem rule_77da23ff9927_80 (e : Evidence) :
    review check_77da23ff9927_80 e = .recorded ↔ e.scope check_77da23ff9927_80.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_77da23ff9927_80 e = .yes ∧ e.record check_77da23ff9927_80.action = .yes ∧
      e.follows check_77da23ff9927_80.basis check_77da23ff9927_80.action = .yes :=
  recorded_iff check_77da23ff9927_80 e
example : tests check_77da23ff9927_80 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第十一条（节选）　市文化主管部门根据专家评审意见和公示结果，拟订市级非物质文化遗产代表性项目名录，报市级人民政府批准、公布。
所据情况和办理记录
-/
def check_3dc571c50201_11 : Rule :=
  ⟨"市文化主管部门", .circumstance, "根据专家评审意见和公示结果", "拟订市级非物质文化遗产代表性项目名录，报市级人民政府批准、公布"⟩
theorem rule_3dc571c50201_11 (e : Evidence) :
    review check_3dc571c50201_11 e = .recorded ↔ e.scope check_3dc571c50201_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3dc571c50201_11 e = .yes ∧ e.record check_3dc571c50201_11.action = .yes ∧
      e.follows check_3dc571c50201_11.basis check_3dc571c50201_11.action = .yes :=
  recorded_iff check_3dc571c50201_11 e
example : tests check_3dc571c50201_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
