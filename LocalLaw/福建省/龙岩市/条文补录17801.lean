import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三十八条（节选）　农作物秸秆应当妥善处理，有效利用，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3599a8bb4526_38 : Rule :=
  ⟨"农作物秸秆", "本分句依上下文确定的适用主体", "", "妥善处理，有效利用", .duty⟩
theorem rule_3599a8bb4526_38 (e : Evidence) :
    review check_3599a8bb4526_38 e = outcome check_3599a8bb4526_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3599a8bb4526_38.context = .yes ∧ e.party check_3599a8bb4526_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3599a8bb4526_38.action = .yes ∧ qualification check_3599a8bb4526_38 e = .yes :=
  review_iff check_3599a8bb4526_38 e
example : tests check_3599a8bb4526_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第三十六条（节选）　汀江流域内禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2176cbef33e_36 : Rule :=
  ⟨"汀江流域内", "本分句依上下文确定的适用主体", "", "使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞", .ban⟩
theorem rule_e2176cbef33e_36 (e : Evidence) :
    review check_e2176cbef33e_36 e = outcome check_e2176cbef33e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2176cbef33e_36.context = .yes ∧ e.party check_e2176cbef33e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2176cbef33e_36.action = .yes ∧ qualification check_e2176cbef33e_36 e = .yes :=
  review_iff check_e2176cbef33e_36 e
example : tests check_e2176cbef33e_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
