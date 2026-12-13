import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第十五条（节选）　县级以上人民政府林业行政主管部门根据自治州的统一规划，开展古茶树、古茶园的普查工作，建立档案、数据库和名录，并向社会公布。
明示办理依据和办理记录
-/
def check_6ef9ae6f3ce0_15 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", .standard, "根据自治州的统一规划", "开展古茶树、古茶园的普查工作，建立档案、数据库和名录，并向社会公布"⟩
theorem rule_6ef9ae6f3ce0_15 (e : Evidence) :
    review check_6ef9ae6f3ce0_15 e = .recorded ↔ e.scope check_6ef9ae6f3ce0_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6ef9ae6f3ce0_15 e = .yes ∧ e.record check_6ef9ae6f3ce0_15.action = .yes ∧
      e.follows check_6ef9ae6f3ce0_15.basis check_6ef9ae6f3ce0_15.action = .yes :=
  recorded_iff check_6ef9ae6f3ce0_15 e
example : tests check_6ef9ae6f3ce0_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
