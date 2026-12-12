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

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第三十条（节选）　生产、销售或者提供含有计算机信息网络远程控制、密码猜解、漏洞检测、信息群发技术的产品和工具的，应当报地级以上市人民政府公安机关备案。
条件义务
-/
def check_ff0f08617738_30 : Clause := .duty "生产、销售或者提供含有计算机信息网络远程控制、密码猜解、漏洞检测、信息群发技术的产品和工具的" "" "报地级以上市人民政府公安机关备案"
theorem rule_ff0f08617738_30 (f : Key → Fact) :
    evaluate check_ff0f08617738_30 f = .opposed ↔ Opposed check_ff0f08617738_30 f :=
  opposed_iff _ _
example : probes check_ff0f08617738_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第三十六条（节选）　运营、使用单位应当按照整改通知要求进行整改，并将整改报告向公安机关备案。
并列义务
-/
def check_ff0f08617738_36 : Clause := .both "运营、使用单位" "按照整改通知要求进行整改" "将整改报告向公安机关备案"
theorem rule_ff0f08617738_36 (f : Key → Fact) :
    evaluate check_ff0f08617738_36 f = .opposed ↔ Opposed check_ff0f08617738_36 f :=
  opposed_iff _ _
example : probes check_ff0f08617738_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第七条（节选）　机动车驾驶人在实习期内驾驶机动车的，应当按照规定在车辆后部明显位置粘贴或者悬挂实习标志。
条件义务
-/
def check_9798e26ad56c_7 : Clause := .duty "机动车驾驶人在实习期内驾驶机动车的" "" "按照规定在车辆后部明显位置粘贴或者悬挂实习标志"
theorem rule_9798e26ad56c_7 (f : Key → Fact) :
    evaluate check_9798e26ad56c_7 f = .opposed ↔ Opposed check_9798e26ad56c_7 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第十条（节选）　机动车未按照规定进行安全技术检验上道路行驶的，应当扣留机动车进行强制检验。
条件义务
-/
def check_9798e26ad56c_10 : Clause := .duty "机动车未按照规定进行安全技术检验上道路行驶的" "" "扣留机动车进行强制检验"
theorem rule_9798e26ad56c_10 (f : Key → Fact) :
    evaluate check_9798e26ad56c_10 f = .opposed ↔ Opposed check_9798e26ad56c_10 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十三条（节选）　使用移动测速设备测速的，应当由交通警察操作。
条件义务
-/
def check_9798e26ad56c_23 : Clause := .duty "使用移动测速设备测速的" "" "由交通警察操作"
theorem rule_9798e26ad56c_23 (f : Key → Fact) :
    evaluate check_9798e26ad56c_23 f = .opposed ↔ Opposed check_9798e26ad56c_23 f :=
  opposed_iff _ _
example : probes check_9798e26ad56c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第十二条（节选）　班车客运经营权、包车客运经营权同一申请事项有三个以上申请人的，交通运输主管部门应当通过服务质量招标的方式作出许可。
条件义务
-/
def check_853061e5b1f4_12 : Clause := .duty "班车客运经营权、包车客运经营权同一申请事项有三个以上申请人的" "交通运输主管部门" "通过服务质量招标的方式作出许可"
theorem rule_853061e5b1f4_12 (f : Key → Fact) :
    evaluate check_853061e5b1f4_12 f = .opposed ↔ Opposed check_853061e5b1f4_12 f :=
  opposed_iff _ _
example : probes check_853061e5b1f4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第二十四条（节选）　经营直通港澳班车客运的，应当进入道路旅客运输站场或者交通运输主管部门核准的场所经营。
条件义务
-/
def check_853061e5b1f4_24 : Clause := .duty "经营直通港澳班车客运的" "" "进入道路旅客运输站场或者交通运输主管部门核准的场所经营"
theorem rule_853061e5b1f4_24 (f : Key → Fact) :
    evaluate check_853061e5b1f4_24 f = .opposed ↔ Opposed check_853061e5b1f4_24 f :=
  opposed_iff _ _
example : probes check_853061e5b1f4_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第三十二条（节选）　机动车维修质量检验经营者应当如实出具检测报告、检验结果证明，并对其真实性和准确性承担法律责任。
并列义务
-/
def check_853061e5b1f4_32 : Clause := .both "机动车维修质量检验经营者" "如实出具检测报告、检验结果证明" "对其真实性和准确性承担法律责任"
theorem rule_853061e5b1f4_32 (f : Key → Fact) :
    evaluate check_853061e5b1f4_32 f = .opposed ↔ Opposed check_853061e5b1f4_32 f :=
  opposed_iff _ _
example : probes check_853061e5b1f4_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四十五条（节选）　道路运输经营者、机动车驾驶员培训机构应当到符合国家相关标准的机动车检测机构进行检测、评定运输车辆的技术等级，并向交通运输主管部门报送检测报告。
并列义务
-/
def check_853061e5b1f4_45 : Clause := .both "道路运输经营者、机动车驾驶员培训机构" "到符合国家相关标准的机动车检测机构进行检测、评定运输车辆的技术等级" "向交通运输主管部门报送检测报告"
theorem rule_853061e5b1f4_45 (f : Key → Fact) :
    evaluate check_853061e5b1f4_45 f = .opposed ↔ Opposed check_853061e5b1f4_45 f :=
  opposed_iff _ _
example : probes check_853061e5b1f4_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十四条（节选）　人工繁育非国家重点保护野生动物的，应当持有证明野生动物种源的猎捕、进出口、人工繁育或者专用标识等合法来源证明。
条件义务
-/
def check_325032f06bc0_14 : Clause := .duty "人工繁育非国家重点保护野生动物的" "" "持有证明野生动物种源的猎捕、进出口、人工繁育或者专用标识等合法来源证明"
theorem rule_325032f06bc0_14 (f : Key → Fact) :
    evaluate check_325032f06bc0_14 f = .opposed ↔ Opposed check_325032f06bc0_14 f :=
  opposed_iff _ _
example : probes check_325032f06bc0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十八条（节选）　发现野生动物异常死亡的，应当立即向野生动物保护主管部门或者动物疫病预防控制机构报告。
条件义务
-/
def check_325032f06bc0_28 : Clause := .duty "发现野生动物异常死亡的" "" "立即向野生动物保护主管部门或者动物疫病预防控制机构报告"
theorem rule_325032f06bc0_28 (f : Key → Fact) :
    evaluate check_325032f06bc0_28 f = .opposed ↔ Opposed check_325032f06bc0_28 f :=
  opposed_iff _ _
example : probes check_325032f06bc0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十条（节选）　铁路运输企业发现铁路线路安全保护区内既有建筑物、构筑物危及铁路运输安全的，应当及时告知其产权人或者管理人采取安全防护措施。
条件义务
-/
def check_e0da50bc38ba_20 : Clause := .duty "铁路运输企业发现铁路线路安全保护区内既有建筑物、构筑物危及铁路运输安全的" "" "及时告知其产权人或者管理人采取安全防护措施"
theorem rule_e0da50bc38ba_20 (f : Key → Fact) :
    evaluate check_e0da50bc38ba_20 f = .opposed ↔ Opposed check_e0da50bc38ba_20 f :=
  opposed_iff _ _
example : probes check_e0da50bc38ba_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十九条（节选）　没有国家标准、行业标准和技术规范的，铁路建设单位或者铁路运输企业应当与从业单位约定保障铁路建设工程质量和安全管理的具体措施及责任。
条件义务
-/
def check_e0da50bc38ba_29 : Clause := .duty "没有国家标准、行业标准和技术规范的" "铁路建设单位或者铁路运输企业" "与从业单位约定保障铁路建设工程质量和安全管理的具体措施及责任"
theorem rule_e0da50bc38ba_29 (f : Key → Fact) :
    evaluate check_e0da50bc38ba_29 f = .opposed ↔ Opposed check_e0da50bc38ba_29 f :=
  opposed_iff _ _
example : probes check_e0da50bc38ba_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十一条（节选）　道路与高速铁路并行的，应当提高防撞等级设置防护设施。
条件义务
-/
def check_e0da50bc38ba_31 : Clause := .duty "道路与高速铁路并行的" "" "提高防撞等级设置防护设施"
theorem rule_e0da50bc38ba_31 (f : Key → Fact) :
    evaluate check_e0da50bc38ba_31 f = .opposed ↔ Opposed check_e0da50bc38ba_31 f :=
  opposed_iff _ _
example : probes check_e0da50bc38ba_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第五条（节选）　省、地级以上市人民政府应当在资金、人才培养、设施建设等方面加强对少数民族地区、贫困地区非物质文化遗产保护、保存工作的扶持，并在其设立的非物质文化遗产保护专项资金中加大对本行政区域内少数民族地区、贫困地区的扶持力度。
并列义务
-/
def check_f545c813c3d9_5 : Clause := .both "省、地级以上市人民政府" "在资金、人才培养、设施建设等方面加强对少数民族地区、贫困地区非物质文化遗产保护、保存工作的扶持" "在其设立的非物质文化遗产保护专项资金中加大对本行政区域内少数民族地区、贫困地区的扶持力度"
theorem rule_f545c813c3d9_5 (f : Key → Fact) :
    evaluate check_f545c813c3d9_5 f = .opposed ↔ Opposed check_f545c813c3d9_5 f :=
  opposed_iff _ _
example : probes check_f545c813c3d9_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第十三条（节选）　申请主体为非申请项目传承人（团体）的，应当获得申请项目传承人（团体）的授权。
条件义务
-/
def check_f545c813c3d9_13 : Clause := .duty "申请主体为非申请项目传承人（团体）的" "" "获得申请项目传承人（团体）的授权"
theorem rule_f545c813c3d9_13 (f : Key → Fact) :
    evaluate check_f545c813c3d9_13 f = .opposed ↔ Opposed check_f545c813c3d9_13 f :=
  opposed_iff _ _
example : probes check_f545c813c3d9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第二十六条（节选）　公民、法人和其他组织推荐非物质文化遗产代表性项目的代表性传承人的，应当征得被推荐人的书面同意。
条件义务
-/
def check_f545c813c3d9_26 : Clause := .duty "公民、法人和其他组织推荐非物质文化遗产代表性项目的代表性传承人的" "" "征得被推荐人的书面同意"
theorem rule_f545c813c3d9_26 (f : Key → Fact) :
    evaluate check_f545c813c3d9_26 f = .opposed ↔ Opposed check_f545c813c3d9_26 f :=
  opposed_iff _ _
example : probes check_f545c813c3d9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第十三条（节选）　革命遗址所在区域符合历史文化名城、名镇、名村、街区申报条件的，应当依法组织申报。
条件义务
-/
def check_7bb08f1a1c01_13 : Clause := .duty "革命遗址所在区域符合历史文化名城、名镇、名村、街区申报条件的" "" "依法组织申报"
theorem rule_7bb08f1a1c01_13 (f : Key → Fact) :
    evaluate check_7bb08f1a1c01_13 f = .opposed ↔ Opposed check_7bb08f1a1c01_13 f :=
  opposed_iff _ _
example : probes check_7bb08f1a1c01_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二十五条（节选）　因特殊情况不能避开的，应当对革命遗址实施原址保护。
条件义务
-/
def check_7bb08f1a1c01_25 : Clause := .duty "因特殊情况不能避开的" "" "对革命遗址实施原址保护"
theorem rule_7bb08f1a1c01_25 (f : Key → Fact) :
    evaluate check_7bb08f1a1c01_25 f = .opposed ↔ Opposed check_7bb08f1a1c01_25 f :=
  opposed_iff _ _
example : probes check_7bb08f1a1c01_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二十六条（节选）　革命遗址已经损毁但具备修复条件的，革命遗址保护有关主管部门应当按照国家和省的规定组织修复工作。
条件义务
-/
def check_7bb08f1a1c01_26 : Clause := .duty "革命遗址已经损毁但具备修复条件的" "革命遗址保护有关主管部门" "按照国家和省的规定组织修复工作"
theorem rule_7bb08f1a1c01_26 (f : Key → Fact) :
    evaluate check_7bb08f1a1c01_26 f = .opposed ↔ Opposed check_7bb08f1a1c01_26 f :=
  opposed_iff _ _
example : probes check_7bb08f1a1c01_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第三十一条（节选）　纪念设施新建或者改扩建的，应当按照相关规定逐级申报批准后方可组织实施。
条件义务
-/
def check_7bb08f1a1c01_31 : Clause := .duty "纪念设施新建或者改扩建的" "" "按照相关规定逐级申报批准后方可组织实施"
theorem rule_7bb08f1a1c01_31 (f : Key → Fact) :
    evaluate check_7bb08f1a1c01_31 f = .opposed ↔ Opposed check_7bb08f1a1c01_31 f :=
  opposed_iff _ _
example : probes check_7bb08f1a1c01_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第十二条（节选）　省、设区的市人民代表大会有关专门委员会应当在收到预算草案初步方案十五日内对其进行初步审查，并提出初步审查意见。
并列义务
-/
def check_591612901918_12 : Clause := .both "省、设区的市人民代表大会有关专门委员会" "在收到预算草案初步方案十五日内对其进行初步审查" "提出初步审查意见"
theorem rule_591612901918_12 (f : Key → Fact) :
    evaluate check_591612901918_12 f = .opposed ↔ Opposed check_591612901918_12 f :=
  opposed_iff _ _
example : probes check_591612901918_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十八条（节选）　各级人民政府应当责成审计部门及时进行审计，并向本级人民代表大会常务委员会报告审计结果。
并列义务
-/
def check_591612901918_28 : Clause := .both "各级人民政府" "责成审计部门及时进行审计" "向本级人民代表大会常务委员会报告审计结果"
theorem rule_591612901918_28 (f : Key → Fact) :
    evaluate check_591612901918_28 f = .opposed ↔ Opposed check_591612901918_28 f :=
  opposed_iff _ _
example : probes check_591612901918_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第十二条（节选）　有关主管机关应当及时对审计机关提出的处理、处罚意见进行处理，并将处理结果及时通报审计机关。
并列义务
-/
def check_25e18ebc5137_12 : Clause := .both "有关主管机关" "及时对审计机关提出的处理、处罚意见进行处理" "将处理结果及时通报审计机关"
theorem rule_25e18ebc5137_12 (f : Key → Fact) :
    evaluate check_25e18ebc5137_12 f = .opposed ↔ Opposed check_25e18ebc5137_12 f :=
  opposed_iff _ _
example : probes check_25e18ebc5137_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第十八条（节选）　县级以上人民政府因特殊情况需要推迟报告的，应当在期限届满前报本级人民代表大会常务委员会同意。
条件义务
-/
def check_25e18ebc5137_18 : Clause := .duty "县级以上人民政府因特殊情况需要推迟报告的" "" "在期限届满前报本级人民代表大会常务委员会同意"
theorem rule_25e18ebc5137_18 (f : Key → Fact) :
    evaluate check_25e18ebc5137_18 f = .opposed ↔ Opposed check_25e18ebc5137_18 f :=
  opposed_iff _ _
example : probes check_25e18ebc5137_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第十三条（节选）　发现可能涉及未成年人网络违法犯罪行为的，应当及时向网信、公安等有关部门报告。
条件义务
-/
def check_f20e1015ece9_13 : Clause := .duty "发现可能涉及未成年人网络违法犯罪行为的" "" "及时向网信、公安等有关部门报告"
theorem rule_f20e1015ece9_13 (f : Key → Fact) :
    evaluate check_f20e1015ece9_13 f = .opposed ↔ Opposed check_f20e1015ece9_13 f :=
  opposed_iff _ _
example : probes check_f20e1015ece9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十一条（节选）　发现未成年人有不良行为的，应当及时制止并加强管教。
条件义务
-/
def check_f20e1015ece9_31 : Clause := .duty "发现未成年人有不良行为的" "" "及时制止并加强管教"
theorem rule_f20e1015ece9_31 (f : Key → Fact) :
    evaluate check_f20e1015ece9_31 f = .opposed ↔ Opposed check_f20e1015ece9_31 f :=
  opposed_iff _ _
example : probes check_f20e1015ece9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十六条（节选）　餐饮服务提供者通过网络向消费者销售食品的，应当在容器或者包装上标注制作时间、保质期或者食用时间提示、经营者名称和联系方式等信息。
条件义务
-/
def check_963e732d8d37_26 : Clause := .duty "餐饮服务提供者通过网络向消费者销售食品的" "" "在容器或者包装上标注制作时间、保质期或者食用时间提示、经营者名称和联系方式等信息"
theorem rule_963e732d8d37_26 (f : Key → Fact) :
    evaluate check_963e732d8d37_26 f = .opposed ↔ Opposed check_963e732d8d37_26 f :=
  opposed_iff _ _
example : probes check_963e732d8d37_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五十四条（节选）　县级以上人民政府食品安全监督管理部门和其他有关部门发现无公害农产品、绿色食品、有机农产品、农产品地理标志产品虚假标注认证标志或者已不符合认证标准的，应当及时通报认证部门或者相关监管部门依法查处。
条件义务
-/
def check_963e732d8d37_54 : Clause := .duty "县级以上人民政府食品安全监督管理部门和其他有关部门发现无公害农产品、绿色食品、有机农产品、农产品地理标志产品虚假标注认证标志或者已不符合认证标准的" "" "及时通报认证部门或者相关监管部门依法查处"
theorem rule_963e732d8d37_54 (f : Key → Fact) :
    evaluate check_963e732d8d37_54 f = .opposed ↔ Opposed check_963e732d8d37_54 f :=
  opposed_iff _ _
example : probes check_963e732d8d37_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第十八条（节选）　学生要求自行联系实习单位的，应当经学校同意。
条件义务
-/
def check_ba9d2c273243_18 : Clause := .duty "学生要求自行联系实习单位的" "" "经学校同意"
theorem rule_ba9d2c273243_18 (f : Key → Fact) :
    evaluate check_ba9d2c273243_18 f = .opposed ↔ Opposed check_ba9d2c273243_18 f :=
  opposed_iff _ _
example : probes check_ba9d2c273243_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四十四条（节选）　见习人员见习期间或者期满后被见习单位正式录用的，见习单位应当及时与其签订劳动合同。
条件义务
-/
def check_ba9d2c273243_44 : Clause := .duty "见习人员见习期间或者期满后被见习单位正式录用的" "见习单位" "及时与其签订劳动合同"
theorem rule_ba9d2c273243_44 (f : Key → Fact) :
    evaluate check_ba9d2c273243_44 f = .opposed ↔ Opposed check_ba9d2c273243_44 f :=
  opposed_iff _ _
example : probes check_ba9d2c273243_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四十五条（节选）　毕业生有创业愿望的，政府所属人才中介服务机构、公共就业服务机构应当提供项目开发、方案设计、风险评估、开业指导、融资服务、跟踪扶持等创业服务。
条件义务
-/
def check_ba9d2c273243_45 : Clause := .duty "毕业生有创业愿望的" "政府所属人才中介服务机构、公共就业服务机构" "提供项目开发、方案设计、风险评估、开业指导、融资服务、跟踪扶持等创业服务"
theorem rule_ba9d2c273243_45 (f : Key → Fact) :
    evaluate check_ba9d2c273243_45 f = .opposed ↔ Opposed check_ba9d2c273243_45 f :=
  opposed_iff _ _
example : probes check_ba9d2c273243_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
