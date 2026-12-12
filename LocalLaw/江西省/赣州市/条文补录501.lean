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

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第二十六条（节选）　赣南客家围屋所有人、使用人或者管理人对赣南客家围屋进行维护修缮时，县级人民政府文物主管部门应当提供信息和技术指导。
阶段义务
-/
def check_c6344acd3aa4_26 : Clause := .duty "赣南客家围屋所有人、使用人或者管理人对赣南客家围屋进行维护修缮时" "县级人民政府文物主管部门" "提供信息和技术指导"
theorem rule_c6344acd3aa4_26 (f : Key → Fact) :
    evaluate check_c6344acd3aa4_26 f = .opposed ↔ Opposed check_c6344acd3aa4_26 f :=
  opposed_iff _ _
example : probes check_c6344acd3aa4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第二十一条（节选）　城市道路及其附属设施竣工验收合格后，建设单位应当在三个月内办理移交手续。
阶段义务
-/
def check_cbe634df6daf_21 : Clause := .duty "城市道路及其附属设施竣工验收合格后" "建设单位" "在三个月内办理移交手续"
theorem rule_cbe634df6daf_21 (f : Key → Fact) :
    evaluate check_cbe634df6daf_21 f = .opposed ↔ Opposed check_cbe634df6daf_21 f :=
  opposed_iff _ _
example : probes check_cbe634df6daf_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第二十三条（节选）　未经城市管理主管部门同意，不得在景观亮化中使用强力探照灯和大功率泛光灯等灯具。
批准或同意等前提
-/
def check_cbe634df6daf_23 : Clause := .ban "未经城市管理主管部门同意" "" "在景观亮化中使用强力探照灯和大功率泛光灯等灯具"
theorem rule_cbe634df6daf_23 (f : Key → Fact) :
    evaluate check_cbe634df6daf_23 f = .opposed ↔ Opposed check_cbe634df6daf_23 f :=
  opposed_iff _ _
example : probes check_cbe634df6daf_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十五条（节选）　携犬外出时，应当避让行人。
阶段义务
-/
def check_cbe634df6daf_35 : Clause := .duty "携犬外出时" "" "避让行人"
theorem rule_cbe634df6daf_35 (f : Key → Fact) :
    evaluate check_cbe634df6daf_35 f = .opposed ↔ Opposed check_cbe634df6daf_35 f :=
  opposed_iff _ _
example : probes check_cbe634df6daf_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第十条（节选）　实施绿化、养护、清扫、洒水、设施设备维护等道路作业时，应当避开交通流量高峰期。
阶段义务
-/
def check_ea365291c51e_10 : Clause := .duty "实施绿化、养护、清扫、洒水、设施设备维护等道路作业时" "" "避开交通流量高峰期"
theorem rule_ea365291c51e_10 (f : Key → Fact) :
    evaluate check_ea365291c51e_10 f = .opposed ↔ Opposed check_ea365291c51e_10 f :=
  opposed_iff _ _
example : probes check_ea365291c51e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十七条（节选）　有关单位、组织收到当事人调解纠纷申请后，应当按照首问首办责任制及时予以处理。
阶段义务
-/
def check_12aaa2da370d_37 : Clause := .duty "有关单位、组织收到当事人调解纠纷申请后" "" "按照首问首办责任制及时予以处理"
theorem rule_12aaa2da370d_37 (f : Key → Fact) :
    evaluate check_12aaa2da370d_37 f = .opposed ↔ Opposed check_12aaa2da370d_37 f :=
  opposed_iff _ _
example : probes check_12aaa2da370d_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十一条（节选）　编制立法规划项目库和年度立法计划时，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_b2672f70f034_11 : Clause := .duty "编制立法规划项目库和年度立法计划时" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_b2672f70f034_11 (f : Key → Fact) :
    evaluate check_b2672f70f034_11 f = .opposed ↔ Opposed check_b2672f70f034_11 f :=
  opposed_iff _ _
example : probes check_b2672f70f034_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十九条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_b2672f70f034_39 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_b2672f70f034_39 (f : Key → Fact) :
    evaluate check_b2672f70f034_39 f = .opposed ↔ Opposed check_b2672f70f034_39 f :=
  opposed_iff _ _
example : probes check_b2672f70f034_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十五条（节选）　市、县级人民政府在每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当将饮用水水源保护状况列为报告事项。
阶段义务
-/
def check_a65a7667c67c_25 : Clause := .duty "市、县级人民政府在每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时" "" "将饮用水水源保护状况列为报告事项"
theorem rule_a65a7667c67c_25 (f : Key → Fact) :
    evaluate check_a65a7667c67c_25 f = .opposed ↔ Opposed check_a65a7667c67c_25 f :=
  opposed_iff _ _
example : probes check_a65a7667c67c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十九条（节选）　供水主管部门接到报告后，应当通报生态环境、水行政、卫生健康等主管部门。
阶段义务
-/
def check_a65a7667c67c_29 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、水行政、卫生健康等主管部门"
theorem rule_a65a7667c67c_29 (f : Key → Fact) :
    evaluate check_a65a7667c67c_29 f = .opposed ↔ Opposed check_a65a7667c67c_29 f :=
  opposed_iff _ _
example : probes check_a65a7667c67c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
