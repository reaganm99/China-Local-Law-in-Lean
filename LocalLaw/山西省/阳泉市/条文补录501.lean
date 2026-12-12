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

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十二条（节选）　法规案在提请市人民代表大会或者其常务委员会审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_88a1a68cbcbc_22 : Clause := .duty "法规案在提请市人民代表大会或者其常务委员会审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_88a1a68cbcbc_22 (f : Key → Fact) :
    evaluate check_88a1a68cbcbc_22 f = .opposed ↔ Opposed check_88a1a68cbcbc_22 f :=
  opposed_iff _ _
example : probes check_88a1a68cbcbc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第二十条（节选）　城市供水单位组织抢修时，相关单位和人员应当给予配合。
阶段义务
-/
def check_f00cbfab531b_20 : Clause := .duty "城市供水单位组织抢修时" "相关单位和人员" "给予配合"
theorem rule_f00cbfab531b_20 (f : Key → Fact) :
    evaluate check_f00cbfab531b_20 f = .opposed ↔ Opposed check_f00cbfab531b_20 f :=
  opposed_iff _ _
example : probes check_f00cbfab531b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第二十六条（节选）　组织验收时，应当通知住房和城乡建设、卫生健康行政主管部门和城市公共供水单位参加。
阶段义务
-/
def check_f00cbfab531b_26 : Clause := .duty "组织验收时" "" "通知住房和城乡建设、卫生健康行政主管部门和城市公共供水单位参加"
theorem rule_f00cbfab531b_26 (f : Key → Fact) :
    evaluate check_f00cbfab531b_26 f = .opposed ↔ Opposed check_f00cbfab531b_26 f :=
  opposed_iff _ _
example : probes check_f00cbfab531b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第十六条（节选）　居住区工程建设项目配套绿化工程竣工验收合格后，建设单位应当在显著位置设置永久公示绿地平面图。
阶段义务
-/
def check_6b9dbf899700_16 : Clause := .duty "居住区工程建设项目配套绿化工程竣工验收合格后" "建设单位" "在显著位置设置永久公示绿地平面图"
theorem rule_6b9dbf899700_16 (f : Key → Fact) :
    evaluate check_6b9dbf899700_16 f = .opposed ↔ Opposed check_6b9dbf899700_16 f :=
  opposed_iff _ _
example : probes check_6b9dbf899700_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第三十六条（节选）　新建、扩建、改建城市基础设施时，应当避让树木。
阶段义务
-/
def check_6b9dbf899700_36 : Clause := .duty "新建、扩建、改建城市基础设施时" "" "避让树木"
theorem rule_6b9dbf899700_36 (f : Key → Fact) :
    evaluate check_6b9dbf899700_36 f = .opposed ↔ Opposed check_6b9dbf899700_36 f :=
  opposed_iff _ _
example : probes check_6b9dbf899700_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第五条（节选）　市、县（区）公安机关交通管理部门在核发机动车安全技术检验合格标志时，应当对机动车污染物排放标准、环保检验等情况进行审核。
阶段义务
-/
def check_206f65518703_5 : Clause := .duty "市、县（区）公安机关交通管理部门在核发机动车安全技术检验合格标志时" "" "对机动车污染物排放标准、环保检验等情况进行审核"
theorem rule_206f65518703_5 (f : Key → Fact) :
    evaluate check_206f65518703_5 f = .opposed ↔ Opposed check_206f65518703_5 f :=
  opposed_iff _ _
example : probes check_206f65518703_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第四条（节选）　每年四月全省爱国卫生活动月期间，爱国卫生运动委员会应当集中组织开展全市爱国卫生活动。
阶段义务
-/
def check_3ae52e018cc5_4 : Clause := .duty "每年四月全省爱国卫生活动月期间" "爱国卫生运动委员会" "集中组织开展全市爱国卫生活动"
theorem rule_3ae52e018cc5_4 (f : Key → Fact) :
    evaluate check_3ae52e018cc5_4 f = .opposed ↔ Opposed check_3ae52e018cc5_4 f :=
  opposed_iff _ _
example : probes check_3ae52e018cc5_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十八条（节选）　爱国卫生监督员在履行职责时，应当出示相关证件。
阶段义务
-/
def check_3ae52e018cc5_28 : Clause := .duty "爱国卫生监督员在履行职责时" "" "出示相关证件"
theorem rule_3ae52e018cc5_28 (f : Key → Fact) :
    evaluate check_3ae52e018cc5_28 f = .opposed ↔ Opposed check_3ae52e018cc5_28 f :=
  opposed_iff _ _
example : probes check_3ae52e018cc5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第三十二条（节选）　新的物业服务人接管前，原物业服务人应当继续处理物业服务事项。
阶段义务
-/
def check_464a96bedbd1_32 : Clause := .duty "新的物业服务人接管前" "原物业服务人" "继续处理物业服务事项"
theorem rule_464a96bedbd1_32 (f : Key → Fact) :
    evaluate check_464a96bedbd1_32 f = .opposed ↔ Opposed check_464a96bedbd1_32 f :=
  opposed_iff _ _
example : probes check_464a96bedbd1_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第十三条（节选）　新安装的电梯在交付使用前，建设单位应当完成电梯轿厢和井道公共移动通信信号覆盖。
阶段义务
-/
def check_5b0652b90ba5_13 : Clause := .duty "新安装的电梯在交付使用前" "建设单位" "完成电梯轿厢和井道公共移动通信信号覆盖"
theorem rule_5b0652b90ba5_13 (f : Key → Fact) :
    evaluate check_5b0652b90ba5_13 f = .opposed ↔ Opposed check_5b0652b90ba5_13 f :=
  opposed_iff _ _
example : probes check_5b0652b90ba5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第十四条（节选）　电梯安装、改造、修理完成并经监督检验合格后，电梯施工单位应当将电梯钥匙以及技术资料移交给电梯使用单位。
阶段义务
-/
def check_5b0652b90ba5_14 : Clause := .duty "电梯安装、改造、修理完成并经监督检验合格后" "电梯施工单位" "将电梯钥匙以及技术资料移交给电梯使用单位"
theorem rule_5b0652b90ba5_14 (f : Key → Fact) :
    evaluate check_5b0652b90ba5_14 f = .opposed ↔ Opposed check_5b0652b90ba5_14 f :=
  opposed_iff _ _
example : probes check_5b0652b90ba5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第十条（节选）　办理机动车转移、注销登记时，机动车所有人应当将其涉及的交通事故和道路交通安全违法行为处理完毕。
阶段义务
-/
def check_aaa2613985c0_10 : Clause := .duty "办理机动车转移、注销登记时" "机动车所有人" "将其涉及的交通事故和道路交通安全违法行为处理完毕"
theorem rule_aaa2613985c0_10 (f : Key → Fact) :
    evaluate check_aaa2613985c0_10 f = .opposed ↔ Opposed check_aaa2613985c0_10 f :=
  opposed_iff _ _
example : probes check_aaa2613985c0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十条（节选）　既有建筑围护结构进行节能改造时，应当同步进行供热分户控制、分户计量改造。
阶段义务
-/
def check_574e8e95fe28_10 : Clause := .duty "既有建筑围护结构进行节能改造时" "" "同步进行供热分户控制、分户计量改造"
theorem rule_574e8e95fe28_10 (f : Key → Fact) :
    evaluate check_574e8e95fe28_10 f = .opposed ↔ Opposed check_574e8e95fe28_10 f :=
  opposed_iff _ _
example : probes check_574e8e95fe28_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第九条（节选）　任何单位或者个人发现或者怀疑犬只患有内脏利什曼病时，应当立即向所在地村（居）民委员会、农业农村部门或者公安机关报告。
阶段义务
-/
def check_1ee0c16b754a_9 : Clause := .duty "任何单位或者个人发现或者怀疑犬只患有内脏利什曼病时" "" "立即向所在地村（居）民委员会、农业农村部门或者公安机关报告"
theorem rule_1ee0c16b754a_9 (f : Key → Fact) :
    evaluate check_1ee0c16b754a_9 f = .opposed ↔ Opposed check_1ee0c16b754a_9 f :=
  opposed_iff _ _
example : probes check_1ee0c16b754a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第十三条（节选）　在黑热病疫情发生、流行期间，任何单位或者个人不得阻拦或者妨害依法执行处理疫情任务的车辆和人员。
阶段禁止
-/
def check_1ee0c16b754a_13 : Clause := .ban "在黑热病疫情发生、流行期间" "任何单位或者个人" "阻拦或者妨害依法执行处理疫情任务的车辆和人员"
theorem rule_1ee0c16b754a_13 (f : Key → Fact) :
    evaluate check_1ee0c16b754a_13 f = .opposed ↔ Opposed check_1ee0c16b754a_13 f :=
  opposed_iff _ _
example : probes check_1ee0c16b754a_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
