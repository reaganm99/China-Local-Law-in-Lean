import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第三十条（节选）　有关机关在审批保护区内休闲渔业经营活动时，应当征求保护区管理机构意见。
阶段义务
-/
def check_8ea69aa23dd1_30 : Clause := .duty "有关机关在审批保护区内休闲渔业经营活动时" "" "征求保护区管理机构意见"
theorem rule_8ea69aa23dd1_30 (f : Key → Fact) :
    evaluate check_8ea69aa23dd1_30 f = .opposed ↔ Opposed check_8ea69aa23dd1_30 f :=
  opposed_iff _ _
example : probes check_8ea69aa23dd1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第二十一条（节选）　城市绿化建设工程竣工后，有关质量安全监督机构应当按照规定对符合竣工验收要求的城市绿化建设工程出具质量监督报告。
阶段义务
-/
def check_c4dc3e24eb88_21 : Clause := .duty "城市绿化建设工程竣工后" "有关质量安全监督机构" "按照规定对符合竣工验收要求的城市绿化建设工程出具质量监督报告"
theorem rule_c4dc3e24eb88_21 (f : Key → Fact) :
    evaluate check_c4dc3e24eb88_21 f = .opposed ↔ Opposed check_c4dc3e24eb88_21 f :=
  opposed_iff _ _
example : probes check_c4dc3e24eb88_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第十五条（节选）　未经许可，任何单位和个人不得设置大型户外广告设施。
批准或同意等前提
-/
def check_ac2e5769b9c7_15 : Clause := .ban "未经许可" "任何单位和个人" "设置大型户外广告设施"
theorem rule_ac2e5769b9c7_15 (f : Key → Fact) :
    evaluate check_ac2e5769b9c7_15 f = .opposed ↔ Opposed check_ac2e5769b9c7_15 f :=
  opposed_iff _ _
example : probes check_ac2e5769b9c7_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第五十四条（节选）　未经业主委员会或者相关业主同意，供水、供电、供气、供热、通信、有线电视等专业单位不得占用物业管理区域内共用部位、共用场所擅自增设相关设施设备。
批准或同意等前提
-/
def check_74c4a0b62f43_54 : Clause := .ban "未经业主委员会或者相关业主同意" "供水、供电、供气、供热、通信、有线电视等专业单位" "占用物业管理区域内共用部位、共用场所擅自增设相关设施设备"
theorem rule_74c4a0b62f43_54 (f : Key → Fact) :
    evaluate check_74c4a0b62f43_54 f = .opposed ↔ Opposed check_74c4a0b62f43_54 f :=
  opposed_iff _ _
example : probes check_74c4a0b62f43_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第十五条（节选）　城市管理部门在接到瓶装燃气经营者的报告后，应当及时核查、依法处理。
阶段义务
-/
def check_d280b65c46e7_15 : Clause := .duty "城市管理部门在接到瓶装燃气经营者的报告后" "" "及时核查、依法处理"
theorem rule_d280b65c46e7_15 (f : Key → Fact) :
    evaluate check_d280b65c46e7_15 f = .opposed ↔ Opposed check_d280b65c46e7_15 f :=
  opposed_iff _ _
example : probes check_d280b65c46e7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第十七条（节选）　全装修住宅在竣工验收前，建设单位应当委托电梯检验机构对电梯进行检验。
阶段义务
-/
def check_c08b5b96b71b_17 : Clause := .duty "全装修住宅在竣工验收前" "建设单位" "委托电梯检验机构对电梯进行检验"
theorem rule_c08b5b96b71b_17 (f : Key → Fact) :
    evaluate check_c08b5b96b71b_17 f = .opposed ↔ Opposed check_c08b5b96b71b_17 f :=
  opposed_iff _ _
example : probes check_c08b5b96b71b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门在制定与科技有关的产业发展政策时，应当征求相关企业、行业协会等意见。
阶段义务
-/
def check_f721f1f9ba54_10 : Clause := .duty "市、县（区）人民政府及其有关部门在制定与科技有关的产业发展政策时" "" "征求相关企业、行业协会等意见"
theorem rule_f721f1f9ba54_10 (f : Key → Fact) :
    evaluate check_f721f1f9ba54_10 f = .opposed ↔ Opposed check_f721f1f9ba54_10 f :=
  opposed_iff _ _
example : probes check_f721f1f9ba54_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
