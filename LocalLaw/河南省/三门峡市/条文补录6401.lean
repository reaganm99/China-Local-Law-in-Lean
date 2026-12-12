import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十三条（节选）　支持养老服务机构利用自身设施、服务资源和服务队伍向居家社区养老服务延伸，为符合条件的家庭设立家庭养老床位，提供个性化、规范化、专业化的养老服务。
单项政策用词核对
-/
def check_5af196fa6a08_23 : Rule :=
  ⟨"", "养老服务机构利用自身设施、服务资源和服务队伍向居家社区养老服务延伸，为符合条件的家庭设立家庭养老床位，提供个性化、规范化、专业化的养老服务", .support, none⟩
theorem rule_5af196fa6a08_23 (e : Evidence) (t : Term) :
    review check_5af196fa6a08_23 e t = .stated ↔
    e.applies check_5af196fa6a08_23 = .yes ∧ e.matchesTopic check_5af196fa6a08_23 = .yes ∧
    (t = check_5af196fa6a08_23.main ∨ check_5af196fa6a08_23.paired = some t) :=
  stated_iff check_5af196fa6a08_23 e t
example : tests check_5af196fa6a08_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十五条（节选）　鼓励露天矿山在具备条件的前提下变更为非露天方式开采，减少对山体生态环境和植被的影响。
单项政策用词核对
-/
def check_1f33dbecf7bf_25 : Rule :=
  ⟨"", "露天矿山在具备条件的前提下变更为非露天方式开采，减少对山体生态环境和植被的影响", .encourage, none⟩
theorem rule_1f33dbecf7bf_25 (e : Evidence) (t : Term) :
    review check_1f33dbecf7bf_25 e t = .stated ↔
    e.applies check_1f33dbecf7bf_25 = .yes ∧ e.matchesTopic check_1f33dbecf7bf_25 = .yes ∧
    (t = check_1f33dbecf7bf_25.main ∨ check_1f33dbecf7bf_25.paired = some t) :=
  stated_iff check_1f33dbecf7bf_25 e t
example : tests check_1f33dbecf7bf_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第十八条（节选）　倡导节地生态安葬，追思悼念从简；
单项政策用词核对
-/
def check_dfe6c882ef56_18 : Rule :=
  ⟨"", "节地生态安葬，追思悼念从简", .advocate, none⟩
theorem rule_dfe6c882ef56_18 (e : Evidence) (t : Term) :
    review check_dfe6c882ef56_18 e t = .stated ↔
    e.applies check_dfe6c882ef56_18 = .yes ∧ e.matchesTopic check_dfe6c882ef56_18 = .yes ∧
    (t = check_dfe6c882ef56_18.main ∨ check_dfe6c882ef56_18.paired = some t) :=
  stated_iff check_dfe6c882ef56_18 e t
example : tests check_dfe6c882ef56_18 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
