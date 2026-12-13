import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二十七条（节选）　在限期内，责任人不修复治理或者修复治理未达到规定要求的，可以由林业部门或者城市管理执法部门代为修复治理，所需费用由责任人承担。
可选行为记录
-/
def check_7adbee12c46d_27 : Rule :=
  ⟨"在限期内，责任人不修复治理或者修复治理未达到规定要求的，", "由林业部门或者城市管理执法部门代为修复治理，所需费用由责任人承担", .ordinary⟩
theorem rule_7adbee12c46d_27 (e : Evidence) :
    (review check_7adbee12c46d_27 e = success check_7adbee12c46d_27.mode ↔
      e.scope check_7adbee12c46d_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7adbee12c46d_27 e = .yes ∧ e.actionRecord check_7adbee12c46d_27.action = .yes) ∧
    (review check_7adbee12c46d_27 e = .unused ↔
      e.scope check_7adbee12c46d_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7adbee12c46d_27 e, unused_iff check_7adbee12c46d_27 e⟩
example : tests check_7adbee12c46d_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第四十条（节选）　承担文明行为促进工作职责的有关部门和单位，可以招募、聘请文明行为劝导员、观察员，协助做好文明行为的宣传、教育和不文明行为的劝阻、制止等工作。
可选行为记录
-/
def check_5a029a726531_40 : Rule :=
  ⟨"承担文明行为促进工作职责的有关部门和单位，", "招募、聘请文明行为劝导员、观察员，协助做好文明行为的宣传、教育和不文明行为的劝阻、制止等工作", .ordinary⟩
theorem rule_5a029a726531_40 (e : Evidence) :
    (review check_5a029a726531_40 e = success check_5a029a726531_40.mode ↔
      e.scope check_5a029a726531_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5a029a726531_40 e = .yes ∧ e.actionRecord check_5a029a726531_40.action = .yes) ∧
    (review check_5a029a726531_40 e = .unused ↔
      e.scope check_5a029a726531_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5a029a726531_40 e, unused_iff check_5a029a726531_40 e⟩
example : tests check_5a029a726531_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
