import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十九条（节选）　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f3155e3327e6_39 : Rule :=
  ⟨"法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究", .choice⟩
theorem rule_f3155e3327e6_39 (e : Evidence) :
    review check_f3155e3327e6_39 e = outcome check_f3155e3327e6_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3155e3327e6_39.context = .yes ∧ e.party check_f3155e3327e6_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3155e3327e6_39.action = .yes ∧ qualification check_f3155e3327e6_39 e = .yes :=
  review_iff check_f3155e3327e6_39 e
example : tests check_f3155e3327e6_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第二十一条（节选）　禁止在城镇道路、建筑物、构筑物、树木、市政设施上涂写、刻画，擅自悬挂旗帜，擅自张贴广告、墙报、标语和海报等宣传品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57b87593fd10_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在城镇道路、建筑物、构筑物、树木、市政设施上涂写、刻画，擅自悬挂旗帜，擅自张贴广告、墙报、标语和海报等宣传品", .ban⟩
theorem rule_57b87593fd10_21 (e : Evidence) :
    review check_57b87593fd10_21 e = outcome check_57b87593fd10_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_57b87593fd10_21.context = .yes ∧ e.party check_57b87593fd10_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57b87593fd10_21.action = .yes ∧ qualification check_57b87593fd10_21 e = .yes :=
  review_iff check_57b87593fd10_21 e
example : tests check_57b87593fd10_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
