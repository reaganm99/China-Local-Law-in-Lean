import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_bbf407120c28_42 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_bbf407120c28_42 (e : Evidence) :
    review check_bbf407120c28_42 e = success check_bbf407120c28_42.mode ↔
    e.scope check_bbf407120c28_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bbf407120c28_42.authority = .yes ∧ e.version check_bbf407120c28_42.authority = .yes ∧
    route check_bbf407120c28_42 e = .yes ∧ e.performed check_bbf407120c28_42.act = .yes ∧
    e.conformity check_bbf407120c28_42.authority check_bbf407120c28_42.act = .yes :=
  success_iff check_bbf407120c28_42 e
example : tests check_bbf407120c28_42 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
