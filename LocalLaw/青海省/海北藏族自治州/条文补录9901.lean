import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第二十九条（节选）　行政部门或者法律法规授权的具有行政管理职能的组织，对与履行行政管理职责有关的民事纠纷或者行政争议，可以根据当事人的申请，依法进行行政调解。
可选行为记录
-/
def check_70dc30a3bc9b_29 : Rule :=
  ⟨"行政部门或者法律法规授权的具有行政管理职能的组织，对与履行行政管理职责有关的民事纠纷或者行政争议，", "根据当事人的申请，依法进行行政调解", .ordinary⟩
theorem rule_70dc30a3bc9b_29 (e : Evidence) :
    (review check_70dc30a3bc9b_29 e = success check_70dc30a3bc9b_29.mode ↔
      e.scope check_70dc30a3bc9b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_70dc30a3bc9b_29 e = .yes ∧ e.actionRecord check_70dc30a3bc9b_29.action = .yes) ∧
    (review check_70dc30a3bc9b_29 e = .unused ↔
      e.scope check_70dc30a3bc9b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_70dc30a3bc9b_29 e, unused_iff check_70dc30a3bc9b_29 e⟩
example : tests check_70dc30a3bc9b_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
