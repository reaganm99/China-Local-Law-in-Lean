import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第五条（节选）　在汛期，乡(镇)人民政府和企事业单位可以根据防汛抗洪工作的需要，设立临时防汛指挥机构，负责有关防汛抗洪抢险救灾等工作，并接受上级防汛指挥机构的领导。
整句前提与选择办理
-/
def check_ccf0a55f88fc_5 : Rule :=
  ⟨"在汛期", "乡(镇)人民政府和企事业单位", "", "根据防汛抗洪工作的需要，设立临时防汛指挥机构，负责有关防汛抗洪抢险救灾等工作，并接受上级防汛指挥机构的领导", .choice⟩
theorem rule_ccf0a55f88fc_5 (e : Evidence) :
    review check_ccf0a55f88fc_5 e = outcome check_ccf0a55f88fc_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf0a55f88fc_5.context = .yes ∧ e.party check_ccf0a55f88fc_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf0a55f88fc_5.action = .yes ∧ qualification check_ccf0a55f88fc_5 e = .yes :=
  review_iff check_ccf0a55f88fc_5 e
example : tests check_ccf0a55f88fc_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十四条（节选）　编制防震减灾规划，应当对地震重点监视防御区的地震监测台网建设、震情跟踪、地震灾害预防措施、地震应急准备、防震减灾知识宣传教育、地震安全社区建设、中小学校舍安全工程、农牧区民居、农牧区基础设施地震安全工程建设等事宜做出具体安排。
同一事项的主体范围与履行义务
-/
def check_c8a4fd7ea7a5_14 : Rule :=
  ⟨"编制防震减灾规划", "依原条核实的行为主体或事项", "", "对地震重点监视防御区的地震监测台网建设、震情跟踪、地震灾害预防措施、地震应急准备、防震减灾知识宣传教育、地震安全社区建设、中小学校舍安全工程、农牧区民居、农牧区基础设施地震安全工程建设等事宜做出具体安排", .duty⟩
theorem rule_c8a4fd7ea7a5_14 (e : Evidence) :
    review check_c8a4fd7ea7a5_14 e = outcome check_c8a4fd7ea7a5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8a4fd7ea7a5_14.context = .yes ∧ e.party check_c8a4fd7ea7a5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8a4fd7ea7a5_14.action = .yes ∧ qualification check_c8a4fd7ea7a5_14 e = .yes :=
  review_iff check_c8a4fd7ea7a5_14 e
example : tests check_c8a4fd7ea7a5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
