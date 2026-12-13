import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第二十八条（节选）　物业服务收费实行政府指导价的，市价格主管部门会同市物业管理行政主管部门依照法定程序每三年对物业服务收费标准进行评估，政府指导价需调整的应及时向社会公布。
明示办理依据和办理记录
-/
def check_469875f9e9c1_28 : Rule :=
  ⟨"物业服务收费实行政府指导价的，市价格主管部门会同市物业管理行政主管部门", .standard, "依照法定程序每三年对物业服务收费标准", "进行评估，政府指导价需调整的应及时向社会公布"⟩
theorem rule_469875f9e9c1_28 (e : Evidence) :
    review check_469875f9e9c1_28 e = .recorded ↔ e.scope check_469875f9e9c1_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_469875f9e9c1_28 e = .yes ∧ e.record check_469875f9e9c1_28.action = .yes ∧
      e.follows check_469875f9e9c1_28.basis check_469875f9e9c1_28.action = .yes :=
  recorded_iff check_469875f9e9c1_28 e
example : tests check_469875f9e9c1_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第十二条（节选）　风景区管理机构根据风景区总体规划和详细规划组织实施相关项目，保护和合理利用风景名胜资源。
明示办理依据和办理记录
-/
def check_d08131d3167d_12 : Rule :=
  ⟨"风景区管理机构", .standard, "根据风景区总体规划和详细规划", "组织实施相关项目，保护和合理利用风景名胜资源"⟩
theorem rule_d08131d3167d_12 (e : Evidence) :
    review check_d08131d3167d_12 e = .recorded ↔ e.scope check_d08131d3167d_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d08131d3167d_12 e = .yes ∧ e.record check_d08131d3167d_12.action = .yes ∧
      e.follows check_d08131d3167d_12.basis check_d08131d3167d_12.action = .yes :=
  recorded_iff check_d08131d3167d_12 e
example : tests check_d08131d3167d_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
