import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五十二条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议。
所据情况和办理记录
-/
def check_7e740532c39c_52 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见建议"⟩
theorem rule_7e740532c39c_52 (e : Evidence) :
    review check_7e740532c39c_52 e = .recorded ↔ e.scope check_7e740532c39c_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e740532c39c_52 e = .yes ∧ e.record check_7e740532c39c_52.action = .yes ∧
      e.follows check_7e740532c39c_52.basis check_7e740532c39c_52.action = .yes :=
  recorded_iff check_7e740532c39c_52 e
example : tests check_7e740532c39c_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十二条（节选）　二次供水设施的设计、建设、施工、管理、运行维护按照《西宁市生活饮用水二次供水管理办法》执行。
明示办理依据和办理记录
-/
def check_a9b90ffd6e59_12 : Rule :=
  ⟨"二次供水设施的设计、建设、施工、管理、运行维护", .standard, "按照《西宁市生活饮用水二次供水管理办法》", "执行"⟩
theorem rule_a9b90ffd6e59_12 (e : Evidence) :
    review check_a9b90ffd6e59_12 e = .recorded ↔ e.scope check_a9b90ffd6e59_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a9b90ffd6e59_12 e = .yes ∧ e.record check_a9b90ffd6e59_12.action = .yes ∧
      e.follows check_a9b90ffd6e59_12.basis check_a9b90ffd6e59_12.action = .yes :=
  recorded_iff check_a9b90ffd6e59_12 e
example : tests check_a9b90ffd6e59_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第六条（节选）　生态环境、自然资源等主管部门依据职责分工，负责水资源开发、利用、节约、保护、管理和防治水害的相关工作。
授权范围和办理记录
-/
def check_87d5b40165a1_6 : Rule :=
  ⟨"生态环境、自然资源等主管部门", .authorization, "依据职责分工", "负责水资源开发、利用、节约、保护、管理和防治水害的相关工作"⟩
theorem rule_87d5b40165a1_6 (e : Evidence) :
    review check_87d5b40165a1_6 e = .recorded ↔ e.scope check_87d5b40165a1_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_87d5b40165a1_6 e = .yes ∧ e.record check_87d5b40165a1_6.action = .yes ∧
      e.follows check_87d5b40165a1_6.basis check_87d5b40165a1_6.action = .yes :=
  recorded_iff check_87d5b40165a1_6 e
example : tests check_87d5b40165a1_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
