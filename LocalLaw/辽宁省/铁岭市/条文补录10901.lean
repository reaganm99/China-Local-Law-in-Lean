import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第七十二条（节选）　市人民代表大会常务委员会根据实际需要，设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_7ec78885903d_72 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_7ec78885903d_72 (e : Evidence) :
    review check_7ec78885903d_72 e = .recorded ↔ e.scope check_7ec78885903d_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7ec78885903d_72 e = .yes ∧ e.record check_7ec78885903d_72.action = .yes ∧
      e.follows check_7ec78885903d_72.basis check_7ec78885903d_72.action = .yes :=
  recorded_iff check_7ec78885903d_72 e
example : tests check_7ec78885903d_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第四十条（节选）　园林绿化管理、居住小区管理、城市水域管理、城市亮化照明管理、城市交通管理、殡葬管理、养犬管理等本条例未规定的城市市容和环境卫生管理事项，按照有关法律、法规的规定执行。
明示办理依据和办理记录
-/
def check_833ce8ac83b0_40 : Rule :=
  ⟨"园林绿化管理、居住小区管理、城市水域管理、城市亮化照明管理、城市交通管理、殡葬管理、养犬管理等本条例未规定的城市市容和环境卫生管理事项，", .standard, "按照有关法律、法规的规定", "执行"⟩
theorem rule_833ce8ac83b0_40 (e : Evidence) :
    review check_833ce8ac83b0_40 e = .recorded ↔ e.scope check_833ce8ac83b0_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_833ce8ac83b0_40 e = .yes ∧ e.record check_833ce8ac83b0_40.action = .yes ∧
      e.follows check_833ce8ac83b0_40.basis check_833ce8ac83b0_40.action = .yes :=
  recorded_iff check_833ce8ac83b0_40 e
example : tests check_833ce8ac83b0_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
