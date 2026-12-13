import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第四十一条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_b6a7b4277352_41 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_b6a7b4277352_41 (e : Evidence) :
    review check_b6a7b4277352_41 e = success check_b6a7b4277352_41.mode ↔
    e.scope check_b6a7b4277352_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b6a7b4277352_41.authority = .yes ∧ e.version check_b6a7b4277352_41.authority = .yes ∧
    route check_b6a7b4277352_41 e = .yes ∧ e.performed check_b6a7b4277352_41.act = .yes ∧
    e.conformity check_b6a7b4277352_41.authority check_b6a7b4277352_41.act = .yes :=
  success_iff check_b6a7b4277352_41 e
example : tests check_b6a7b4277352_41 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十八条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，按照本条例第四十六条的规定办理。
按明文援引核对办理
-/
def check_832ca0ef4d41_48 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "按照", "本条例第四十六条的规定", "办理", .direct⟩
theorem rule_832ca0ef4d41_48 (e : Evidence) :
    review check_832ca0ef4d41_48 e = success check_832ca0ef4d41_48.mode ↔
    e.scope check_832ca0ef4d41_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_832ca0ef4d41_48.authority = .yes ∧ e.version check_832ca0ef4d41_48.authority = .yes ∧
    route check_832ca0ef4d41_48 e = .yes ∧ e.performed check_832ca0ef4d41_48.act = .yes ∧
    e.conformity check_832ca0ef4d41_48.authority check_832ca0ef4d41_48.act = .yes :=
  success_iff check_832ca0ef4d41_48 e
example : tests check_832ca0ef4d41_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
