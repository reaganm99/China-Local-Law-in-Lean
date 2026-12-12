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

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第二十三条（节选）　经营性人力资源服务机构从事职业中介活动的，应当依法取得人力资源服务许可证。
条件义务
-/
def check_be873c80843f_23 : Clause := .duty "经营性人力资源服务机构从事职业中介活动的" "" "依法取得人力资源服务许可证"
theorem rule_be873c80843f_23 (f : Key → Fact) :
    evaluate check_be873c80843f_23 f = .opposed ↔ Opposed check_be873c80843f_23 f :=
  opposed_iff _ _
example : probes check_be873c80843f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第三十二条（节选）　用人单位、人力资源服务机构通过互联网提供人力资源服务的，应当遵守国家和自治区有关网络安全、互联网信息服务管理的规定。
条件义务
-/
def check_be873c80843f_32 : Clause := .duty "用人单位、人力资源服务机构通过互联网提供人力资源服务的" "" "遵守国家和自治区有关网络安全、互联网信息服务管理的规定"
theorem rule_be873c80843f_32 (f : Key → Fact) :
    evaluate check_be873c80843f_32 f = .opposed ↔ Opposed check_be873c80843f_32 f :=
  opposed_iff _ _
example : probes check_be873c80843f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十一条（节选）　会议期间难以办理完结的，应当在会后及时办理答复。
条件义务
-/
def check_845ea936d5af_11 : Clause := .duty "会议期间难以办理完结的" "" "在会后及时办理答复"
theorem rule_845ea936d5af_11 (f : Key → Fact) :
    evaluate check_845ea936d5af_11 f = .opposed ↔ Opposed check_845ea936d5af_11 f :=
  opposed_iff _ _
example : probes check_845ea936d5af_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十二条（节选）　自治区人大常委会任免权限范围内的国家机关工作人员调离或退（离）休的，应当提请自治区人大常委会免职。
条件义务
-/
def check_6075cdd2f89f_12 : Clause := .duty "自治区人大常委会任免权限范围内的国家机关工作人员调离或退（离）休的" "" "提请自治区人大常委会免职"
theorem rule_6075cdd2f89f_12 (f : Key → Fact) :
    evaluate check_6075cdd2f89f_12 f = .opposed ↔ Opposed check_6075cdd2f89f_12 f :=
  opposed_iff _ _
example : probes check_6075cdd2f89f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第十九条（节选）　常委会组成人员违反本守则造成不良后果的，应当向常委会主任会议作出检查。
条件义务
-/
def check_ab20a864266f_19 : Clause := .duty "常委会组成人员违反本守则造成不良后果的" "" "向常委会主任会议作出检查"
theorem rule_ab20a864266f_19 (f : Key → Fact) :
    evaluate check_ab20a864266f_19 f = .opposed ↔ Opposed check_ab20a864266f_19 f :=
  opposed_iff _ _
example : probes check_ab20a864266f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第九条（节选）　提请自治区人民代表大会常务委员会讨论、决定的重大事项属于自治区人民代表大会职权范围内的，应当依照法律规定的程序提请自治区人民代表大会讨论、决定。
条件义务
-/
def check_b64dcdc4c1c4_9 : Clause := .duty "提请自治区人民代表大会常务委员会讨论、决定的重大事项属于自治区人民代表大会职权范围内的" "" "依照法律规定的程序提请自治区人民代表大会讨论、决定"
theorem rule_b64dcdc4c1c4_9 (f : Key → Fact) :
    evaluate check_b64dcdc4c1c4_9 f = .opposed ↔ Opposed check_b64dcdc4c1c4_9 f :=
  opposed_iff _ _
example : probes check_b64dcdc4c1c4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第十一条（节选）　有关重大事项的议案或者报告经审议后未作出决议、决定的，自治区人民代表大会常务委员会办事机构应当将审议意见书面通知提议案人或者报告人。
条件义务
-/
def check_b64dcdc4c1c4_11 : Clause := .duty "有关重大事项的议案或者报告经审议后未作出决议、决定的" "自治区人民代表大会常务委员会办事机构" "将审议意见书面通知提议案人或者报告人"
theorem rule_b64dcdc4c1c4_11 (f : Key → Fact) :
    evaluate check_b64dcdc4c1c4_11 f = .opposed ↔ Opposed check_b64dcdc4c1c4_11 f :=
  opposed_iff _ _
example : probes check_b64dcdc4c1c4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第十五条（节选）　不依法执行自治区人民代表大会常务委员会关于重大事项的决议、决定的，自治区人民代表大会常务委员会应当责成限期执行。
条件义务
-/
def check_b64dcdc4c1c4_15 : Clause := .duty "不依法执行自治区人民代表大会常务委员会关于重大事项的决议、决定的" "自治区人民代表大会常务委员会" "责成限期执行"
theorem rule_b64dcdc4c1c4_15 (f : Key → Fact) :
    evaluate check_b64dcdc4c1c4_15 f = .opposed ↔ Opposed check_b64dcdc4c1c4_15 f :=
  opposed_iff _ _
example : probes check_b64dcdc4c1c4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十二条（节选）　提请常务委员会审议的重大事项属于人民代表大会职权范围内的，应当依法提请人民代表大会讨论、决定。
条件义务
-/
def check_fa0928595963_22 : Clause := .duty "提请常务委员会审议的重大事项属于人民代表大会职权范围内的" "" "依法提请人民代表大会讨论、决定"
theorem rule_fa0928595963_22 (f : Key → Fact) :
    evaluate check_fa0928595963_22 f = .opposed ↔ Opposed check_fa0928595963_22 f :=
  opposed_iff _ _
example : probes check_fa0928595963_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十二条（节选）　质询案以书面答复的，应当由受质询机关负责人签署。
条件义务
-/
def check_fa0928595963_32 : Clause := .duty "质询案以书面答复的" "" "由受质询机关负责人签署"
theorem rule_fa0928595963_32 (f : Key → Fact) :
    evaluate check_fa0928595963_32 f = .opposed ↔ Opposed check_fa0928595963_32 f :=
  opposed_iff _ _
example : probes check_fa0928595963_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十八条（节选）　列席会议的人员因病或者其他特殊原因不能列席的，应当书面请假。
条件义务
-/
def check_e0f536742ce6_18 : Clause := .duty "列席会议的人员因病或者其他特殊原因不能列席的" "" "书面请假"
theorem rule_e0f536742ce6_18 (f : Key → Fact) :
    evaluate check_e0f536742ce6_18 f = .opposed ↔ Opposed check_e0f536742ce6_18 f :=
  opposed_iff _ _
example : probes check_e0f536742ce6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十九条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_e0f536742ce6_49 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_e0f536742ce6_49 (f : Key → Fact) :
    evaluate check_e0f536742ce6_49 f = .opposed ↔ Opposed check_e0f536742ce6_49 f :=
  opposed_iff _ _
example : probes check_e0f536742ce6_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十二条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_e0f536742ce6_52 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_e0f536742ce6_52 (f : Key → Fact) :
    evaluate check_e0f536742ce6_52 f = .opposed ↔ Opposed check_e0f536742ce6_52 f :=
  opposed_iff _ _
example : probes check_e0f536742ce6_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十条（节选）　接受委派或者委托调解民间纠纷的，人民调解组织应当及时向委派或者委托的机关告知调解情况。
条件义务
-/
def check_396b79cd5006_30 : Clause := .duty "接受委派或者委托调解民间纠纷的" "人民调解组织" "及时向委派或者委托的机关告知调解情况"
theorem rule_396b79cd5006_30 (f : Key → Fact) :
    evaluate check_396b79cd5006_30 f = .opposed ↔ Opposed check_396b79cd5006_30 f :=
  opposed_iff _ _
example : probes check_396b79cd5006_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十四条（节选）　由数名人民调解员进行调解的，应当确定一名人民调解员为调解主持人。
条件义务
-/
def check_396b79cd5006_34 : Clause := .duty "由数名人民调解员进行调解的" "" "确定一名人民调解员为调解主持人"
theorem rule_396b79cd5006_34 (f : Key → Fact) :
    evaluate check_396b79cd5006_34 f = .opposed ↔ Opposed check_396b79cd5006_34 f :=
  opposed_iff _ _
example : probes check_396b79cd5006_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第四十四条（节选）　调解协议有给付内容且非即时履行的，应当制作调解协议书。
条件义务
-/
def check_396b79cd5006_44 : Clause := .duty "调解协议有给付内容且非即时履行的" "" "制作调解协议书"
theorem rule_396b79cd5006_44 (f : Key → Fact) :
    evaluate check_396b79cd5006_44 f = .opposed ↔ Opposed check_396b79cd5006_44 f :=
  opposed_iff _ _
example : probes check_396b79cd5006_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第四十七条（节选）　当事人无正当理由不履行调解协议或者履行不适当的，人民调解组织应当督促其履行。
条件义务
-/
def check_396b79cd5006_47 : Clause := .duty "当事人无正当理由不履行调解协议或者履行不适当的" "人民调解组织" "督促其履行"
theorem rule_396b79cd5006_47 (f : Key → Fact) :
    evaluate check_396b79cd5006_47 f = .opposed ↔ Opposed check_396b79cd5006_47 f :=
  opposed_iff _ _
example : probes check_396b79cd5006_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第三十二条（节选）　政务服务事项因承接、下放、取消、调整等事由导致办理流程、材料、时限等变动的，应当及时更新并公布。
条件义务
-/
def check_dcc6233eef38_32 : Clause := .duty "政务服务事项因承接、下放、取消、调整等事由导致办理流程、材料、时限等变动的" "" "及时更新并公布"
theorem rule_dcc6233eef38_32 (f : Key → Fact) :
    evaluate check_dcc6233eef38_32 f = .opposed ↔ Opposed check_dcc6233eef38_32 f :=
  opposed_iff _ _
example : probes check_dcc6233eef38_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十一条（节选）　招聘岗位对专业技能有特殊要求的，应聘人员应当符合相关要求。
条件义务
-/
def check_07d966e92372_11 : Clause := .duty "招聘岗位对专业技能有特殊要求的" "应聘人员" "符合相关要求"
theorem rule_07d966e92372_11 (f : Key → Fact) :
    evaluate check_07d966e92372_11 f = .opposed ↔ Opposed check_07d966e92372_11 f :=
  opposed_iff _ _
example : probes check_07d966e92372_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十六条（节选）　遇到可能影响其公正履职的情形需要回避的，应当回避。
条件义务
-/
def check_07d966e92372_16 : Clause := .duty "遇到可能影响其公正履职的情形需要回避的" "" "回避"
theorem rule_07d966e92372_16 (f : Key → Fact) :
    evaluate check_07d966e92372_16 f = .opposed ↔ Opposed check_07d966e92372_16 f :=
  opposed_iff _ _
example : probes check_07d966e92372_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第二十三条（节选）　设计变更与可行性研究报告批复内容不一致的，应当征得原可行性研究报告批复部门同意。
条件义务
-/
def check_e82a8b2dd0b1_23 : Clause := .duty "设计变更与可行性研究报告批复内容不一致的" "" "征得原可行性研究报告批复部门同意"
theorem rule_e82a8b2dd0b1_23 (f : Key → Fact) :
    evaluate check_e82a8b2dd0b1_23 f = .opposed ↔ Opposed check_e82a8b2dd0b1_23 f :=
  opposed_iff _ _
example : probes check_e82a8b2dd0b1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十条（节选）　不能补种的，工程建设单位应当缴纳补种费用。
条件义务
-/
def check_e82a8b2dd0b1_40 : Clause := .duty "不能补种的" "工程建设单位" "缴纳补种费用"
theorem rule_e82a8b2dd0b1_40 (f : Key → Fact) :
    evaluate check_e82a8b2dd0b1_40 f = .opposed ↔ Opposed check_e82a8b2dd0b1_40 f :=
  opposed_iff _ _
example : probes check_e82a8b2dd0b1_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十一条（节选）　发生严重雪阻、水毁、塌方、泥石流、滑坡、地震等重大自然灾害致使公路交通中断的，公路管理机构应当及时修复。
条件义务
-/
def check_e82a8b2dd0b1_41 : Clause := .duty "发生严重雪阻、水毁、塌方、泥石流、滑坡、地震等重大自然灾害致使公路交通中断的" "公路管理机构" "及时修复"
theorem rule_e82a8b2dd0b1_41 (f : Key → Fact) :
    evaluate check_e82a8b2dd0b1_41 f = .opposed ↔ Opposed check_e82a8b2dd0b1_41 f :=
  opposed_iff _ _
example : probes check_e82a8b2dd0b1_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第五十二条（节选）　因交通事故造成公路及公路附属设施损坏或者污染公路路面的，公安交通管理部门应当及时通知交通主管部门。
条件义务
-/
def check_e82a8b2dd0b1_52 : Clause := .duty "因交通事故造成公路及公路附属设施损坏或者污染公路路面的" "公安交通管理部门" "及时通知交通主管部门"
theorem rule_e82a8b2dd0b1_52 (f : Key → Fact) :
    evaluate check_e82a8b2dd0b1_52 f = .opposed ↔ Opposed check_e82a8b2dd0b1_52 f :=
  opposed_iff _ _
example : probes check_e82a8b2dd0b1_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十八条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_9996afb87eda_18 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_9996afb87eda_18 (f : Key → Fact) :
    evaluate check_9996afb87eda_18 f = .opposed ↔ Opposed check_9996afb87eda_18 f :=
  opposed_iff _ _
example : probes check_9996afb87eda_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第二十一条（节选）　司法鉴定机构应当核对、记录鉴定材料的名称、种类、数量、性状、保存状况、收到时间等，并向委托人出具收据。
并列义务
-/
def check_81acc089d611_21 : Clause := .both "司法鉴定机构" "核对、记录鉴定材料的名称、种类、数量、性状、保存状况、收到时间等" "向委托人出具收据"
theorem rule_81acc089d611_21 (f : Key → Fact) :
    evaluate check_81acc089d611_21 f = .opposed ↔ Opposed check_81acc089d611_21 f :=
  opposed_iff _ _
example : probes check_81acc089d611_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第二十三条（节选）　经确认、补充后能够满足鉴定需要的，应当受理。
条件义务
-/
def check_81acc089d611_23 : Clause := .duty "经确认、补充后能够满足鉴定需要的" "" "受理"
theorem rule_81acc089d611_23 (f : Key → Fact) :
    evaluate check_81acc089d611_23 f = .opposed ↔ Opposed check_81acc089d611_23 f :=
  opposed_iff _ _
example : probes check_81acc089d611_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第二十五条（节选）　司法鉴定机构决定受理鉴定委托的，应当与委托人签订司法鉴定委托书。
条件义务
-/
def check_81acc089d611_25 : Clause := .duty "司法鉴定机构决定受理鉴定委托的" "" "与委托人签订司法鉴定委托书"
theorem rule_81acc089d611_25 (f : Key → Fact) :
    evaluate check_81acc089d611_25 f = .opposed ↔ Opposed check_81acc089d611_25 f :=
  opposed_iff _ _
example : probes check_81acc089d611_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二十一条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门接到举报的，应当按照规定进行登记、核实并及时处理。
条件义务
-/
def check_1c5e40ec8ca9_21 : Clause := .duty "生态环境主管部门和其他负有大气环境保护监督管理职责的部门接到举报的" "" "按照规定进行登记、核实并及时处理"
theorem rule_1c5e40ec8ca9_21 (f : Key → Fact) :
    evaluate check_1c5e40ec8ca9_21 f = .opposed ↔ Opposed check_1c5e40ec8ca9_21 f :=
  opposed_iff _ _
example : probes check_1c5e40ec8ca9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十四条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_1c5e40ec8ca9_34 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_1c5e40ec8ca9_34 (f : Key → Fact) :
    evaluate check_1c5e40ec8ca9_34 f = .opposed ↔ Opposed check_1c5e40ec8ca9_34 f :=
  opposed_iff _ _
example : probes check_1c5e40ec8ca9_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第三十五条（节选）　自建房转为经营用途的，应当依法取得房屋安全鉴定合格证明。
条件义务
-/
def check_c565314c7ae0_35 : Clause := .duty "自建房转为经营用途的" "" "依法取得房屋安全鉴定合格证明"
theorem rule_c565314c7ae0_35 (f : Key → Fact) :
    evaluate check_c565314c7ae0_35 f = .opposed ↔ Opposed check_c565314c7ae0_35 f :=
  opposed_iff _ _
example : probes check_c565314c7ae0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第三十六条（节选）　使用人、管理人应当按照房屋使用性质和用途合理使用、尽责管理房屋，并依法承担相应的安全责任。
并列义务
-/
def check_c565314c7ae0_36 : Clause := .both "使用人、管理人" "按照房屋使用性质和用途合理使用、尽责管理房屋" "依法承担相应的安全责任"
theorem rule_c565314c7ae0_36 (f : Key → Fact) :
    evaluate check_c565314c7ae0_36 f = .opposed ↔ Opposed check_c565314c7ae0_36 f :=
  opposed_iff _ _
example : probes check_c565314c7ae0_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第五十条（节选）　已投入生产、经营和储存危险物品的建筑、设施严重影响城市公共安全的，县级以上人民政府应当要求生产经营单位搬迁或者改变其使用性质。
条件义务
-/
def check_c565314c7ae0_50 : Clause := .duty "已投入生产、经营和储存危险物品的建筑、设施严重影响城市公共安全的" "县级以上人民政府" "要求生产经营单位搬迁或者改变其使用性质"
theorem rule_c565314c7ae0_50 (f : Key → Fact) :
    evaluate check_c565314c7ae0_50 f = .opposed ↔ Opposed check_c565314c7ae0_50 f :=
  opposed_iff _ _
example : probes check_c565314c7ae0_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十三条（节选）　涉及文物保护的，应当根据文物等级报县级以上文物行政等部门审批。
条件义务
-/
def check_72b689561d53_23 : Clause := .duty "涉及文物保护的" "" "根据文物等级报县级以上文物行政等部门审批"
theorem rule_72b689561d53_23 (f : Key → Fact) :
    evaluate check_72b689561d53_23 f = .opposed ↔ Opposed check_72b689561d53_23 f :=
  opposed_iff _ _
example : probes check_72b689561d53_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十三条（节选）　宗教活动场所主要教职离任的，应当办理注销备案手续。
条件义务
-/
def check_72b689561d53_33 : Clause := .duty "宗教活动场所主要教职离任的" "" "办理注销备案手续"
theorem rule_72b689561d53_33 (f : Key → Fact) :
    evaluate check_72b689561d53_33 f = .opposed ↔ Opposed check_72b689561d53_33 f :=
  opposed_iff _ _
example : probes check_72b689561d53_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十四条（节选）　宗教教职人员在自治区内跨设区的市（地区）学经、讲经的，应当经宗教活动场所所在地县级宗教事务部门逐级上报自治区宗教事务部门备案。
条件义务
-/
def check_72b689561d53_34 : Clause := .duty "宗教教职人员在自治区内跨设区的市（地区）学经、讲经的" "" "经宗教活动场所所在地县级宗教事务部门逐级上报自治区宗教事务部门备案"
theorem rule_72b689561d53_34 (f : Key → Fact) :
    evaluate check_72b689561d53_34 f = .opposed ↔ Opposed check_72b689561d53_34 f :=
  opposed_iff _ _
example : probes check_72b689561d53_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十六条（节选）　未取得藏传佛教活佛证书的，不得以活佛身份从事宗教活动。
条件禁止
-/
def check_72b689561d53_36 : Clause := .ban "未取得藏传佛教活佛证书的" "" "以活佛身份从事宗教活动"
theorem rule_72b689561d53_36 (f : Key → Fact) :
    evaluate check_72b689561d53_36 f = .opposed ↔ Opposed check_72b689561d53_36 f :=
  opposed_iff _ _
example : probes check_72b689561d53_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十二条（节选）　科技成果完成单位与其他单位合作进行科技成果转化的，应当依法由合同约定该科技成果有关权益的归属。
条件义务
-/
def check_62a7c8aac3fc_42 : Clause := .duty "科技成果完成单位与其他单位合作进行科技成果转化的" "" "依法由合同约定该科技成果有关权益的归属"
theorem rule_62a7c8aac3fc_42 (f : Key → Fact) :
    evaluate check_62a7c8aac3fc_42 f = .opposed ↔ Opposed check_62a7c8aac3fc_42 f :=
  opposed_iff _ _
example : probes check_62a7c8aac3fc_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第八条（节选）　代表依法联名提出人选的，应当书面向大会主席团说明提名理由。
条件义务
-/
def check_0dd80e945d31_8 : Clause := .duty "代表依法联名提出人选的" "" "书面向大会主席团说明提名理由"
theorem rule_0dd80e945d31_8 (f : Key → Fact) :
    evaluate check_0dd80e945d31_8 f = .opposed ↔ Opposed check_0dd80e945d31_8 f :=
  opposed_iff _ _
example : probes check_0dd80e945d31_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十二条（节选）　因故不能参加的，应当向组织活动的机关请假。
条件义务
-/
def check_0dd80e945d31_12 : Clause := .duty "因故不能参加的" "" "向组织活动的机关请假"
theorem rule_0dd80e945d31_12 (f : Key → Fact) :
    evaluate check_0dd80e945d31_12 f = .opposed ↔ Opposed check_0dd80e945d31_12 f :=
  opposed_iff _ _
example : probes check_0dd80e945d31_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第十条（节选）　选举委员会组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_758e72528b0c_10 : Clause := .duty "选举委员会组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_758e72528b0c_10 (f : Key → Fact) :
    evaluate check_758e72528b0c_10 f = .opposed ↔ Opposed check_758e72528b0c_10 f :=
  opposed_iff _ _
example : probes check_758e72528b0c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十七条（节选）　自治区各级人民代表大会的代表在任期内因故出缺的，应当由原选区或者原选举单位补选。
条件义务
-/
def check_758e72528b0c_57 : Clause := .duty "自治区各级人民代表大会的代表在任期内因故出缺的" "" "由原选区或者原选举单位补选"
theorem rule_758e72528b0c_57 (f : Key → Fact) :
    evaluate check_758e72528b0c_57 f = .opposed ↔ Opposed check_758e72528b0c_57 f :=
  opposed_iff _ _
example : probes check_758e72528b0c_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第九条（节选）　人民政府、监察委员会、人民法院和人民检察院提出下一年度监督工作议题建议的，应当于当年十一月底前向人大常委会书面提出。
条件义务
-/
def check_f88e84215aea_9 : Clause := .duty "人民政府、监察委员会、人民法院和人民检察院提出下一年度监督工作议题建议的" "" "于当年十一月底前向人大常委会书面提出"
theorem rule_f88e84215aea_9 (f : Key → Fact) :
    evaluate check_f88e84215aea_9 f = .opposed ↔ Opposed check_f88e84215aea_9 f :=
  opposed_iff _ _
example : probes check_f88e84215aea_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十四条（节选）　因挖损、塌陷、压占、临时使用土地等造成土地破坏的，用地单位和个人应当依法履行土地复垦义务。
条件义务
-/
def check_b0e19c782bc7_24 : Clause := .duty "因挖损、塌陷、压占、临时使用土地等造成土地破坏的" "用地单位和个人" "依法履行土地复垦义务"
theorem rule_b0e19c782bc7_24 (f : Key → Fact) :
    evaluate check_b0e19c782bc7_24 f = .opposed ↔ Opposed check_b0e19c782bc7_24 f :=
  opposed_iff _ _
example : probes check_b0e19c782bc7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第三十一条（节选）　申请临时使用土地的，应当编制土地复垦方案。
条件义务
-/
def check_b0e19c782bc7_31 : Clause := .duty "申请临时使用土地的" "" "编制土地复垦方案"
theorem rule_b0e19c782bc7_31 (f : Key → Fact) :
    evaluate check_b0e19c782bc7_31 f = .opposed ↔ Opposed check_b0e19c782bc7_31 f :=
  opposed_iff _ _
example : probes check_b0e19c782bc7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第三十六条（节选）　个别确实难以达成协议的，县级以上人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_b0e19c782bc7_36 : Clause := .duty "个别确实难以达成协议的" "县级以上人民政府" "在申请征收土地时如实说明"
theorem rule_b0e19c782bc7_36 (f : Key → Fact) :
    evaluate check_b0e19c782bc7_36 f = .opposed ↔ Opposed check_b0e19c782bc7_36 f :=
  opposed_iff _ _
example : probes check_b0e19c782bc7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第六条（节选）　制定地方性法规、政府规章、公共政策以及决定重大事项涉及妇女权益的，应当听取妇女联合会的意见。
条件义务
-/
def check_c06d4353a3e2_6 : Clause := .duty "制定地方性法规、政府规章、公共政策以及决定重大事项涉及妇女权益的" "" "听取妇女联合会的意见"
theorem rule_c06d4353a3e2_6 (f : Key → Fact) :
    evaluate check_c06d4353a3e2_6 f = .opposed ↔ Opposed check_c06d4353a3e2_6 f :=
  opposed_iff _ _
example : probes check_c06d4353a3e2_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十四条（节选）　有关部门应当依法查处，并反馈处理结果。
并列义务
-/
def check_c06d4353a3e2_44 : Clause := .both "有关部门" "依法查处" "反馈处理结果"
theorem rule_c06d4353a3e2_44 (f : Key → Fact) :
    evaluate check_c06d4353a3e2_44 f = .opposed ↔ Opposed check_c06d4353a3e2_44 f :=
  opposed_iff _ _
example : probes check_c06d4353a3e2_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第二十八条（节选）　用人单位吸纳就业困难人员就业达到自治区规定的职工总数比例的，有关部门应当免除登记类、管理类、证照类等行政事业性收费。
条件义务
-/
def check_c2c340bb3ca0_28 : Clause := .duty "用人单位吸纳就业困难人员就业达到自治区规定的职工总数比例的" "有关部门" "免除登记类、管理类、证照类等行政事业性收费"
theorem rule_c2c340bb3ca0_28 (f : Key → Fact) :
    evaluate check_c2c340bb3ca0_28 f = .opposed ↔ Opposed check_c2c340bb3ca0_28 f :=
  opposed_iff _ _
example : probes check_c2c340bb3ca0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四十二条（节选）　通过查询或者其他方式发现其工作人员具有前述违法犯罪行为的，应当及时解聘。
条件义务
-/
def check_4bf38e4a815f_42 : Clause := .duty "通过查询或者其他方式发现其工作人员具有前述违法犯罪行为的" "" "及时解聘"
theorem rule_4bf38e4a815f_42 (f : Key → Fact) :
    evaluate check_4bf38e4a815f_42 f = .opposed ↔ Opposed check_4bf38e4a815f_42 f :=
  opposed_iff _ _
example : probes check_4bf38e4a815f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十五条（节选）　公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的，应当向该单位提出建议。
条件义务
-/
def check_4bf38e4a815f_65 : Clause := .duty "公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的" "" "向该单位提出建议"
theorem rule_4bf38e4a815f_65 (f : Key → Fact) :
    evaluate check_4bf38e4a815f_65 f = .opposed ↔ Opposed check_4bf38e4a815f_65 f :=
  opposed_iff _ _
example : probes check_4bf38e4a815f_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二十四条（节选）　村民委员会应当保证所公布事项的真实性，并接受村民的查询。
并列义务
-/
def check_d25459ebc595_24 : Clause := .both "村民委员会" "保证所公布事项的真实性" "接受村民的查询"
theorem rule_d25459ebc595_24 (f : Key → Fact) :
    evaluate check_d25459ebc595_24 f = .opposed ↔ Opposed check_d25459ebc595_24 f :=
  opposed_iff _ _
example : probes check_d25459ebc595_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第十九条（节选）　上级林业草原主管部门应当定期督促下级林业草原主管部门组织植树造林、恢复森林植被，并进行检查。
并列义务
-/
def check_e48b5233847f_19 : Clause := .both "上级林业草原主管部门" "定期督促下级林业草原主管部门组织植树造林、恢复森林植被" "进行检查"
theorem rule_e48b5233847f_19 (f : Key → Fact) :
    evaluate check_e48b5233847f_19 f = .opposed ↔ Opposed check_e48b5233847f_19 f :=
  opposed_iff _ _
example : probes check_e48b5233847f_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三十六条（节选）　职业培训机构和职业技能鉴定机构为残疾人免费提供职业培训和职业资格鉴定的，应当按照规定给予补贴。
条件义务
-/
def check_1dfd55235607_36 : Clause := .duty "职业培训机构和职业技能鉴定机构为残疾人免费提供职业培训和职业资格鉴定的" "" "按照规定给予补贴"
theorem rule_1dfd55235607_36 (f : Key → Fact) :
    evaluate check_1dfd55235607_36 f = .opposed ↔ Opposed check_1dfd55235607_36 f :=
  opposed_iff _ _
example : probes check_1dfd55235607_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第九条（节选）　不能住院分娩的，应当由经过培训合格的接生员进行消毒接生。
条件义务
-/
def check_2d3f842df26e_9 : Clause := .duty "不能住院分娩的" "" "由经过培训合格的接生员进行消毒接生"
theorem rule_2d3f842df26e_9 (f : Key → Fact) :
    evaluate check_2d3f842df26e_9 f = .opposed ↔ Opposed check_2d3f842df26e_9 f :=
  opposed_iff _ _
example : probes check_2d3f842df26e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十一条（节选）　医疗、保健机构应当建立孕产妇、婴儿死亡和新生儿出生及出生缺陷统计报告制度，并负责汇总和上报。
并列义务
-/
def check_2d3f842df26e_11 : Clause := .both "医疗、保健机构" "建立孕产妇、婴儿死亡和新生儿出生及出生缺陷统计报告制度" "负责汇总和上报"
theorem rule_2d3f842df26e_11 (f : Key → Fact) :
    evaluate check_2d3f842df26e_11 f = .opposed ↔ Opposed check_2d3f842df26e_11 f :=
  opposed_iff _ _
example : probes check_2d3f842df26e_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十条（节选）　没有能力编制水土保持方案的，应当委托具备相应技术条件的机构编制。
条件义务
-/
def check_e236ca883642_20 : Clause := .duty "没有能力编制水土保持方案的" "" "委托具备相应技术条件的机构编制"
theorem rule_e236ca883642_20 (f : Key → Fact) :
    evaluate check_e236ca883642_20 f = .opposed ↔ Opposed check_e236ca883642_20 f :=
  opposed_iff _ _
example : probes check_e236ca883642_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第三十四条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_e236ca883642_34 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_e236ca883642_34 (f : Key → Fact) :
    evaluate check_e236ca883642_34 f = .opposed ↔ Opposed check_e236ca883642_34 f :=
  opposed_iff _ _
example : probes check_e236ca883642_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第十三条（节选）　经批准的流域规划、区域规划和专业规划需要修改的，应当按照规划编制程序经原批准机关审批。
条件义务
-/
def check_2a384ddce6c1_13 : Clause := .duty "经批准的流域规划、区域规划和专业规划需要修改的" "" "按照规划编制程序经原批准机关审批"
theorem rule_2a384ddce6c1_13 (f : Key → Fact) :
    evaluate check_2a384ddce6c1_13 f = .opposed ↔ Opposed check_2a384ddce6c1_13 f :=
  opposed_iff _ _
example : probes check_2a384ddce6c1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十一条（节选）　单位和个人利用取水工程或者设施直接从江河、湖泊或者地下取用水资源的，应当按照国家有关规定向有管辖权的水行政主管部门申领取水许可证。
条件义务
-/
def check_2a384ddce6c1_21 : Clause := .duty "单位和个人利用取水工程或者设施直接从江河、湖泊或者地下取用水资源的" "" "按照国家有关规定向有管辖权的水行政主管部门申领取水许可证"
theorem rule_2a384ddce6c1_21 (f : Key → Fact) :
    evaluate check_2a384ddce6c1_21 f = .opposed ↔ Opposed check_2a384ddce6c1_21 f :=
  opposed_iff _ _
example : probes check_2a384ddce6c1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十七条（节选）　经营者不能举证证明其提供的商品或者服务质量合格、不存在任何瑕疵的，应当承担修理、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失等民事责任。
条件义务
-/
def check_eb986fca3ed3_37 : Clause := .duty "经营者不能举证证明其提供的商品或者服务质量合格、不存在任何瑕疵的" "" "承担修理、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失等民事责任"
theorem rule_eb986fca3ed3_37 (f : Key → Fact) :
    evaluate check_eb986fca3ed3_37 f = .opposed ↔ Opposed check_eb986fca3ed3_37 f :=
  opposed_iff _ _
example : probes check_eb986fca3ed3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十三条（节选）　造成消费者的财物损坏或者丢失的，应当赔偿消费者的实际损失。
条件义务
-/
def check_eb986fca3ed3_43 : Clause := .duty "造成消费者的财物损坏或者丢失的" "" "赔偿消费者的实际损失"
theorem rule_eb986fca3ed3_43 (f : Key → Fact) :
    evaluate check_eb986fca3ed3_43 f = .opposed ↔ Opposed check_eb986fca3ed3_43 f :=
  opposed_iff _ _
example : probes check_eb986fca3ed3_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十四条（节选）　非因消费者因素导致影像资料不符合质量要求的，应当根据消费者的要求退还费用或者免费重拍、重印。
条件义务
-/
def check_eb986fca3ed3_44 : Clause := .duty "非因消费者因素导致影像资料不符合质量要求的" "" "根据消费者的要求退还费用或者免费重拍、重印"
theorem rule_eb986fca3ed3_44 (f : Key → Fact) :
    evaluate check_eb986fca3ed3_44 f = .opposed ↔ Opposed check_eb986fca3ed3_44 f :=
  opposed_iff _ _
example : probes check_eb986fca3ed3_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十七条（节选）　造成乘客损失的，应当赔偿乘客的直接损失。
条件义务
-/
def check_eb986fca3ed3_47 : Clause := .duty "造成乘客损失的" "" "赔偿乘客的直接损失"
theorem rule_eb986fca3ed3_47 (f : Key → Fact) :
    evaluate check_eb986fca3ed3_47 f = .opposed ↔ Opposed check_eb986fca3ed3_47 f :=
  opposed_iff _ _
example : probes check_eb986fca3ed3_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十九条（节选）　违反规定给消费者造成损失的，应当赔偿消费者的实际损失。
条件义务
-/
def check_eb986fca3ed3_49 : Clause := .duty "违反规定给消费者造成损失的" "" "赔偿消费者的实际损失"
theorem rule_eb986fca3ed3_49 (f : Key → Fact) :
    evaluate check_eb986fca3ed3_49 f = .opposed ↔ Opposed check_eb986fca3ed3_49 f :=
  opposed_iff _ _
example : probes check_eb986fca3ed3_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十条（节选）　强迫种子使用者违背自愿原则购买、使用种子造成损失的，应当承担赔偿责任。
条件义务
-/
def check_ff32757226c4_30 : Clause := .duty "强迫种子使用者违背自愿原则购买、使用种子造成损失的" "" "承担赔偿责任"
theorem rule_ff32757226c4_30 (f : Key → Fact) :
    evaluate check_ff32757226c4_30 f = .opposed ↔ Opposed check_ff32757226c4_30 f :=
  opposed_iff _ _
example : probes check_ff32757226c4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十三条（节选）　种子质量检验机构应当依据国家有关规定实施检验，并如实出具质量检验报告。
并列义务
-/
def check_ff32757226c4_33 : Clause := .both "种子质量检验机构" "依据国家有关规定实施检验" "如实出具质量检验报告"
theorem rule_ff32757226c4_33 (f : Key → Fact) :
    evaluate check_ff32757226c4_33 f = .opposed ↔ Opposed check_ff32757226c4_33 f :=
  opposed_iff _ _
example : probes check_ff32757226c4_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第四十六条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校聘用境外科学技术人员从事科学技术研究开发工作的，应当为其工作和生活提供方便。
条件义务
-/
def check_54079843570b_46 : Clause := .duty "利用财政性资金设立的科学技术研究开发机构、高等学校聘用境外科学技术人员从事科学技术研究开发工作的" "" "为其工作和生活提供方便"
theorem rule_54079843570b_46 (f : Key → Fact) :
    evaluate check_54079843570b_46 f = .opposed ↔ Opposed check_54079843570b_46 f :=
  opposed_iff _ _
example : probes check_54079843570b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三条（节选）　县级以上人民政府应当将统计事业纳入国民经济和社会发展规划，并将所需经费列入本级财政预算。
并列义务
-/
def check_e43192586c54_3 : Clause := .both "县级以上人民政府" "将统计事业纳入国民经济和社会发展规划" "将所需经费列入本级财政预算"
theorem rule_e43192586c54_3 (f : Key → Fact) :
    evaluate check_e43192586c54_3 f = .opposed ↔ Opposed check_e43192586c54_3 f :=
  opposed_iff _ _
example : probes check_e43192586c54_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二十八条（节选）　县级人民政府应当每5年对草畜平衡情况复核一次，并予以公布。
并列义务
-/
def check_8d22e6f31869_28 : Clause := .both "县级人民政府" "每5年对草畜平衡情况复核一次" "予以公布"
theorem rule_8d22e6f31869_28 (f : Key → Fact) :
    evaluate check_8d22e6f31869_28 f = .opposed ↔ Opposed check_8d22e6f31869_28 f :=
  opposed_iff _ _
example : probes check_8d22e6f31869_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二条（节选）　凡在西藏自治区行政区域内从事野生动物保护管理、驯养繁殖、开发利用、科学研究活动的，必须遵守本办法。
条件义务
-/
def check_87584af74f84_2 : Clause := .duty "凡在西藏自治区行政区域内从事野生动物保护管理、驯养繁殖、开发利用、科学研究活动的" "" "遵守本办法"
theorem rule_87584af74f84_2 (f : Key → Fact) :
    evaluate check_87584af74f84_2 f = .opposed ↔ Opposed check_87584af74f84_2 f :=
  opposed_iff _ _
example : probes check_87584af74f84_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十三条（节选）　专用地震监测台网中止或者终止运行的，应当报自治区人民政府负责管理地震工作的部门备案。
条件义务
-/
def check_c8a4fd7ea7a5_23 : Clause := .duty "专用地震监测台网中止或者终止运行的" "" "报自治区人民政府负责管理地震工作的部门备案"
theorem rule_c8a4fd7ea7a5_23 (f : Key → Fact) :
    evaluate check_c8a4fd7ea7a5_23 f = .opposed ↔ Opposed check_c8a4fd7ea7a5_23 f :=
  opposed_iff _ _
example : probes check_c8a4fd7ea7a5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第五十二条（节选）　区外救援队和医疗队赴地震灾区开展救援活动的，各级人民政府、各有关部门应当给予支持和配合。
条件义务
-/
def check_c8a4fd7ea7a5_52 : Clause := .duty "区外救援队和医疗队赴地震灾区开展救援活动的" "各级人民政府、各有关部门" "给予支持和配合"
theorem rule_c8a4fd7ea7a5_52 (f : Key → Fact) :
    evaluate check_c8a4fd7ea7a5_52 f = .opposed ↔ Opposed check_c8a4fd7ea7a5_52 f :=
  opposed_iff _ _
example : probes check_c8a4fd7ea7a5_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第八条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_c081b77cdcfa_8 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_c081b77cdcfa_8 (f : Key → Fact) :
    evaluate check_c081b77cdcfa_8 f = .opposed ↔ Opposed check_c081b77cdcfa_8 f :=
  opposed_iff _ _
example : probes check_c081b77cdcfa_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十六条（节选）　境外组织或者个人在自治区行政区域内进行非物质文化遗产调查的，应当按照国家和自治区有关规定执行。
条件义务
-/
def check_2f78473c90f6_16 : Clause := .duty "境外组织或者个人在自治区行政区域内进行非物质文化遗产调查的" "" "按照国家和自治区有关规定执行"
theorem rule_2f78473c90f6_16 (f : Key → Fact) :
    evaluate check_2f78473c90f6_16 f = .opposed ↔ Opposed check_2f78473c90f6_16 f :=
  opposed_iff _ _
example : probes check_2f78473c90f6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第二十七条（节选）　实行区域性整体文化生态保护涉及非物质文化遗产集中地村镇或者街区空间规划的，应当由当地城乡规划主管部门依法制定专项保护规划。
条件义务
-/
def check_2f78473c90f6_27 : Clause := .duty "实行区域性整体文化生态保护涉及非物质文化遗产集中地村镇或者街区空间规划的" "" "由当地城乡规划主管部门依法制定专项保护规划"
theorem rule_2f78473c90f6_27 (f : Key → Fact) :
    evaluate check_2f78473c90f6_27 f = .opposed ↔ Opposed check_2f78473c90f6_27 f :=
  opposed_iff _ _
example : probes check_2f78473c90f6_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十三条（节选）　未成年人的父母离异或者长期分居的，应当相互配合做好未成年子女的预防犯罪教育。
条件义务
-/
def check_b7d1c1323c52_13 : Clause := .duty "未成年人的父母离异或者长期分居的" "" "相互配合做好未成年子女的预防犯罪教育"
theorem rule_b7d1c1323c52_13 (f : Key → Fact) :
    evaluate check_b7d1c1323c52_13 f = .opposed ↔ Opposed check_b7d1c1323c52_13 f :=
  opposed_iff _ _
example : probes check_b7d1c1323c52_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十四条（节选）　教育行政部门应当将预防未成年人犯罪的法律知识和心理学知识纳入教师继续教育内容，并将预防犯罪教育的工作效果纳入学校年度考核内容。
并列义务
-/
def check_b7d1c1323c52_14 : Clause := .both "教育行政部门" "将预防未成年人犯罪的法律知识和心理学知识纳入教师继续教育内容" "将预防犯罪教育的工作效果纳入学校年度考核内容"
theorem rule_b7d1c1323c52_14 (f : Key → Fact) :
    evaluate check_b7d1c1323c52_14 f = .opposed ↔ Opposed check_b7d1c1323c52_14 f :=
  opposed_iff _ _
example : probes check_b7d1c1323c52_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十三条（节选）　任何组织和个人发现有人教唆、胁迫、引诱未成年人实施严重不良行为的，应当立即向公安机关报告。
条件义务
-/
def check_b7d1c1323c52_23 : Clause := .duty "任何组织和个人发现有人教唆、胁迫、引诱未成年人实施严重不良行为的" "" "立即向公安机关报告"
theorem rule_b7d1c1323c52_23 (f : Key → Fact) :
    evaluate check_b7d1c1323c52_23 f = .opposed ↔ Opposed check_b7d1c1323c52_23 f :=
  opposed_iff _ _
example : probes check_b7d1c1323c52_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十条（节选）　人民检察院对于未成年犯罪嫌疑人决定附条件不起诉、不起诉的，应当对被附条件不起诉、不起诉的未成年人开展必要的教育。
条件义务
-/
def check_b7d1c1323c52_30 : Clause := .duty "人民检察院对于未成年犯罪嫌疑人决定附条件不起诉、不起诉的" "" "对被附条件不起诉、不起诉的未成年人开展必要的教育"
theorem rule_b7d1c1323c52_30 (f : Key → Fact) :
    evaluate check_b7d1c1323c52_30 f = .opposed ↔ Opposed check_b7d1c1323c52_30 f :=
  opposed_iff _ _
example : probes check_b7d1c1323c52_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十七条（节选）　有不良行为的未成年人的父母或者其他监护人具备监护能力却不履行监护责任的，公安机关、学校、村（居）民委员会应当督促其依法履行监护职责。
条件义务
-/
def check_b7d1c1323c52_37 : Clause := .duty "有不良行为的未成年人的父母或者其他监护人具备监护能力却不履行监护责任的" "公安机关、学校、村（居）民委员会" "督促其依法履行监护职责"
theorem rule_b7d1c1323c52_37 (f : Key → Fact) :
    evaluate check_b7d1c1323c52_37 f = .opposed ↔ Opposed check_b7d1c1323c52_37 f :=
  opposed_iff _ _
example : probes check_b7d1c1323c52_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第四十八条（节选）　寄件人或者其委托人拒绝验视或者安全检查的，邮政、快递企业不得收寄。
条件禁止
-/
def check_80f33d97f99c_48 : Clause := .ban "寄件人或者其委托人拒绝验视或者安全检查的" "邮政、快递企业" "收寄"
theorem rule_80f33d97f99c_48 (f : Key → Fact) :
    evaluate check_80f33d97f99c_48 f = .opposed ↔ Opposed check_80f33d97f99c_48 f :=
  opposed_iff _ _
example : probes check_80f33d97f99c_48 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第四十九条（节选）　出租人发现涉嫌违法犯罪的，应当及时向公安机关或者相关部门报告。
条件义务
-/
def check_80f33d97f99c_49 : Clause := .duty "出租人发现涉嫌违法犯罪的" "" "及时向公安机关或者相关部门报告"
theorem rule_80f33d97f99c_49 (f : Key → Fact) :
    evaluate check_80f33d97f99c_49 f = .opposed ↔ Opposed check_80f33d97f99c_49 f :=
  opposed_iff _ _
example : probes check_80f33d97f99c_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十条（节选）　未领取施工许可证的，不得开工建设。
条件禁止
-/
def check_06ac4c5cfcec_10 : Clause := .ban "未领取施工许可证的" "" "开工建设"
theorem rule_06ac4c5cfcec_10 (f : Key → Fact) :
    evaluate check_06ac4c5cfcec_10 f = .opposed ↔ Opposed check_06ac4c5cfcec_10 f :=
  opposed_iff _ _
example : probes check_06ac4c5cfcec_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十五条（节选）　招标人自身没有编制招标文件和组织评标能力的，应当委托招标代理机构代理招标。
条件义务
-/
def check_06ac4c5cfcec_15 : Clause := .duty "招标人自身没有编制招标文件和组织评标能力的" "" "委托招标代理机构代理招标"
theorem rule_06ac4c5cfcec_15 (f : Key → Fact) :
    evaluate check_06ac4c5cfcec_15 f = .opposed ↔ Opposed check_06ac4c5cfcec_15 f :=
  opposed_iff _ _
example : probes check_06ac4c5cfcec_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十九条（节选）　联合实施工程咨询服务的，应当明确牵头单位的权利、义务和责任。
条件义务
-/
def check_06ac4c5cfcec_29 : Clause := .duty "联合实施工程咨询服务的" "" "明确牵头单位的权利、义务和责任"
theorem rule_06ac4c5cfcec_29 (f : Key → Fact) :
    evaluate check_06ac4c5cfcec_29 f = .opposed ↔ Opposed check_06ac4c5cfcec_29 f :=
  opposed_iff _ _
example : probes check_06ac4c5cfcec_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第四十条（节选）　建筑工程在规定的保修范围和保修期内发生质量问题的，施工单位应当履行保修义务。
条件义务
-/
def check_06ac4c5cfcec_40 : Clause := .duty "建筑工程在规定的保修范围和保修期内发生质量问题的" "施工单位" "履行保修义务"
theorem rule_06ac4c5cfcec_40 (f : Key → Fact) :
    evaluate check_06ac4c5cfcec_40 f = .opposed ↔ Opposed check_06ac4c5cfcec_40 f :=
  opposed_iff _ _
example : probes check_06ac4c5cfcec_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第十一条（节选）　建设单位应当为勘察、设计和施工单位提供施工现场及毗邻区域内与施工相关的水文、气象、地质、地下管线资料以及相邻建筑物、构筑物、地下工程的有关资料，并保证资料的真实、准确、完整。
并列义务
-/
def check_0fc350cb0dbe_11 : Clause := .both "建设单位" "为勘察、设计和施工单位提供施工现场及毗邻区域内与施工相关的水文、气象、地质、地下管线资料以及相邻建筑物、构筑物、地下工程的有关资料" "保证资料的真实、准确、完整"
theorem rule_0fc350cb0dbe_11 (f : Key → Fact) :
    evaluate check_0fc350cb0dbe_11 f = .opposed ↔ Opposed check_0fc350cb0dbe_11 f :=
  opposed_iff _ _
example : probes check_0fc350cb0dbe_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第二十条（节选）　勘察、设计单位应当配合有关部门对已经发生的建设工程安全生产事故进行调查，并在勘察、设计的后续方案中提出防范、补救措施。
并列义务
-/
def check_0fc350cb0dbe_20 : Clause := .both "勘察、设计单位" "配合有关部门对已经发生的建设工程安全生产事故进行调查" "在勘察、设计的后续方案中提出防范、补救措施"
theorem rule_0fc350cb0dbe_20 (f : Key → Fact) :
    evaluate check_0fc350cb0dbe_20 f = .opposed ↔ Opposed check_0fc350cb0dbe_20 f :=
  opposed_iff _ _
example : probes check_0fc350cb0dbe_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第二十三条（节选）　施工单位拒不整改或者不停止施工的，工程监理单位应当向住房和城乡建设主管部门或其他有关部门报告。
条件义务
-/
def check_0fc350cb0dbe_23 : Clause := .duty "施工单位拒不整改或者不停止施工的" "工程监理单位" "向住房和城乡建设主管部门或其他有关部门报告"
theorem rule_0fc350cb0dbe_23 (f : Key → Fact) :
    evaluate check_0fc350cb0dbe_23 f = .opposed ↔ Opposed check_0fc350cb0dbe_23 f :=
  opposed_iff _ _
example : probes check_0fc350cb0dbe_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第三十条（节选）　发现安全生产事故隐患的，应当及时向项目负责人和建设工程安全管理机构报告。
条件义务
-/
def check_0fc350cb0dbe_30 : Clause := .duty "发现安全生产事故隐患的" "" "及时向项目负责人和建设工程安全管理机构报告"
theorem rule_0fc350cb0dbe_30 (f : Key → Fact) :
    evaluate check_0fc350cb0dbe_30 f = .opposed ↔ Opposed check_0fc350cb0dbe_30 f :=
  opposed_iff _ _
example : probes check_0fc350cb0dbe_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第七条（节选）　国家机关、社会组织、企业事业单位、基层群众性自治组织应当支持、帮助志愿者组织和志愿者开展志愿服务活动，并提供便利条件。
并列义务
-/
def check_4981980315b6_7 : Clause := .both "国家机关、社会组织、企业事业单位、基层群众性自治组织" "支持、帮助志愿者组织和志愿者开展志愿服务活动" "提供便利条件"
theorem rule_4981980315b6_7 (f : Key → Fact) :
    evaluate check_4981980315b6_7 f = .opposed ↔ Opposed check_4981980315b6_7 f :=
  opposed_iff _ _
example : probes check_4981980315b6_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第十四条（节选）　实施督导的督学是被督导单位主要负责人的近亲属或者有其他可能影响客观公正实施教育督导情形的，应当回避。
条件义务
-/
def check_23ef6a56e9fa_14 : Clause := .duty "实施督导的督学是被督导单位主要负责人的近亲属或者有其他可能影响客观公正实施教育督导情形的" "" "回避"
theorem rule_23ef6a56e9fa_14 (f : Key → Fact) :
    evaluate check_23ef6a56e9fa_14 f = .opposed ↔ Opposed check_23ef6a56e9fa_14 f :=
  opposed_iff _ _
example : probes check_23ef6a56e9fa_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第十二条（节选）　从事游艺娱乐场所经营的，应当向所在地市（地）人民政府文化行政主管部门申请许可。
条件义务
-/
def check_b62d991f8e76_12 : Clause := .duty "从事游艺娱乐场所经营的" "" "向所在地市（地）人民政府文化行政主管部门申请许可"
theorem rule_b62d991f8e76_12 (f : Key → Fact) :
    evaluate check_b62d991f8e76_12 f = .opposed ↔ Opposed check_b62d991f8e76_12 f :=
  opposed_iff _ _
example : probes check_b62d991f8e76_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第十五条（节选）　互联网上网服务营业场所变更法定代表人或者主要负责人、注册资本或者网络地址的，应当到所在地人民政府文化行政主管部门申请重新核发网络经营许可证。
条件义务
-/
def check_b62d991f8e76_15 : Clause := .duty "互联网上网服务营业场所变更法定代表人或者主要负责人、注册资本或者网络地址的" "" "到所在地人民政府文化行政主管部门申请重新核发网络经营许可证"
theorem rule_b62d991f8e76_15 (f : Key → Fact) :
    evaluate check_b62d991f8e76_15 f = .opposed ↔ Opposed check_b62d991f8e76_15 f :=
  opposed_iff _ _
example : probes check_b62d991f8e76_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第十七条（节选）　法律、法规规定从事文化经营活动需要办理消防安全、卫生等许可证的，应当依法办理。
条件义务
-/
def check_b62d991f8e76_17 : Clause := .duty "法律、法规规定从事文化经营活动需要办理消防安全、卫生等许可证的" "" "依法办理"
theorem rule_b62d991f8e76_17 (f : Key → Fact) :
    evaluate check_b62d991f8e76_17 f = .opposed ↔ Opposed check_b62d991f8e76_17 f :=
  opposed_iff _ _
example : probes check_b62d991f8e76_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十一条（节选）　未经批准的，不得开工建设。
条件禁止
-/
def check_51bd77633b37_21 : Clause := .ban "未经批准的" "" "开工建设"
theorem rule_51bd77633b37_21 (f : Key → Fact) :
    evaluate check_51bd77633b37_21 f = .opposed ↔ Opposed check_51bd77633b37_21 f :=
  opposed_iff _ _
example : probes check_51bd77633b37_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第五十二条（节选）　旅行社委托导游人员承担临时带团工作的，应当及时向导游人员全额支付完成本次带团任务的导游人员服务费用。
条件义务
-/
def check_88912db05c36_52 : Clause := .duty "旅行社委托导游人员承担临时带团工作的" "" "及时向导游人员全额支付完成本次带团任务的导游人员服务费用"
theorem rule_88912db05c36_52 (f : Key → Fact) :
    evaluate check_88912db05c36_52 f = .opposed ↔ Opposed check_88912db05c36_52 f :=
  opposed_iff _ _
example : probes check_88912db05c36_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第五十四条（节选）　未取得相应等级评定的，不得使用星级等级和A级标志。
条件禁止
-/
def check_88912db05c36_54 : Clause := .ban "未取得相应等级评定的" "" "使用星级等级和A级标志"
theorem rule_88912db05c36_54 (f : Key → Fact) :
    evaluate check_88912db05c36_54 f = .opposed ↔ Opposed check_88912db05c36_54 f :=
  opposed_iff _ _
example : probes check_88912db05c36_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十九条（节选）　设置、使用除地面公众移动通信终端、单收无线电台（站）、国家无线电管理机构规定的微功率短距离无线电发射设备以外的无线电台（站）的，应当依法向无线电主管部门申请取得无线电台执照。
条件义务
-/
def check_0bb85db506d1_19 : Clause := .duty "设置、使用除地面公众移动通信终端、单收无线电台（站）、国家无线电管理机构规定的微功率短距离无线电发射设备以外的无线电台（站）的" "" "依法向无线电主管部门申请取得无线电台执照"
theorem rule_0bb85db506d1_19 (f : Key → Fact) :
    evaluate check_0bb85db506d1_19 f = .opposed ↔ Opposed check_0bb85db506d1_19 f :=
  opposed_iff _ _
example : probes check_0bb85db506d1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十六条（节选）　无线电监测设施与通信、市政等基础设施及其附属设施适宜共建共享的，应当实行共建共享。
条件义务
-/
def check_0bb85db506d1_36 : Clause := .duty "无线电监测设施与通信、市政等基础设施及其附属设施适宜共建共享的" "" "实行共建共享"
theorem rule_0bb85db506d1_36 (f : Key → Fact) :
    evaluate check_0bb85db506d1_36 f = .opposed ↔ Opposed check_0bb85db506d1_36 f :=
  opposed_iff _ _
example : probes check_0bb85db506d1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十九条（节选）　无线电发射设备和辐射无线电波的非无线电设备对船舶、航天器、航空器、铁路机车专用的无线电导航、遇险救助、安全通信和国防通信等涉及人身安全和国防安全的无线电频率产生有害干扰的，无线电主管部门应当责令有关单位或者个人立即停止发射或者采取其他有效措施消除有害干扰。
条件义务
-/
def check_0bb85db506d1_39 : Clause := .duty "无线电发射设备和辐射无线电波的非无线电设备对船舶、航天器、航空器、铁路机车专用的无线电导航、遇险救助、安全通信和国防通信等涉及人身安全和国防安全的无线电频率产生有害干扰的" "无线电主管部门" "责令有关单位或者个人立即停止发射或者采取其他有效措施消除有害干扰"
theorem rule_0bb85db506d1_39 (f : Key → Fact) :
    evaluate check_0bb85db506d1_39 f = .opposed ↔ Opposed check_0bb85db506d1_39 f :=
  opposed_iff _ _
example : probes check_0bb85db506d1_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十四条（节选）　无线电主管部门应当及时处理，并将处理情况告知投诉人。
并列义务
-/
def check_0bb85db506d1_44 : Clause := .both "无线电主管部门" "及时处理" "将处理情况告知投诉人"
theorem rule_0bb85db506d1_44 (f : Key → Fact) :
    evaluate check_0bb85db506d1_44 f = .opposed ↔ Opposed check_0bb85db506d1_44 f :=
  opposed_iff _ _
example : probes check_0bb85db506d1_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十六条（节选）　市场监督管理部门应当配合监督检查，并及时向无线电主管部门通报其在市场监督管理执法过程中发现的违法生产、销售无线电发射设备的行为。
并列义务
-/
def check_0bb85db506d1_46 : Clause := .both "市场监督管理部门" "配合监督检查" "及时向无线电主管部门通报其在市场监督管理执法过程中发现的违法生产、销售无线电发射设备的行为"
theorem rule_0bb85db506d1_46 (f : Key → Fact) :
    evaluate check_0bb85db506d1_46 f = .opposed ↔ Opposed check_0bb85db506d1_46 f :=
  opposed_iff _ _
example : probes check_0bb85db506d1_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第六十五条（节选）　在机场内需要临时占用或者挖掘道路的，应当征得民航管理机构同意。
条件义务
-/
def check_655d09f74285_65 : Clause := .duty "在机场内需要临时占用或者挖掘道路的" "" "征得民航管理机构同意"
theorem rule_655d09f74285_65 (f : Key → Fact) :
    evaluate check_655d09f74285_65 f = .opposed ↔ Opposed check_655d09f74285_65 f :=
  opposed_iff _ _
example : probes check_655d09f74285_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第五条（节选）　外国组织和个人在自治区行政区域内进行气象活动的，必须经国务院气象主管机构会同有关部门批准。
条件义务
-/
def check_dab0a617fa17_5 : Clause := .duty "外国组织和个人在自治区行政区域内进行气象活动的" "" "经国务院气象主管机构会同有关部门批准"
theorem rule_dab0a617fa17_5 (f : Key → Fact) :
    evaluate check_dab0a617fa17_5 f = .opposed ↔ Opposed check_dab0a617fa17_5 f :=
  opposed_iff _ _
example : probes check_dab0a617fa17_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第十一条（节选）　质量不符合要求的，施工单位必须返工或者采取补救措施。
条件义务
-/
def check_f40b13485c62_11 : Clause := .duty "质量不符合要求的" "施工单位" "返工或者采取补救措施"
theorem rule_f40b13485c62_11 (f : Key → Fact) :
    evaluate check_f40b13485c62_11 f = .opposed ↔ Opposed check_f40b13485c62_11 f :=
  opposed_iff _ _
example : probes check_f40b13485c62_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第十七条（节选）　未取得上岗资格证书的，不得从事大中型水利工程管理工作。
条件禁止
-/
def check_f40b13485c62_17 : Clause := .ban "未取得上岗资格证书的" "" "从事大中型水利工程管理工作"
theorem rule_f40b13485c62_17 (f : Key → Fact) :
    evaluate check_f40b13485c62_17 f = .opposed ↔ Opposed check_f40b13485c62_17 f :=
  opposed_iff _ _
example : probes check_f40b13485c62_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第三十七条（节选）　自行建设污水处理设施的，应当确保设施正常运行并达标排放。
条件义务
-/
def check_1b3607fc53e0_37 : Clause := .duty "自行建设污水处理设施的" "" "确保设施正常运行并达标排放"
theorem rule_1b3607fc53e0_37 (f : Key → Fact) :
    evaluate check_1b3607fc53e0_37 f = .opposed ↔ Opposed check_1b3607fc53e0_37 f :=
  opposed_iff _ _
example : probes check_1b3607fc53e0_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第三十九条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉用水水质标准。
条件义务
-/
def check_1b3607fc53e0_39 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉用水水质标准"
theorem rule_1b3607fc53e0_39 (f : Key → Fact) :
    evaluate check_1b3607fc53e0_39 f = .opposed ↔ Opposed check_1b3607fc53e0_39 f :=
  opposed_iff _ _
example : probes check_1b3607fc53e0_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第四十八条（节选）　县级以上人民政府应当组织对沿河湖垃圾填埋场、加油站、矿山、尾矿库、危险废物处置场、工业园区等地下水重点污染源及其周边地下水环境风险隐患开展调查评估，并采取相应风险防范和治理措施。
并列义务
-/
def check_1b3607fc53e0_48 : Clause := .both "县级以上人民政府" "组织对沿河湖垃圾填埋场、加油站、矿山、尾矿库、危险废物处置场、工业园区等地下水重点污染源及其周边地下水环境风险隐患开展调查评估" "采取相应风险防范和治理措施"
theorem rule_1b3607fc53e0_48 (f : Key → Fact) :
    evaluate check_1b3607fc53e0_48 f = .opposed ↔ Opposed check_1b3607fc53e0_48 f :=
  opposed_iff _ _
example : probes check_1b3607fc53e0_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第三十五条（节选）　流动人口首次申领居住证的，办理单位不得收取任何费用。
条件禁止
-/
def check_485bb695aa8b_35 : Clause := .ban "流动人口首次申领居住证的" "办理单位" "收取任何费用"
theorem rule_485bb695aa8b_35 (f : Key → Fact) :
    evaluate check_485bb695aa8b_35 f = .opposed ↔ Opposed check_485bb695aa8b_35 f :=
  opposed_iff _ _
example : probes check_485bb695aa8b_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第二十六条（节选）　测绘项目实行招投标或者政府采购的，应当依照有关法律法规进行。
条件义务
-/
def check_b60c080c7ac0_26 : Clause := .duty "测绘项目实行招投标或者政府采购的" "" "依照有关法律法规进行"
theorem rule_b60c080c7ac0_26 (f : Key → Fact) :
    evaluate check_b60c080c7ac0_26 f = .opposed ↔ Opposed check_b60c080c7ac0_26 f :=
  opposed_iff _ _
example : probes check_b60c080c7ac0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第二十八条（节选）　测绘单位使用无人驾驶航空器从事测绘活动的，应当按照国家有关规定报空中交通管理机构批准和备案。
条件义务
-/
def check_b60c080c7ac0_28 : Clause := .duty "测绘单位使用无人驾驶航空器从事测绘活动的" "" "按照国家有关规定报空中交通管理机构批准和备案"
theorem rule_b60c080c7ac0_28 (f : Key → Fact) :
    evaluate check_b60c080c7ac0_28 f = .opposed ↔ Opposed check_b60c080c7ac0_28 f :=
  opposed_iff _ _
example : probes check_b60c080c7ac0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第四十条（节选）　地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的，应当遵守法律、法规关于个人信息保护的规定。
条件义务
-/
def check_b60c080c7ac0_40 : Clause := .duty "地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的" "" "遵守法律、法规关于个人信息保护的规定"
theorem rule_b60c080c7ac0_40 (f : Key → Fact) :
    evaluate check_b60c080c7ac0_40 f = .opposed ↔ Opposed check_b60c080c7ac0_40 f :=
  opposed_iff _ _
example : probes check_b60c080c7ac0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第五十条（节选）　同一建筑物有两个以上所有人的，应当共同建立、落实消防安全责任制。
条件义务
-/
def check_a62c00e7ea04_50 : Clause := .duty "同一建筑物有两个以上所有人的" "" "共同建立、落实消防安全责任制"
theorem rule_a62c00e7ea04_50 (f : Key → Fact) :
    evaluate check_a62c00e7ea04_50 f = .opposed ↔ Opposed check_a62c00e7ea04_50 f :=
  opposed_iff _ _
example : probes check_a62c00e7ea04_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第十七条（节选）　价格认定人员对涉案财物进行实物查验或者勘验的，应当如实记录。
条件义务
-/
def check_d7f4c34d8333_17 : Clause := .duty "价格认定人员对涉案财物进行实物查验或者勘验的" "" "如实记录"
theorem rule_d7f4c34d8333_17 (f : Key → Fact) :
    evaluate check_d7f4c34d8333_17 f = .opposed ↔ Opposed check_d7f4c34d8333_17 f :=
  opposed_iff _ _
example : probes check_d7f4c34d8333_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第十条（节选）　登山活动可能影响国家安全的，应当依法进行国家安全审查。
条件义务
-/
def check_f134837770a5_10 : Clause := .duty "登山活动可能影响国家安全的" "" "依法进行国家安全审查"
theorem rule_f134837770a5_10 (f : Key → Fact) :
    evaluate check_f134837770a5_10 f = .opposed ↔ Opposed check_f134837770a5_10 f :=
  opposed_iff _ _
example : probes check_f134837770a5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第二十二条（节选）　登山附带测绘的，登山活动发起单位应当向自治区人民政府自然资源主管部门汇交测绘成果资料。
条件义务
-/
def check_f134837770a5_22 : Clause := .duty "登山附带测绘的" "登山活动发起单位" "向自治区人民政府自然资源主管部门汇交测绘成果资料"
theorem rule_f134837770a5_22 (f : Key → Fact) :
    evaluate check_f134837770a5_22 f = .opposed ↔ Opposed check_f134837770a5_22 f :=
  opposed_iff _ _
example : probes check_f134837770a5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二十条（节选）　不列入大会议程的，应当向大会报告或者向提案人作出说明。
条件义务
-/
def check_53969ad9ee78_20 : Clause := .duty "不列入大会议程的" "" "向大会报告或者向提案人作出说明"
theorem rule_53969ad9ee78_20 (f : Key → Fact) :
    evaluate check_53969ad9ee78_20 f = .opposed ↔ Opposed check_53969ad9ee78_20 f :=
  opposed_iff _ _
example : probes check_53969ad9ee78_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十八条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_53969ad9ee78_38 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_53969ad9ee78_38 (f : Key → Fact) :
    evaluate check_53969ad9ee78_38 f = .opposed ↔ Opposed check_53969ad9ee78_38 f :=
  opposed_iff _ _
example : probes check_53969ad9ee78_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十八条（节选）　有关部门未能在期限内作出配套规定的，应当向自治区人民代表大会常务委员会说明情况。
条件义务
-/
def check_53969ad9ee78_68 : Clause := .duty "有关部门未能在期限内作出配套规定的" "" "向自治区人民代表大会常务委员会说明情况"
theorem rule_53969ad9ee78_68 (f : Key → Fact) :
    evaluate check_53969ad9ee78_68 f = .opposed ↔ Opposed check_53969ad9ee78_68 f :=
  opposed_iff _ _
example : probes check_53969ad9ee78_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十九条（节选）　制定和修改后的法规实施满两年的，法规实施机关应当向常务委员会书面报告法规实施情况。
条件义务
-/
def check_53969ad9ee78_69 : Clause := .duty "制定和修改后的法规实施满两年的" "法规实施机关" "向常务委员会书面报告法规实施情况"
theorem rule_53969ad9ee78_69 (f : Key → Fact) :
    evaluate check_53969ad9ee78_69 f = .opposed ↔ Opposed check_53969ad9ee78_69 f :=
  opposed_iff _ _
example : probes check_53969ad9ee78_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第九条（节选）　有关部门应当对举报人的相关信息予以保密，并对举报属实且发挥积极作用的人员进行奖励。
并列义务
-/
def check_40f5add89353_9 : Clause := .both "有关部门" "对举报人的相关信息予以保密" "对举报属实且发挥积极作用的人员进行奖励"
theorem rule_40f5add89353_9 (f : Key → Fact) :
    evaluate check_40f5add89353_9 f = .opposed ↔ Opposed check_40f5add89353_9 f :=
  opposed_iff _ _
example : probes check_40f5add89353_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十条（节选）　未取得药品生产许可证的，不得生产药品。
条件禁止
-/
def check_bcd8c72adc58_10 : Clause := .ban "未取得药品生产许可证的" "" "生产药品"
theorem rule_bcd8c72adc58_10 (f : Key → Fact) :
    evaluate check_bcd8c72adc58_10 f = .opposed ↔ Opposed check_bcd8c72adc58_10 f :=
  opposed_iff _ _
example : probes check_bcd8c72adc58_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十二条（节选）　药品上市许可持有人委托他人生产药品的，应当符合药品管理的有关规定。
条件义务
-/
def check_bcd8c72adc58_12 : Clause := .duty "药品上市许可持有人委托他人生产药品的" "" "符合药品管理的有关规定"
theorem rule_bcd8c72adc58_12 (f : Key → Fact) :
    evaluate check_bcd8c72adc58_12 f = .opposed ↔ Opposed check_bcd8c72adc58_12 f :=
  opposed_iff _ _
example : probes check_bcd8c72adc58_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十六条（节选）　未取得药品经营许可证的，不得经营药品。
条件禁止
-/
def check_bcd8c72adc58_16 : Clause := .ban "未取得药品经营许可证的" "" "经营药品"
theorem rule_bcd8c72adc58_16 (f : Key → Fact) :
    evaluate check_bcd8c72adc58_16 f = .opposed ↔ Opposed check_bcd8c72adc58_16 f :=
  opposed_iff _ _
example : probes check_bcd8c72adc58_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三十七条（节选）　自治区人民政府药品监督管理部门应当定期公告药品质量抽检结果，并建立药品质量评估制度。
并列义务
-/
def check_bcd8c72adc58_37 : Clause := .both "自治区人民政府药品监督管理部门" "定期公告药品质量抽检结果" "建立药品质量评估制度"
theorem rule_bcd8c72adc58_37 (f : Key → Fact) :
    evaluate check_bcd8c72adc58_37 f = .opposed ↔ Opposed check_bcd8c72adc58_37 f :=
  opposed_iff _ _
example : probes check_bcd8c72adc58_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第四十三条（节选）　县级以上人民政府市场监督管理部门应当对本行政区域内的药品广告进行监督，并依法查处违法药品广告。
并列义务
-/
def check_bcd8c72adc58_43 : Clause := .both "县级以上人民政府市场监督管理部门" "对本行政区域内的药品广告进行监督" "依法查处违法药品广告"
theorem rule_bcd8c72adc58_43 (f : Key → Fact) :
    evaluate check_bcd8c72adc58_43 f = .opposed ↔ Opposed check_bcd8c72adc58_43 f :=
  opposed_iff _ _
example : probes check_bcd8c72adc58_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第十八条（节选）　具备条件的，应当同时采取文字记录和音像记录全面有效记录执法行为。
条件义务
-/
def check_d6e4d08b4c84_18 : Clause := .duty "具备条件的" "" "同时采取文字记录和音像记录全面有效记录执法行为"
theorem rule_d6e4d08b4c84_18 (f : Key → Fact) :
    evaluate check_d6e4d08b4c84_18 f = .opposed ↔ Opposed check_d6e4d08b4c84_18 f :=
  opposed_iff _ _
example : probes check_d6e4d08b4c84_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十三条（节选）　见义勇为人员及其近亲属因其见义勇为产生的民事纠纷请求法律援助的，法律援助机构应当及时提供法律援助服务。
条件义务
-/
def check_9964549933cd_33 : Clause := .duty "见义勇为人员及其近亲属因其见义勇为产生的民事纠纷请求法律援助的" "法律援助机构" "及时提供法律援助服务"
theorem rule_9964549933cd_33 (f : Key → Fact) :
    evaluate check_9964549933cd_33 f = .opposed ↔ Opposed check_9964549933cd_33 f :=
  opposed_iff _ _
example : probes check_9964549933cd_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第二十条（节选）　财政监督检查结论确认被监督检查单位有违法行为的，应当作出财政检查决定。
条件义务
-/
def check_0ca0e597db78_20 : Clause := .duty "财政监督检查结论确认被监督检查单位有违法行为的" "" "作出财政检查决定"
theorem rule_0ca0e597db78_20 (f : Key → Fact) :
    evaluate check_0ca0e597db78_20 f = .opposed ↔ Opposed check_0ca0e597db78_20 f :=
  opposed_iff _ _
example : probes check_0ca0e597db78_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十四条（节选）　未经验收或者验收不合格的，电信业务经营者不得将其接入公用通信网。
条件禁止
-/
def check_6c815ebee569_14 : Clause := .ban "未经验收或者验收不合格的" "电信业务经营者" "将其接入公用通信网"
theorem rule_6c815ebee569_14 (f : Key → Fact) :
    evaluate check_6c815ebee569_14 f = .opposed ↔ Opposed check_6c815ebee569_14 f :=
  opposed_iff _ _
example : probes check_6c815ebee569_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十二条（节选）　后建单位应当与先建单位协商，并采取有效措施确保既有管线安全。
并列义务
-/
def check_6c815ebee569_22 : Clause := .both "后建单位" "与先建单位协商" "采取有效措施确保既有管线安全"
theorem rule_6c815ebee569_22 (f : Key → Fact) :
    evaluate check_6c815ebee569_22 f = .opposed ↔ Opposed check_6c815ebee569_22 f :=
  opposed_iff _ _
example : probes check_6c815ebee569_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十七条（节选）　未经登记的，不得上道路行驶。
条件禁止
-/
def check_cd73cbb174f5_27 : Clause := .ban "未经登记的" "" "上道路行驶"
theorem rule_cd73cbb174f5_27 (f : Key → Fact) :
    evaluate check_cd73cbb174f5_27 f = .opposed ↔ Opposed check_cd73cbb174f5_27 f :=
  opposed_iff _ _
example : probes check_cd73cbb174f5_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十七条（节选）　经营期满需要延续经营的，应当在期限届满六十日前重新提出申请。
条件义务
-/
def check_0ee86020247a_17 : Clause := .duty "经营期满需要延续经营的" "" "在期限届满六十日前重新提出申请"
theorem rule_0ee86020247a_17 (f : Key → Fact) :
    evaluate check_0ee86020247a_17 f = .opposed ↔ Opposed check_0ee86020247a_17 f :=
  opposed_iff _ _
example : probes check_0ee86020247a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十八条（节选）　通过服务质量投标取得班车客运经营权的，应当按照承诺的服务质量提供服务。
条件义务
-/
def check_0ee86020247a_18 : Clause := .duty "通过服务质量投标取得班车客运经营权的" "" "按照承诺的服务质量提供服务"
theorem rule_0ee86020247a_18 (f : Key → Fact) :
    evaluate check_0ee86020247a_18 f = .opposed ↔ Opposed check_0ee86020247a_18 f :=
  opposed_iff _ _
example : probes check_0ee86020247a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十一条（节选）　班车客运经营者开展定制客运服务的，应当向原许可机关备案。
条件义务
-/
def check_0ee86020247a_21 : Clause := .duty "班车客运经营者开展定制客运服务的" "" "向原许可机关备案"
theorem rule_0ee86020247a_21 (f : Key → Fact) :
    evaluate check_0ee86020247a_21 f = .opposed ↔ Opposed check_0ee86020247a_21 f :=
  opposed_iff _ _
example : probes check_0ee86020247a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三十八条（节选）　新建、改建、扩建公路的，应当与停靠站、招呼站等客运设施统一规划、同步设计、同步建设、同步验收。
条件义务
-/
def check_0ee86020247a_38 : Clause := .duty "新建、改建、扩建公路的" "" "与停靠站、招呼站等客运设施统一规划、同步设计、同步建设、同步验收"
theorem rule_0ee86020247a_38 (f : Key → Fact) :
    evaluate check_0ee86020247a_38 f = .opposed ↔ Opposed check_0ee86020247a_38 f :=
  opposed_iff _ _
example : probes check_0ee86020247a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第四十条（节选）　发现可疑或者违禁物品的，应当及时报告公安等相关部门。
条件义务
-/
def check_0ee86020247a_40 : Clause := .duty "发现可疑或者违禁物品的" "" "及时报告公安等相关部门"
theorem rule_0ee86020247a_40 (f : Key → Fact) :
    evaluate check_0ee86020247a_40 f = .opposed ↔ Opposed check_0ee86020247a_40 f :=
  opposed_iff _ _
example : probes check_0ee86020247a_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
