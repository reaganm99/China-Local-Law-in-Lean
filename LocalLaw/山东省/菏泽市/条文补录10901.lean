import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第五十八条（节选）　生产用热、公共建筑用热依照供热用热双方合同约定执行。
明示办理依据和办理记录
-/
def check_bc7809cddabc_58 : Rule :=
  ⟨"生产用热、公共建筑用热", .standard, "依照供热用热双方合同约定", "执行"⟩
theorem rule_bc7809cddabc_58 (e : Evidence) :
    review check_bc7809cddabc_58 e = .recorded ↔ e.scope check_bc7809cddabc_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bc7809cddabc_58 e = .yes ∧ e.record check_bc7809cddabc_58.action = .yes ∧
      e.follows check_bc7809cddabc_58.basis check_bc7809cddabc_58.action = .yes :=
  recorded_iff check_bc7809cddabc_58 e
example : tests check_bc7809cddabc_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十六条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见。
所据情况和办理记录
-/
def check_fa0e2ee84748_56 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见"⟩
theorem rule_fa0e2ee84748_56 (e : Evidence) :
    review check_fa0e2ee84748_56 e = .recorded ↔ e.scope check_fa0e2ee84748_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fa0e2ee84748_56 e = .yes ∧ e.record check_fa0e2ee84748_56.action = .yes ∧
      e.follows check_fa0e2ee84748_56.basis check_fa0e2ee84748_56.action = .yes :=
  recorded_iff check_fa0e2ee84748_56 e
example : tests check_fa0e2ee84748_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
