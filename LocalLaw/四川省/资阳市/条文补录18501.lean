import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五十七条（节选）　有关单位和个人在优化营商环境探索创新中出现偏差失误或者未能达到预期目标，但未违反法律、法规的强制性规定，符合国家、四川省、资阳市改革发展方向，且勤勉尽责、未谋取私利的，可以予以免除责任或者减轻责任。
按条内指引核对完整前件与可选分支
-/
def check_e2b28ad575cd_57 : Rule :=
  ⟨"有关单位和个人在优化营商环境探索创新中出现偏差失误或者未能达到预期目标，但未违反法律、法规的强制性规定，符合国家、四川省、资阳市改革发展方向，且勤勉尽责、未谋取私利的", "可以予以免除责任或者减轻责任", .option⟩
theorem rule_e2b28ad575cd_57 (e : Evidence) :
    applyRule check_e2b28ad575cd_57 e = result check_e2b28ad575cd_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2b28ad575cd_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2b28ad575cd_57.response = .yes :=
  triggered_iff check_e2b28ad575cd_57 e
example : tests check_e2b28ad575cd_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
