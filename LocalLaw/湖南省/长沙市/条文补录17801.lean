import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第三十九条（节选）　乘车人违反前两款规定的，驾驶人可以拒绝为其提供服务。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_186f49e2f736_39 : Rule :=
  ⟨"乘车人违反前两款规定的，驾驶人", "本分句依上下文确定的适用主体", "", "拒绝为其提供服务", .choice⟩
theorem rule_186f49e2f736_39 (e : Evidence) :
    review check_186f49e2f736_39 e = outcome check_186f49e2f736_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_186f49e2f736_39.context = .yes ∧ e.party check_186f49e2f736_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_186f49e2f736_39.action = .yes ∧ qualification check_186f49e2f736_39 e = .yes :=
  review_iff check_186f49e2f736_39 e
example : tests check_186f49e2f736_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第三十六条（节选）　轨道交通运营过程中发生故障、突发事件危及安全运行的，轨道交通运营单位可以暂停线路运行，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22e2bec29548_36 : Rule :=
  ⟨"轨道交通运营过程中发生故障、突发事件危及安全运行的", "轨道交通运营单位", "", "暂停线路运行", .choice⟩
theorem rule_22e2bec29548_36 (e : Evidence) :
    review check_22e2bec29548_36 e = outcome check_22e2bec29548_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e2bec29548_36.context = .yes ∧ e.party check_22e2bec29548_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e2bec29548_36.action = .yes ∧ qualification check_22e2bec29548_36 e = .yes :=
  review_iff check_22e2bec29548_36 e
example : tests check_22e2bec29548_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第三十条（节选）　急救人员在执行院前医疗急救任务时，为挽救生命，可以采取必要的应急措施，保障院前医疗急救的顺利实施。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_83b81b3316f7_30 : Rule :=
  ⟨"急救人员在执行院前医疗急救任务时，为挽救生命，", "本分句依上下文确定的适用主体", "", "采取必要的应急措施，保障院前医疗急救的顺利实施", .choice⟩
theorem rule_83b81b3316f7_30 (e : Evidence) :
    review check_83b81b3316f7_30 e = outcome check_83b81b3316f7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_83b81b3316f7_30.context = .yes ∧ e.party check_83b81b3316f7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83b81b3316f7_30.action = .yes ∧ qualification check_83b81b3316f7_30 e = .yes :=
  review_iff check_83b81b3316f7_30 e
example : tests check_83b81b3316f7_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
