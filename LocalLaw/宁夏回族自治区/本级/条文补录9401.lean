import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十条（节选）　代表向大会提出的对各方面工作的建议、批评和意见，按照《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》的有关规定办理。
按明文援引核对办理
-/
def check_86c365e18969_30 : Rule :=
  ⟨"代表向大会提出的对各方面工作的建议、批评和意见，", "按照", "《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》的有关规定", "办理", .direct⟩
theorem rule_86c365e18969_30 (e : Evidence) :
    review check_86c365e18969_30 e = success check_86c365e18969_30.mode ↔
    e.scope check_86c365e18969_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_86c365e18969_30.authority = .yes ∧ e.version check_86c365e18969_30.authority = .yes ∧
    route check_86c365e18969_30 e = .yes ∧ e.performed check_86c365e18969_30.act = .yes ∧
    e.conformity check_86c365e18969_30.authority check_86c365e18969_30.act = .yes :=
  success_iff check_86c365e18969_30 e
example : tests check_86c365e18969_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十八条（节选）　自治区国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_86c365e18969_38 : Rule :=
  ⟨"自治区国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_86c365e18969_38 (e : Evidence) :
    review check_86c365e18969_38 e = success check_86c365e18969_38.mode ↔
    e.scope check_86c365e18969_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_86c365e18969_38.authority = .yes ∧ e.version check_86c365e18969_38.authority = .yes ∧
    route check_86c365e18969_38 e = .yes ∧ e.performed check_86c365e18969_38.act = .yes ∧
    e.conformity check_86c365e18969_38.authority check_86c365e18969_38.act = .yes :=
  success_iff check_86c365e18969_38 e
example : tests check_86c365e18969_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
