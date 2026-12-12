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

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第十条（节选）　自然资源督察事项涉及农村宅基地和森林、草地、湿地、水、河道砂石等自然资源管理情况的，省人民政府自然资源主管部门应当邀请其他负有自然资源监督检查职责的相关部门参加自然资源督察工作。
条件义务
-/
def check_b5ac868be2cc_10 : Clause := .duty "自然资源督察事项涉及农村宅基地和森林、草地、湿地、水、河道砂石等自然资源管理情况的" "省人民政府自然资源主管部门" "邀请其他负有自然资源监督检查职责的相关部门参加自然资源督察工作"
theorem rule_b5ac868be2cc_10 (f : Key → Fact) :
    evaluate check_b5ac868be2cc_10 f = .opposed ↔ Opposed check_b5ac868be2cc_10 f :=
  opposed_iff _ _
example : probes check_b5ac868be2cc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二十条（节选）　血防区公民应当按照所在地县级人民政府卫生健康主管部门的要求接受血吸虫病的检查治疗，并配合同级农业农村主管部门对家畜进行血吸虫病的检查治疗。
并列义务
-/
def check_aa4bd11ffd86_20 : Clause := .both "血防区公民" "按照所在地县级人民政府卫生健康主管部门的要求接受血吸虫病的检查治疗" "配合同级农业农村主管部门对家畜进行血吸虫病的检查治疗"
theorem rule_aa4bd11ffd86_20 (f : Key → Fact) :
    evaluate check_aa4bd11ffd86_20 f = .opposed ↔ Opposed check_aa4bd11ffd86_20 f :=
  opposed_iff _ _
example : probes check_aa4bd11ffd86_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二十四条（节选）　血防区和非血防区出现血吸虫病疫情的，卫生健康主管部门应当及时向本级人民政府和上级卫生健康主管部门报告。
条件义务
-/
def check_aa4bd11ffd86_24 : Clause := .duty "血防区和非血防区出现血吸虫病疫情的" "卫生健康主管部门" "及时向本级人民政府和上级卫生健康主管部门报告"
theorem rule_aa4bd11ffd86_24 (f : Key → Fact) :
    evaluate check_aa4bd11ffd86_24 f = .opposed ↔ Opposed check_aa4bd11ffd86_24 f :=
  opposed_iff _ _
example : probes check_aa4bd11ffd86_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十六条（节选）　需新增加检验、测试项目的，应当申请单项计量认证。
条件义务
-/
def check_43fb2cfbb66b_16 : Clause := .duty "需新增加检验、测试项目的" "" "申请单项计量认证"
theorem rule_43fb2cfbb66b_16 (f : Key → Fact) :
    evaluate check_43fb2cfbb66b_16 f = .opposed ↔ Opposed check_43fb2cfbb66b_16 f :=
  opposed_iff _ _
example : probes check_43fb2cfbb66b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二十三条（节选）　生产、销售定量包装商品的，应当在包装的显著位置用中文、数值和法定计量单位清晰标注净含量。
条件义务
-/
def check_43fb2cfbb66b_23 : Clause := .duty "生产、销售定量包装商品的" "" "在包装的显著位置用中文、数值和法定计量单位清晰标注净含量"
theorem rule_43fb2cfbb66b_23 (f : Key → Fact) :
    evaluate check_43fb2cfbb66b_23 f = .opposed ↔ Opposed check_43fb2cfbb66b_23 f :=
  opposed_iff _ _
example : probes check_43fb2cfbb66b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第十七条（节选）　未取得提供者或者被监督对象签字或者盖章的，财政监督检查人员应当注明原因。
条件义务
-/
def check_423aa4a7cf33_17 : Clause := .duty "未取得提供者或者被监督对象签字或者盖章的" "财政监督检查人员" "注明原因"
theorem rule_423aa4a7cf33_17 (f : Key → Fact) :
    evaluate check_423aa4a7cf33_17 f = .opposed ↔ Opposed check_423aa4a7cf33_17 f :=
  opposed_iff _ _
example : probes check_423aa4a7cf33_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二十二条（节选）　受移送机关应当自收到移送通知书后依法及时处理，并将处理情况书面告知移送的财政主管部门。
并列义务
-/
def check_423aa4a7cf33_22 : Clause := .both "受移送机关" "自收到移送通知书后依法及时处理" "将处理情况书面告知移送的财政主管部门"
theorem rule_423aa4a7cf33_22 (f : Key → Fact) :
    evaluate check_423aa4a7cf33_22 f = .opposed ↔ Opposed check_423aa4a7cf33_22 f :=
  opposed_iff _ _
example : probes check_423aa4a7cf33_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二十八条（节选）　财政主管部门应当为举报单位和个人保密，并按照有关规定对举报有功人员给予奖励。
并列义务
-/
def check_423aa4a7cf33_28 : Clause := .both "财政主管部门" "为举报单位和个人保密" "按照有关规定对举报有功人员给予奖励"
theorem rule_423aa4a7cf33_28 (f : Key → Fact) :
    evaluate check_423aa4a7cf33_28 f = .opposed ↔ Opposed check_423aa4a7cf33_28 f :=
  opposed_iff _ _
example : probes check_423aa4a7cf33_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十一条（节选）　灌区水利工程管理范围内的集体土地需要征收的，省管理局应当依法办理审批和登记手续。
条件义务
-/
def check_8b6d3b098901_11 : Clause := .duty "灌区水利工程管理范围内的集体土地需要征收的" "省管理局" "依法办理审批和登记手续"
theorem rule_8b6d3b098901_11 (f : Key → Fact) :
    evaluate check_8b6d3b098901_11 f = .opposed ↔ Opposed check_8b6d3b098901_11 f :=
  opposed_iff _ _
example : probes check_8b6d3b098901_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十二条（节选）　利用灌区水利工程设施、渠道水域从事旅游项目的，应当按照《江西省实施〈中华人民共和国防洪法〉办法》第十三条的规定办理。
条件义务
-/
def check_8b6d3b098901_12 : Clause := .duty "利用灌区水利工程设施、渠道水域从事旅游项目的" "" "按照《江西省实施〈中华人民共和国防洪法〉办法》第十三条的规定办理"
theorem rule_8b6d3b098901_12 (f : Key → Fact) :
    evaluate check_8b6d3b098901_12 f = .opposed ↔ Opposed check_8b6d3b098901_12 f :=
  opposed_iff _ _
example : probes check_8b6d3b098901_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第九条（节选）　经营期限届满需要继续经营的，应当在届满六十日前重新提出申请。
条件义务
-/
def check_27675f8628bd_9 : Clause := .duty "经营期限届满需要继续经营的" "" "在届满六十日前重新提出申请"
theorem rule_27675f8628bd_9 (f : Key → Fact) :
    evaluate check_27675f8628bd_9 f = .opposed ↔ Opposed check_27675f8628bd_9 f :=
  opposed_iff _ _
example : probes check_27675f8628bd_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第二十条（节选）　经营期限届满需要继续经营的，应当在届满六十日前重新提出申请。
条件义务
-/
def check_27675f8628bd_20 : Clause := .duty "经营期限届满需要继续经营的" "" "在届满六十日前重新提出申请"
theorem rule_27675f8628bd_20 (f : Key → Fact) :
    evaluate check_27675f8628bd_20 f = .opposed ↔ Opposed check_27675f8628bd_20 f :=
  opposed_iff _ _
example : probes check_27675f8628bd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第二十七条（节选）　经营期限届满需要继续经营的，应当在届满六十日前重新提出申请。
条件义务
-/
def check_27675f8628bd_27 : Clause := .duty "经营期限届满需要继续经营的" "" "在届满六十日前重新提出申请"
theorem rule_27675f8628bd_27 (f : Key → Fact) :
    evaluate check_27675f8628bd_27 f = .opposed ↔ Opposed check_27675f8628bd_27 f :=
  opposed_iff _ _
example : probes check_27675f8628bd_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十六条（节选）　涉及超限运输的，应当依法办理相应手续。
条件义务
-/
def check_27675f8628bd_36 : Clause := .duty "涉及超限运输的" "" "依法办理相应手续"
theorem rule_27675f8628bd_36 (f : Key → Fact) :
    evaluate check_27675f8628bd_36 f = .opposed ↔ Opposed check_27675f8628bd_36 f :=
  opposed_iff _ _
example : probes check_27675f8628bd_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第五十七条（节选）　道路运输经营者应当建立车辆技术和维护档案，并实行一车一档。
并列义务
-/
def check_27675f8628bd_57 : Clause := .both "道路运输经营者" "建立车辆技术和维护档案" "实行一车一档"
theorem rule_27675f8628bd_57 (f : Key → Fact) :
    evaluate check_27675f8628bd_57 f = .opposed ↔ Opposed check_27675f8628bd_57 f :=
  opposed_iff _ _
example : probes check_27675f8628bd_57 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第四条（节选）　自然人生前表示捐献意愿的，任何组织或者个人不得改变其捐献意愿。
条件禁止
-/
def check_81daaf1c6ef2_4 : Clause := .ban "自然人生前表示捐献意愿的" "任何组织或者个人" "改变其捐献意愿"
theorem rule_81daaf1c6ef2_4 (f : Key → Fact) :
    evaluate check_81daaf1c6ef2_4 f = .opposed ↔ Opposed check_81daaf1c6ef2_4 f :=
  opposed_iff _ _
example : probes check_81daaf1c6ef2_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第三十九条（节选）　经营快递业务的企业接受网络销售、电视销售等经营者委托提供快递服务的，应当与委托方签订安全保障协议。
条件义务
-/
def check_16f0dc247c9c_39 : Clause := .duty "经营快递业务的企业接受网络销售、电视销售等经营者委托提供快递服务的" "" "与委托方签订安全保障协议"
theorem rule_16f0dc247c9c_39 (f : Key → Fact) :
    evaluate check_16f0dc247c9c_39 f = .opposed ↔ Opposed check_16f0dc247c9c_39 f :=
  opposed_iff _ _
example : probes check_16f0dc247c9c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第二条（节选）　在本省行政区域内从事采石取土生产经营和管理活动的，应当遵守本办法。
条件义务
-/
def check_def7f30fb3e0_2 : Clause := .duty "在本省行政区域内从事采石取土生产经营和管理活动的" "" "遵守本办法"
theorem rule_def7f30fb3e0_2 (f : Key → Fact) :
    evaluate check_def7f30fb3e0_2 f = .opposed ↔ Opposed check_def7f30fb3e0_2 f :=
  opposed_iff _ _
example : probes check_def7f30fb3e0_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十六条（节选）　对严重危及人民生命财产安全的，必须立即关闭。
条件义务
-/
def check_def7f30fb3e0_16 : Clause := .duty "对严重危及人民生命财产安全的" "" "立即关闭"
theorem rule_def7f30fb3e0_16 (f : Key → Fact) :
    evaluate check_def7f30fb3e0_16 f = .opposed ↔ Opposed check_def7f30fb3e0_16 f :=
  opposed_iff _ _
example : probes check_def7f30fb3e0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十八条（节选）　采石取土企业应当如实报告有关情况，并向县级以上人民政府自然资源主管部门提交矿产资源开发利用情况年度统计报表和年度报告。
并列义务
-/
def check_def7f30fb3e0_18 : Clause := .both "采石取土企业" "如实报告有关情况" "向县级以上人民政府自然资源主管部门提交矿产资源开发利用情况年度统计报表和年度报告"
theorem rule_def7f30fb3e0_18 (f : Key → Fact) :
    evaluate check_def7f30fb3e0_18 f = .opposed ↔ Opposed check_def7f30fb3e0_18 f :=
  opposed_iff _ _
example : probes check_def7f30fb3e0_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十七条（节选）　船舶载运的货物易散发有毒有害气体、有机物废气、粉尘物质的，应当采取密闭或者其他防护措施。
条件义务
-/
def check_9105903affcf_17 : Clause := .duty "船舶载运的货物易散发有毒有害气体、有机物废气、粉尘物质的" "" "采取密闭或者其他防护措施"
theorem rule_9105903affcf_17 (f : Key → Fact) :
    evaluate check_9105903affcf_17 f = .opposed ↔ Opposed check_9105903affcf_17 f :=
  opposed_iff _ _
example : probes check_9105903affcf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第二十六条（节选）　生态环境主管部门应当及时组织对事发地及其周边水域、下游饮用水水源地开展监测，并将监测结果通报事发地船舶污染防治、水行政等部门。
并列义务
-/
def check_9105903affcf_26 : Clause := .both "生态环境主管部门" "及时组织对事发地及其周边水域、下游饮用水水源地开展监测" "将监测结果通报事发地船舶污染防治、水行政等部门"
theorem rule_9105903affcf_26 (f : Key → Fact) :
    evaluate check_9105903affcf_26 f = .opposed ↔ Opposed check_9105903affcf_26 f :=
  opposed_iff _ _
example : probes check_9105903affcf_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第二十七条（节选）　物资被征用或者征用后毁损、灭失的，应当依法给予公平、合理的补偿。
条件义务
-/
def check_9105903affcf_27 : Clause := .duty "物资被征用或者征用后毁损、灭失的" "" "依法给予公平、合理的补偿"
theorem rule_9105903affcf_27 (f : Key → Fact) :
    evaluate check_9105903affcf_27 f = .opposed ↔ Opposed check_9105903affcf_27 f :=
  opposed_iff _ _
example : probes check_9105903affcf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第七条（节选）　地方工会、产业工会及代表企业方面的组织应当指导、帮助、督促集体合同的签订和履行，并依法进行监督。
并列义务
-/
def check_a9f5c93d8fb4_7 : Clause := .both "地方工会、产业工会及代表企业方面的组织" "指导、帮助、督促集体合同的签订和履行" "依法进行监督"
theorem rule_a9f5c93d8fb4_7 (f : Key → Fact) :
    evaluate check_a9f5c93d8fb4_7 f = .opposed ↔ Opposed check_a9f5c93d8fb4_7 f :=
  opposed_iff _ _
example : probes check_a9f5c93d8fb4_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第二十六条（节选）　文化生态保护区内涉及历史文化名城、名镇、名村、街区保护的，应当执行国家有关法律、法规的规定。
条件义务
-/
def check_116bace29055_26 : Clause := .duty "文化生态保护区内涉及历史文化名城、名镇、名村、街区保护的" "" "执行国家有关法律、法规的规定"
theorem rule_116bace29055_26 (f : Key → Fact) :
    evaluate check_116bace29055_26 f = .opposed ↔ Opposed check_116bace29055_26 f :=
  opposed_iff _ _
example : probes check_116bace29055_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第十条（节选）　抽测不合格的，不得使用。
条件禁止
-/
def check_272ee52d9bcb_10 : Clause := .ban "抽测不合格的" "" "使用"
theorem rule_272ee52d9bcb_10 (f : Key → Fact) :
    evaluate check_272ee52d9bcb_10 f = .opposed ↔ Opposed check_272ee52d9bcb_10 f :=
  opposed_iff _ _
example : probes check_272ee52d9bcb_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第十四条（节选）　使用财政资金购置非道路移动机械的，应当优先选购新能源非道路移动机械。
条件义务
-/
def check_272ee52d9bcb_14 : Clause := .duty "使用财政资金购置非道路移动机械的" "" "优先选购新能源非道路移动机械"
theorem rule_272ee52d9bcb_14 (f : Key → Fact) :
    evaluate check_272ee52d9bcb_14 f = .opposed ↔ Opposed check_272ee52d9bcb_14 f :=
  opposed_iff _ _
example : probes check_272ee52d9bcb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第四十四条（节选）　发生食品安全事故的，各级人民政府及其有关部门应当按照法律、法规以及食品安全事故应急预案的规定及时调查、处置。
条件义务
-/
def check_b335a1bc4d0c_44 : Clause := .duty "发生食品安全事故的" "各级人民政府及其有关部门" "按照法律、法规以及食品安全事故应急预案的规定及时调查、处置"
theorem rule_b335a1bc4d0c_44 (f : Key → Fact) :
    evaluate check_b335a1bc4d0c_44 f = .opposed ↔ Opposed check_b335a1bc4d0c_44 f :=
  opposed_iff _ _
example : probes check_b335a1bc4d0c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十二条（节选）　确需修改的，应当依法报原审批机关批准或者备案。
条件义务
-/
def check_f49e4e0b1b01_12 : Clause := .duty "确需修改的" "" "依法报原审批机关批准或者备案"
theorem rule_f49e4e0b1b01_12 (f : Key → Fact) :
    evaluate check_f49e4e0b1b01_12 f = .opposed ↔ Opposed check_f49e4e0b1b01_12 f :=
  opposed_iff _ _
example : probes check_f49e4e0b1b01_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
