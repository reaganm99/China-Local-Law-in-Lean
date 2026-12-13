import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第十八条（节选）　列入保护名录的传统民居，其所有权人、使用人应当合法、安全使用，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e55d11009e5_18 : Rule :=
  ⟨"列入保护名录的传统民居，其所有权人、使用人", "本分句依上下文确定的适用主体", "", "合法、安全使用", .duty⟩
theorem rule_4e55d11009e5_18 (e : Evidence) :
    review check_4e55d11009e5_18 e = outcome check_4e55d11009e5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e55d11009e5_18.context = .yes ∧ e.party check_4e55d11009e5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e55d11009e5_18.action = .yes ∧ qualification check_4e55d11009e5_18 e = .yes :=
  review_iff check_4e55d11009e5_18 e
example : tests check_4e55d11009e5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第三十条（节选）　本条例规定由县级人民政府水行政主管部门实施的行政处罚，可以委托乡级人民政府实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d65ba0f938fb_30 : Rule :=
  ⟨"本条例规定由县级人民政府水行政主管部门实施的行政处罚，", "本分句依上下文确定的适用主体", "", "委托乡级人民政府实施", .choice⟩
theorem rule_d65ba0f938fb_30 (e : Evidence) :
    review check_d65ba0f938fb_30 e = outcome check_d65ba0f938fb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d65ba0f938fb_30.context = .yes ∧ e.party check_d65ba0f938fb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d65ba0f938fb_30.action = .yes ∧ qualification check_d65ba0f938fb_30 e = .yes :=
  review_iff check_d65ba0f938fb_30 e
example : tests check_d65ba0f938fb_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十六条（节选）　在河岸保护区内，禁止开山采石等破坏地形地貌、植被的活动；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_93fc3bbf704f_26 : Rule :=
  ⟨"在河岸保护区内，", "本分句依上下文确定的适用主体", "", "开山采石等破坏地形地貌、植被的活动", .ban⟩
theorem rule_93fc3bbf704f_26 (e : Evidence) :
    review check_93fc3bbf704f_26 e = outcome check_93fc3bbf704f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_93fc3bbf704f_26.context = .yes ∧ e.party check_93fc3bbf704f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93fc3bbf704f_26.action = .yes ∧ qualification check_93fc3bbf704f_26 e = .yes :=
  review_iff check_93fc3bbf704f_26 e
example : tests check_93fc3bbf704f_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
