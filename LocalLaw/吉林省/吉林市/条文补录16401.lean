import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十一条（节选）　学校周边200米以内不得设置歌舞厅、台球厅、电子游戏厅等娱乐场所，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee55bc2ed5d7_21 : Rule :=
  ⟨"学校周边200米以内", "本分句依上下文确定的适用主体", "", "设置歌舞厅、台球厅、电子游戏厅等娱乐场所", .ban⟩
theorem rule_ee55bc2ed5d7_21 (e : Evidence) :
    review check_ee55bc2ed5d7_21 e = outcome check_ee55bc2ed5d7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee55bc2ed5d7_21.context = .yes ∧ e.party check_ee55bc2ed5d7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee55bc2ed5d7_21.action = .yes ∧ qualification check_ee55bc2ed5d7_21 e = .yes :=
  review_iff check_ee55bc2ed5d7_21 e
example : tests check_ee55bc2ed5d7_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十六条（节选）　当事人对行政处罚决定不服，可以依法申请行政复议或者提起行政诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b4bde82e44b_46 : Rule :=
  ⟨"当事人对行政处罚决定不服，", "本分句依上下文确定的适用主体", "", "依法申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_2b4bde82e44b_46 (e : Evidence) :
    review check_2b4bde82e44b_46 e = outcome check_2b4bde82e44b_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4bde82e44b_46.context = .yes ∧ e.party check_2b4bde82e44b_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4bde82e44b_46.action = .yes ∧ qualification check_2b4bde82e44b_46 e = .yes :=
  review_iff check_2b4bde82e44b_46 e
example : tests check_2b4bde82e44b_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十一条（节选）　禁止任何单位和个人擅自生产经营棺材。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2db5647f2741_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人擅自生产经营棺材", .ban⟩
theorem rule_2db5647f2741_21 (e : Evidence) :
    review check_2db5647f2741_21 e = outcome check_2db5647f2741_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2db5647f2741_21.context = .yes ∧ e.party check_2db5647f2741_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2db5647f2741_21.action = .yes ∧ qualification check_2db5647f2741_21 e = .yes :=
  review_iff check_2db5647f2741_21 e
example : tests check_2db5647f2741_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
