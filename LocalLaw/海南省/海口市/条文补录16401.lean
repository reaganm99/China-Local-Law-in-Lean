import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第十条（节选）　市人大常委会代表工作机构或者市人民政府办公室对承办单位退回的代表建议、批评和意见，应当在收到之日起七日内确定新的承办单位并重新交办或者转办。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d452c2f4128a_10 : Rule :=
  ⟨"市人大常委会代表工作机构或者市人民政府办公室对承办单位退回的代表建议、批评和意见，", "本分句依上下文确定的适用主体", "", "在收到之日起七日内确定新的承办单位并重新交办或者转办", .duty⟩
theorem rule_d452c2f4128a_10 (e : Evidence) :
    review check_d452c2f4128a_10 e = outcome check_d452c2f4128a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d452c2f4128a_10.context = .yes ∧ e.party check_d452c2f4128a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d452c2f4128a_10.action = .yes ∧ qualification check_d452c2f4128a_10 e = .yes :=
  review_iff check_d452c2f4128a_10 e
example : tests check_d452c2f4128a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第四十条（节选）　综合公园、专类公园内应当开设必要的科普及法规宣传栏，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_91a3e2e534f7_40 : Rule :=
  ⟨"综合公园、专类公园内", "本分句依上下文确定的适用主体", "", "开设必要的科普及法规宣传栏", .duty⟩
theorem rule_91a3e2e534f7_40 (e : Evidence) :
    review check_91a3e2e534f7_40 e = outcome check_91a3e2e534f7_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_91a3e2e534f7_40.context = .yes ∧ e.party check_91a3e2e534f7_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91a3e2e534f7_40.action = .yes ∧ qualification check_91a3e2e534f7_40 e = .yes :=
  review_iff check_91a3e2e534f7_40 e
example : tests check_91a3e2e534f7_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十五条（节选）　禁止砍伐、转让、买卖和擅自移植古树名木及古树后续资源。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d1ddec3364b8_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "砍伐、转让、买卖和擅自移植古树名木及古树后续资源", .ban⟩
theorem rule_d1ddec3364b8_15 (e : Evidence) :
    review check_d1ddec3364b8_15 e = outcome check_d1ddec3364b8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1ddec3364b8_15.context = .yes ∧ e.party check_d1ddec3364b8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1ddec3364b8_15.action = .yes ∧ qualification check_d1ddec3364b8_15 e = .yes :=
  review_iff check_d1ddec3364b8_15 e
example : tests check_d1ddec3364b8_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第二十条（节选）　对城市绿线范围内不符合规划要求的建筑物、构筑物及其他设施，应当责令限期迁出。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_478a8727bc8a_20 : Rule :=
  ⟨"对城市绿线范围内不符合规划要求的建筑物、构筑物及其他设施，", "本分句依上下文确定的适用主体", "", "责令限期迁出", .duty⟩
theorem rule_478a8727bc8a_20 (e : Evidence) :
    review check_478a8727bc8a_20 e = outcome check_478a8727bc8a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_478a8727bc8a_20.context = .yes ∧ e.party check_478a8727bc8a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_478a8727bc8a_20.action = .yes ∧ qualification check_478a8727bc8a_20 e = .yes :=
  review_iff check_478a8727bc8a_20 e
example : tests check_478a8727bc8a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
