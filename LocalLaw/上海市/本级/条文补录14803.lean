import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第七条（节选）　区生态环境行政主管部门（以下简称区生态环境部门）按照职责分工对本辖区的环境保护实施监督管理。
授权范围和办理记录
-/
def check_5065a928fc91_7 : Rule :=
  ⟨"区生态环境行政主管部门（以下简称区生态环境部门）", .authorization, "按照职责分工", "对本辖区的环境保护实施监督管理"⟩
theorem rule_5065a928fc91_7 (e : Evidence) :
    review check_5065a928fc91_7 e = .recorded ↔ e.scope check_5065a928fc91_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5065a928fc91_7 e = .yes ∧ e.record check_5065a928fc91_7.action = .yes ∧
      e.follows check_5065a928fc91_7.basis check_5065a928fc91_7.action = .yes :=
  recorded_iff check_5065a928fc91_7 e
example : tests check_5065a928fc91_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
