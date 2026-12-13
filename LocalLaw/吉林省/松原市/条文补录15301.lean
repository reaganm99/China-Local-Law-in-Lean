import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十八条（节选）　市、县（市、区）人民政府、乡（镇）人民政府应当采取综合防治措施，改善卫生环境，消除老鼠、苍蝇蚊子、蟑螂等病媒生物及其孽生条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ba7285563b9_38 : Rule :=
  ⟨"市、县（市、区）人民政府、乡（镇）人民政府", "市、县（市、区）人民政府、乡（镇）人民政府", "", "采取综合防治措施，改善卫生环境，消除老鼠、苍蝇蚊子、蟑螂等病媒生物及其孽生条件", .duty⟩
theorem rule_9ba7285563b9_38 (e : Evidence) :
    review check_9ba7285563b9_38 e = outcome check_9ba7285563b9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ba7285563b9_38.context = .yes ∧ e.party check_9ba7285563b9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ba7285563b9_38.action = .yes ∧ qualification check_9ba7285563b9_38 e = .yes :=
  review_iff check_9ba7285563b9_38 e
example : tests check_9ba7285563b9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十四条（节选）　具有应急避险功能的公园和广场，应当根据灾害类型以及承担的主要功能，建设应急避护场所和设施，并设置显著的指示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eabaa9c45c24_14 : Rule :=
  ⟨"具有应急避险功能的公园和广场，", "本分句依上下文确定的适用主体", "", "根据灾害类型以及承担的主要功能，建设应急避护场所和设施，并设置显著的指示标志", .duty⟩
theorem rule_eabaa9c45c24_14 (e : Evidence) :
    review check_eabaa9c45c24_14 e = outcome check_eabaa9c45c24_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_eabaa9c45c24_14.context = .yes ∧ e.party check_eabaa9c45c24_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eabaa9c45c24_14.action = .yes ∧ qualification check_eabaa9c45c24_14 e = .yes :=
  review_iff check_eabaa9c45c24_14 e
example : tests check_eabaa9c45c24_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十九条（节选）　市、县（市、区）人民政府应当根据当地老鼠、苍蝇、蚊子、蟑螂等病媒生物活动规律和预防控制工作的需要，采取综合防治措施，组织开展病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3af22f897c6_19 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "根据当地老鼠、苍蝇、蚊子、蟑螂等病媒生物活动规律和预防控制工作的需要，采取综合防治措施，组织开展病媒生物预防控制工作", .duty⟩
theorem rule_a3af22f897c6_19 (e : Evidence) :
    review check_a3af22f897c6_19 e = outcome check_a3af22f897c6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3af22f897c6_19.context = .yes ∧ e.party check_a3af22f897c6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3af22f897c6_19.action = .yes ∧ qualification check_a3af22f897c6_19 e = .yes :=
  review_iff check_a3af22f897c6_19 e
example : tests check_a3af22f897c6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第四十条（节选）　市、县（市、区）人民政府林业行政主管部门应当对饮用水水源保护区内的林业、花卉苗木等农药化肥施用情况进行监督管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b01c60b5529a_40 : Rule :=
  ⟨"市、县（市、区）人民政府林业行政主管部门", "市、县（市、区）人民政府林业行政主管部门", "", "对饮用水水源保护区内的林业、花卉苗木等农药化肥施用情况进行监督管理", .duty⟩
theorem rule_b01c60b5529a_40 (e : Evidence) :
    review check_b01c60b5529a_40 e = outcome check_b01c60b5529a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b01c60b5529a_40.context = .yes ∧ e.party check_b01c60b5529a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b01c60b5529a_40.action = .yes ∧ qualification check_b01c60b5529a_40 e = .yes :=
  review_iff check_b01c60b5529a_40 e
example : tests check_b01c60b5529a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
