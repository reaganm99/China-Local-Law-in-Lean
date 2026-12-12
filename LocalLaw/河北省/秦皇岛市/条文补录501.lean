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

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十三条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_cc8a510eee99_43 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_cc8a510eee99_43 (f : Key → Fact) :
    evaluate check_cc8a510eee99_43 f = .opposed ↔ Opposed check_cc8a510eee99_43 f :=
  opposed_iff _ _
example : probes check_cc8a510eee99_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十四条（节选）　旅行社在旅游行程开始前，应当在全国旅游监管服务平台完整、准确填报旅游团队、导游、旅游车辆等信息。
阶段义务
-/
def check_c815a808ddc9_14 : Clause := .duty "旅行社在旅游行程开始前" "" "在全国旅游监管服务平台完整、准确填报旅游团队、导游、旅游车辆等信息"
theorem rule_c815a808ddc9_14 (f : Key → Fact) :
    evaluate check_c815a808ddc9_14 f = .opposed ↔ Opposed check_c815a808ddc9_14 f :=
  opposed_iff _ _
example : probes check_c815a808ddc9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第二十九条（节选）　沿海防护林发生暴发性、危险性等重大有害生物灾害时，当地人民政府应当及时组织除治。
阶段义务
-/
def check_ca4279ab4aa8_29 : Clause := .duty "沿海防护林发生暴发性、危险性等重大有害生物灾害时" "当地人民政府" "及时组织除治"
theorem rule_ca4279ab4aa8_29 (f : Key → Fact) :
    evaluate check_ca4279ab4aa8_29 f = .opposed ↔ Opposed check_ca4279ab4aa8_29 f :=
  opposed_iff _ _
example : probes check_ca4279ab4aa8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十七条（节选）　海水浴场首次向公众开放前，海水浴场经营管理单位应当将开放时间、主要经营项目和海水浴场经营管理制度报市和县、区人民政府海水浴场主管部门备案。
阶段义务
-/
def check_89e5066661fc_17 : Clause := .duty "海水浴场首次向公众开放前" "海水浴场经营管理单位" "将开放时间、主要经营项目和海水浴场经营管理制度报市和县、区人民政府海水浴场主管部门备案"
theorem rule_89e5066661fc_17 (f : Key → Fact) :
    evaluate check_89e5066661fc_17 f = .opposed ↔ Opposed check_89e5066661fc_17 f :=
  opposed_iff _ _
example : probes check_89e5066661fc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第二十条（节选）　建设工程验收合格后，建设单位应当将海绵城市设施以及相关资料移交给运营维护责任单位。
阶段义务
-/
def check_0b9e448314bf_20 : Clause := .duty "建设工程验收合格后" "建设单位" "将海绵城市设施以及相关资料移交给运营维护责任单位"
theorem rule_0b9e448314bf_20 (f : Key → Fact) :
    evaluate check_0b9e448314bf_20 f = .opposed ↔ Opposed check_0b9e448314bf_20 f :=
  opposed_iff _ _
example : probes check_0b9e448314bf_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第三十二条（节选）　爱国卫生义务监督员在进行监督时，应当佩戴标志或者出示证件。
阶段义务
-/
def check_56ab34e53f30_32 : Clause := .duty "爱国卫生义务监督员在进行监督时" "" "佩戴标志或者出示证件"
theorem rule_56ab34e53f30_32 (f : Key → Fact) :
    evaluate check_56ab34e53f30_32 f = .opposed ↔ Opposed check_56ab34e53f30_32 f :=
  opposed_iff _ _
example : probes check_56ab34e53f30_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第十八条（节选）　在重大节假日、重要活动期间，应当加强群众护线工作。
阶段义务
-/
def check_c52397c7c526_18 : Clause := .duty "在重大节假日、重要活动期间" "" "加强群众护线工作"
theorem rule_c52397c7c526_18 (f : Key → Fact) :
    evaluate check_c52397c7c526_18 f = .opposed ↔ Opposed check_c52397c7c526_18 f :=
  opposed_iff _ _
example : probes check_c52397c7c526_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十二条（节选）　电力设施建设项目规划确定后，电力行政主管部门应当对依法划定的电力线路保护区进行公告。
阶段义务
-/
def check_c52397c7c526_22 : Clause := .duty "电力设施建设项目规划确定后" "电力行政主管部门" "对依法划定的电力线路保护区进行公告"
theorem rule_c52397c7c526_22 (f : Key → Fact) :
    evaluate check_c52397c7c526_22 f = .opposed ↔ Opposed check_c52397c7c526_22 f :=
  opposed_iff _ _
example : probes check_c52397c7c526_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十三条（节选）　当长城发生突发性险情时，应当采取可逆性的临时抢险加固措施。
阶段义务
-/
def check_c9e49466a76d_13 : Clause := .duty "当长城发生突发性险情时" "" "采取可逆性的临时抢险加固措施"
theorem rule_c9e49466a76d_13 (f : Key → Fact) :
    evaluate check_c9e49466a76d_13 f = .opposed ↔ Opposed check_c9e49466a76d_13 f :=
  opposed_iff _ _
example : probes check_c9e49466a76d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十七条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等主管部门。
阶段义务
-/
def check_52659eff2075_27 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等主管部门"
theorem rule_52659eff2075_27 (f : Key → Fact) :
    evaluate check_52659eff2075_27 f = .opposed ↔ Opposed check_52659eff2075_27 f :=
  opposed_iff _ _
example : probes check_52659eff2075_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
