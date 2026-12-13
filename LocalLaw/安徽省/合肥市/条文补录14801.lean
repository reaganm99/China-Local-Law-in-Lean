import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十七条（节选）　按照便利、快捷、安全原则，设立专门场所或者容器，对不同品种的有害垃圾进行分类投放、收集、暂存，并在醒目位置设置有害垃圾标志。
明示办理依据和办理记录
-/
def check_e29b95f24a95_17 : Rule :=
  ⟨"", .standard, "按照便利、快捷、安全原则", "设立专门场所或者容器，对不同品种的有害垃圾进行分类投放、收集、暂存，并在醒目位置设置有害垃圾标志"⟩
theorem rule_e29b95f24a95_17 (e : Evidence) :
    review check_e29b95f24a95_17 e = .recorded ↔ e.scope check_e29b95f24a95_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e29b95f24a95_17 e = .yes ∧ e.record check_e29b95f24a95_17.action = .yes ∧
      e.follows check_e29b95f24a95_17.basis check_e29b95f24a95_17.action = .yes :=
  recorded_iff check_e29b95f24a95_17 e
example : tests check_e29b95f24a95_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
