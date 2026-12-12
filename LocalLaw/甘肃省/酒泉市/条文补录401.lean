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

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十条（节选）　起草的法规草案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会、书面征询等形式听取意见。
条件义务
-/
def check_c3732a083d8c_10 : Clause := .duty "起草的法规草案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的" "起草单位" "依法采取听证会、论证会、书面征询等形式听取意见"
theorem rule_c3732a083d8c_10 (f : Key → Fact) :
    evaluate check_c3732a083d8c_10 f = .opposed ↔ Opposed check_c3732a083d8c_10 f :=
  opposed_iff _ _
example : probes check_c3732a083d8c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第二十八条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c3732a083d8c_28 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c3732a083d8c_28 (f : Key → Fact) :
    evaluate check_c3732a083d8c_28 f = .opposed ↔ Opposed check_c3732a083d8c_28 f :=
  opposed_iff _ _
example : probes check_c3732a083d8c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十四条（节选）　对有关的专门委员会提出的重要意见没有采纳的，应当向其反馈。
条件义务
-/
def check_c3732a083d8c_34 : Clause := .duty "对有关的专门委员会提出的重要意见没有采纳的" "" "向其反馈"
theorem rule_c3732a083d8c_34 (f : Key → Fact) :
    evaluate check_c3732a083d8c_34 f = .opposed ↔ Opposed check_c3732a083d8c_34 f :=
  opposed_iff _ _
example : probes check_c3732a083d8c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第十八条（节选）　业主委员会委员资格终止的，应当及时移交档案资料、印章及其他业主共有财物等。
条件义务
-/
def check_a0ee6a018fa7_18 : Clause := .duty "业主委员会委员资格终止的" "" "及时移交档案资料、印章及其他业主共有财物等"
theorem rule_a0ee6a018fa7_18 (f : Key → Fact) :
    evaluate check_a0ee6a018fa7_18 f = .opposed ↔ Opposed check_a0ee6a018fa7_18 f :=
  opposed_iff _ _
example : probes check_a0ee6a018fa7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第二十条（节选）　物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_a0ee6a018fa7_20 : Clause := .duty "物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_a0ee6a018fa7_20 (f : Key → Fact) :
    evaluate check_a0ee6a018fa7_20 f = .opposed ↔ Opposed check_a0ee6a018fa7_20 f :=
  opposed_iff _ _
example : probes check_a0ee6a018fa7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第二十八条（节选）　业主对公示内容有异议的，物业服务人应当及时答复。
条件义务
-/
def check_a0ee6a018fa7_28 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "及时答复"
theorem rule_a0ee6a018fa7_28 (f : Key → Fact) :
    evaluate check_a0ee6a018fa7_28 f = .opposed ↔ Opposed check_a0ee6a018fa7_28 f :=
  opposed_iff _ _
example : probes check_a0ee6a018fa7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第二十三条（节选）　市、县（市、区）林业和草原主管部门应当加强农田防护林有害生物监测、检疫和防治工作，并指导防护林管护主体做好防治工作。
并列义务
-/
def check_e13c6e9a5fe4_23 : Clause := .both "市、县（市、区）林业和草原主管部门" "加强农田防护林有害生物监测、检疫和防治工作" "指导防护林管护主体做好防治工作"
theorem rule_e13c6e9a5fe4_23 (f : Key → Fact) :
    evaluate check_e13c6e9a5fe4_23 f = .opposed ↔ Opposed check_e13c6e9a5fe4_23 f :=
  opposed_iff _ _
example : probes check_e13c6e9a5fe4_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第八条（节选）　工程施工产生的建筑垃圾需要向施工地外排放、运输、消纳的，应当向项目所在地住房和城乡建设主管部门申请建筑垃圾处置许可。
条件义务
-/
def check_331d1c6e4aec_8 : Clause := .duty "工程施工产生的建筑垃圾需要向施工地外排放、运输、消纳的" "" "向项目所在地住房和城乡建设主管部门申请建筑垃圾处置许可"
theorem rule_331d1c6e4aec_8 (f : Key → Fact) :
    evaluate check_331d1c6e4aec_8 f = .opposed ↔ Opposed check_331d1c6e4aec_8 f :=
  opposed_iff _ _
example : probes check_331d1c6e4aec_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第二十一条（节选）　养护管理责任人委托管理的，应当在委托协议中约定养护管理责任。
条件义务
-/
def check_bd3a2edd12a5_21 : Clause := .duty "养护管理责任人委托管理的" "" "在委托协议中约定养护管理责任"
theorem rule_bd3a2edd12a5_21 (f : Key → Fact) :
    evaluate check_bd3a2edd12a5_21 f = .opposed ↔ Opposed check_bd3a2edd12a5_21 f :=
  opposed_iff _ _
example : probes check_bd3a2edd12a5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第三十四条（节选）　因抢救伤员变动现场的，应当标明位置。
条件义务
-/
def check_dd769864939c_34 : Clause := .duty "因抢救伤员变动现场的" "" "标明位置"
theorem rule_dd769864939c_34 (f : Key → Fact) :
    evaluate check_dd769864939c_34 f = .opposed ↔ Opposed check_dd769864939c_34 f :=
  opposed_iff _ _
example : probes check_dd769864939c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
