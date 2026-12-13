import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第二十二条（节选）　市城乡一体化示范区管理委员会根据市人民政府授权，负责辖区内的城区河道保护管理工作。
授权范围和办理记录
-/
def check_dc52aa856450_22 : Rule :=
  ⟨"市城乡一体化示范区管理委员会", .authorization, "根据市人民政府授权", "负责辖区内的城区河道保护管理工作"⟩
theorem rule_dc52aa856450_22 (e : Evidence) :
    review check_dc52aa856450_22 e = .recorded ↔ e.scope check_dc52aa856450_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dc52aa856450_22 e = .yes ∧ e.record check_dc52aa856450_22.action = .yes ∧
      e.follows check_dc52aa856450_22.basis check_dc52aa856450_22.action = .yes :=
  recorded_iff check_dc52aa856450_22 e
example : tests check_dc52aa856450_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第三十五条（节选）　黄河故道湿地保护范围与市区饮用水水源保护范围相重叠的区域按照《商丘市市区饮用水水源保护条例》执行。
明示办理依据和办理记录
-/
def check_7594c013bc0d_35 : Rule :=
  ⟨"黄河故道湿地保护范围与市区饮用水水源保护范围相重叠的区域", .standard, "按照《商丘市市区饮用水水源保护条例》", "执行"⟩
theorem rule_7594c013bc0d_35 (e : Evidence) :
    review check_7594c013bc0d_35 e = .recorded ↔ e.scope check_7594c013bc0d_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7594c013bc0d_35 e = .yes ∧ e.record check_7594c013bc0d_35.action = .yes ∧
      e.follows check_7594c013bc0d_35.basis check_7594c013bc0d_35.action = .yes :=
  recorded_iff check_7594c013bc0d_35 e
example : tests check_7594c013bc0d_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
