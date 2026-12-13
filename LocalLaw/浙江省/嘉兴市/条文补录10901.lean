import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十一条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对立法计划、地方性法规草案和立法工作的意见，并对基层立法联系点开展工作给予指导与支持。
所据情况和办理记录
-/
def check_75f964af02f9_51 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对立法计划、地方性法规草案和立法工作的意见，并对基层立法联系点开展工作给予指导与支持"⟩
theorem rule_75f964af02f9_51 (e : Evidence) :
    review check_75f964af02f9_51 e = .recorded ↔ e.scope check_75f964af02f9_51.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75f964af02f9_51 e = .yes ∧ e.record check_75f964af02f9_51.action = .yes ∧
      e.follows check_75f964af02f9_51.basis check_75f964af02f9_51.action = .yes :=
  recorded_iff check_75f964af02f9_51 e
example : tests check_75f964af02f9_51 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第二十五条（节选）　嘉兴经济技术开发区管委会、浙江乍浦经济开发区（嘉兴港区）管委会按照本条例的规定，履行本区域内网格化服务管理职责。
明示办理依据和办理记录
-/
def check_e11cdba5adc5_25 : Rule :=
  ⟨"嘉兴经济技术开发区管委会、浙江乍浦经济开发区（嘉兴港区）管委会", .standard, "按照本条例的规定", "履行本区域内网格化服务管理职责"⟩
theorem rule_e11cdba5adc5_25 (e : Evidence) :
    review check_e11cdba5adc5_25 e = .recorded ↔ e.scope check_e11cdba5adc5_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e11cdba5adc5_25 e = .yes ∧ e.record check_e11cdba5adc5_25.action = .yes ∧
      e.follows check_e11cdba5adc5_25.basis check_e11cdba5adc5_25.action = .yes :=
  recorded_iff check_e11cdba5adc5_25 e
example : tests check_e11cdba5adc5_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文节选
第十六条（节选）　餐饮业异味、废气污染防治及其相关监督管理，按照本办法执行。
明示办理依据和办理记录
-/
def check_b6c7f9a13011_16 : Rule :=
  ⟨"餐饮业异味、废气污染防治及其相关监督管理，", .standard, "按照本办法", "执行"⟩
theorem rule_b6c7f9a13011_16 (e : Evidence) :
    review check_b6c7f9a13011_16 e = .recorded ↔ e.scope check_b6c7f9a13011_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b6c7f9a13011_16 e = .yes ∧ e.record check_b6c7f9a13011_16.action = .yes ∧
      e.follows check_b6c7f9a13011_16.basis check_b6c7f9a13011_16.action = .yes :=
  recorded_iff check_b6c7f9a13011_16 e
example : tests check_b6c7f9a13011_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
