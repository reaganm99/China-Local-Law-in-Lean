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

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第十二条（节选）　确需修改的，应当按照原审批程序报批。
条件义务
-/
def check_ecad950d4b36_12 : Clause := .duty "确需修改的" "" "按照原审批程序报批"
theorem rule_ecad950d4b36_12 (f : Key → Fact) :
    evaluate check_ecad950d4b36_12 f = .opposed ↔ Opposed check_ecad950d4b36_12 f :=
  opposed_iff _ _
example : probes check_ecad950d4b36_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十三条（节选）　国有专利资产的占有单位涉及专利资产变动的，应当由依法设立的资产评估机构进行专利资产评估。
条件义务
-/
def check_a0df11f840b3_23 : Clause := .duty "国有专利资产的占有单位涉及专利资产变动的" "" "由依法设立的资产评估机构进行专利资产评估"
theorem rule_a0df11f840b3_23 (f : Key → Fact) :
    evaluate check_a0df11f840b3_23 f = .opposed ↔ Opposed check_a0df11f840b3_23 f :=
  opposed_iff _ _
example : probes check_a0df11f840b3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第三十七条（节选）　进行专利资产评估、办理专利权质押、请求海关保护专利产品进出口的，有关单位或者个人应当按照国家有关规定提供专利权有效证明。
条件义务
-/
def check_a0df11f840b3_37 : Clause := .duty "进行专利资产评估、办理专利权质押、请求海关保护专利产品进出口的" "有关单位或者个人" "按照国家有关规定提供专利权有效证明"
theorem rule_a0df11f840b3_37 (f : Key → Fact) :
    evaluate check_a0df11f840b3_37 f = .opposed ↔ Opposed check_a0df11f840b3_37 f :=
  opposed_iff _ _
example : probes check_a0df11f840b3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第五十二条（节选）　确需采取查封、扣押、冻结等强制措施的，不得超标的、超权限、超时限查封、扣押、冻结财产。
条件禁止
-/
def check_b953d58365b5_52 : Clause := .ban "确需采取查封、扣押、冻结等强制措施的" "" "超标的、超权限、超时限查封、扣押、冻结财产"
theorem rule_b953d58365b5_52 (f : Key → Fact) :
    evaluate check_b953d58365b5_52 f = .opposed ↔ Opposed check_b953d58365b5_52 f :=
  opposed_iff _ _
example : probes check_b953d58365b5_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第十七条（节选）　确需组织学生参加重大公益性活动的，学校应当报经县级以上人民政府教育主管部门批准。
条件义务
-/
def check_2df52d3c7884_17 : Clause := .duty "确需组织学生参加重大公益性活动的" "学校" "报经县级以上人民政府教育主管部门批准"
theorem rule_2df52d3c7884_17 (f : Key → Fact) :
    evaluate check_2df52d3c7884_17 f = .opposed ↔ Opposed check_2df52d3c7884_17 f :=
  opposed_iff _ _
example : probes check_2df52d3c7884_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第十八条（节选）　新建、改建、扩建居民区需要设置学校的，应当纳入教育设施布局专项规划。
条件义务
-/
def check_2df52d3c7884_18 : Clause := .duty "新建、改建、扩建居民区需要设置学校的" "" "纳入教育设施布局专项规划"
theorem rule_2df52d3c7884_18 (f : Key → Fact) :
    evaluate check_2df52d3c7884_18 f = .opposed ↔ Opposed check_2df52d3c7884_18 f :=
  opposed_iff _ _
example : probes check_2df52d3c7884_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第二十二条（节选）　服刑期满和解除强制性教育措施的适龄少年未完成义务教育的，应当继续完成义务教育。
条件义务
-/
def check_2df52d3c7884_22 : Clause := .duty "服刑期满和解除强制性教育措施的适龄少年未完成义务教育的" "" "继续完成义务教育"
theorem rule_2df52d3c7884_22 (f : Key → Fact) :
    evaluate check_2df52d3c7884_22 f = .opposed ↔ Opposed check_2df52d3c7884_22 f :=
  opposed_iff _ _
example : probes check_2df52d3c7884_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，并自交办之日起三个月内答复。
并列义务
-/
def check_7056a9596333_10 : Clause := .both "有关机关、组织" "认真研究办理代表建议、批评和意见" "自交办之日起三个月内答复"
theorem rule_7056a9596333_10 (f : Key → Fact) :
    evaluate check_7056a9596333_10 f = .opposed ↔ Opposed check_7056a9596333_10 f :=
  opposed_iff _ _
example : probes check_7056a9596333_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第六条（节选）　建设、勘察、设计、施工、监理、试验检测等单位应当实行工程质量与安全生产责任登记制度，并按照国家和省有关规定填报责任登记表。
并列义务
-/
def check_27bf1934bd0d_6 : Clause := .both "建设、勘察、设计、施工、监理、试验检测等单位" "实行工程质量与安全生产责任登记制度" "按照国家和省有关规定填报责任登记表"
theorem rule_27bf1934bd0d_6 (f : Key → Fact) :
    evaluate check_27bf1934bd0d_6 f = .opposed ↔ Opposed check_27bf1934bd0d_6 f :=
  opposed_iff _ _
example : probes check_27bf1934bd0d_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二十四条（节选）　施工单位应当对危险性较大的分部分项工程编制专项施工方案，并经合同约定的程序审核同意后组织实施。
并列义务
-/
def check_27bf1934bd0d_24 : Clause := .both "施工单位" "对危险性较大的分部分项工程编制专项施工方案" "经合同约定的程序审核同意后组织实施"
theorem rule_27bf1934bd0d_24 (f : Key → Fact) :
    evaluate check_27bf1934bd0d_24 f = .opposed ↔ Opposed check_27bf1934bd0d_24 f :=
  opposed_iff _ _
example : probes check_27bf1934bd0d_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第三十五条（节选）　人力资源服务机构通过互联网提供人力资源服务的，应当遵守国家有关网络安全、互联网信息服务管理的规定。
条件义务
-/
def check_c2c209d22cd7_35 : Clause := .duty "人力资源服务机构通过互联网提供人力资源服务的" "" "遵守国家有关网络安全、互联网信息服务管理的规定"
theorem rule_c2c209d22cd7_35 (f : Key → Fact) :
    evaluate check_c2c209d22cd7_35 f = .opposed ↔ Opposed check_c2c209d22cd7_35 f :=
  opposed_iff _ _
example : probes check_c2c209d22cd7_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十六条（节选）　如果确需调任新职的，必须及时办理免职手续。
条件义务
-/
def check_ee171fc82013_26 : Clause := .duty "如果确需调任新职的" "" "及时办理免职手续"
theorem rule_ee171fc82013_26 (f : Key → Fact) :
    evaluate check_ee171fc82013_26 f = .opposed ↔ Opposed check_ee171fc82013_26 f :=
  opposed_iff _ _
example : probes check_ee171fc82013_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十八条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复。
条件义务
-/
def check_5b9d75f7c1e4_28 : Clause := .duty "质询案以口头答复的" "" "由受质询机关的负责人到会答复"
theorem rule_5b9d75f7c1e4_28 (f : Key → Fact) :
    evaluate check_5b9d75f7c1e4_28 f = .opposed ↔ Opposed check_5b9d75f7c1e4_28 f :=
  opposed_iff _ _
example : probes check_5b9d75f7c1e4_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十条（节选）　需要向会议和代表发送材料的，必须由大会秘书处统一办理。
条件义务
-/
def check_c00bf9c04d49_20 : Clause := .duty "需要向会议和代表发送材料的" "" "由大会秘书处统一办理"
theorem rule_c00bf9c04d49_20 (f : Key → Fact) :
    evaluate check_c00bf9c04d49_20 f = .opposed ↔ Opposed check_c00bf9c04d49_20 f :=
  opposed_iff _ _
example : probes check_c00bf9c04d49_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十五条（节选）　省人民政府发展改革、财政主管部门应当就省人民代表大会财政经济委员会所提出的意见进行研究，并就采纳情况作出说明。
并列义务
-/
def check_c00bf9c04d49_35 : Clause := .both "省人民政府发展改革、财政主管部门" "就省人民代表大会财政经济委员会所提出的意见进行研究" "就采纳情况作出说明"
theorem rule_c00bf9c04d49_35 (f : Key → Fact) :
    evaluate check_c00bf9c04d49_35 f = .opposed ↔ Opposed check_c00bf9c04d49_35 f :=
  opposed_iff _ _
example : probes check_c00bf9c04d49_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十九条（节选）　要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_c00bf9c04d49_59 : Clause := .duty "要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_c00bf9c04d49_59 (f : Key → Fact) :
    evaluate check_c00bf9c04d49_59 f = .opposed ↔ Opposed check_c00bf9c04d49_59 f :=
  opposed_iff _ _
example : probes check_c00bf9c04d49_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第四条（节选）　企业应当支持企业工会履行职责，并为其开展工作提供设施、活动场所等必要条件和相应保障。
并列义务
-/
def check_12f2dd1ceadb_4 : Clause := .both "企业" "支持企业工会履行职责" "为其开展工作提供设施、活动场所等必要条件和相应保障"
theorem rule_12f2dd1ceadb_4 (f : Key → Fact) :
    evaluate check_12f2dd1ceadb_4 f = .opposed ↔ Opposed check_12f2dd1ceadb_4 f :=
  opposed_iff _ _
example : probes check_12f2dd1ceadb_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十七条（节选）　由同级党组织负责人担任工会主席的，应当配备专职工会副主席。
条件义务
-/
def check_12f2dd1ceadb_17 : Clause := .duty "由同级党组织负责人担任工会主席的" "" "配备专职工会副主席"
theorem rule_12f2dd1ceadb_17 (f : Key → Fact) :
    evaluate check_12f2dd1ceadb_17 f = .opposed ↔ Opposed check_12f2dd1ceadb_17 f :=
  opposed_iff _ _
example : probes check_12f2dd1ceadb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第二十八条（节选）　企业单方解除职工劳动合同的，应当于七日前将理由书面通知企业工会。
条件义务
-/
def check_12f2dd1ceadb_28 : Clause := .duty "企业单方解除职工劳动合同的" "" "于七日前将理由书面通知企业工会"
theorem rule_12f2dd1ceadb_28 (f : Key → Fact) :
    evaluate check_12f2dd1ceadb_28 f = .opposed ↔ Opposed check_12f2dd1ceadb_28 f :=
  opposed_iff _ _
example : probes check_12f2dd1ceadb_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第八条（节选）　女职工人数达到企业总人数十分之一以上的，应当至少有一名女职工代表。
条件义务
-/
def check_835ef11d152a_8 : Clause := .duty "女职工人数达到企业总人数十分之一以上的" "" "至少有一名女职工代表"
theorem rule_835ef11d152a_8 (f : Key → Fact) :
    evaluate check_835ef11d152a_8 f = .opposed ↔ Opposed check_835ef11d152a_8 f :=
  opposed_iff _ _
example : probes check_835ef11d152a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第十九条（节选）　行政机关依法对企业生产经营的产品和提供的服务进行检验、检测的，应当依照法律、法规、规章的规定进行。
条件义务
-/
def check_0b1dfaaef8bd_19 : Clause := .duty "行政机关依法对企业生产经营的产品和提供的服务进行检验、检测的" "" "依照法律、法规、规章的规定进行"
theorem rule_0b1dfaaef8bd_19 (f : Key → Fact) :
    evaluate check_0b1dfaaef8bd_19 f = .opposed ↔ Opposed check_0b1dfaaef8bd_19 f :=
  opposed_iff _ _
example : probes check_0b1dfaaef8bd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十一条（节选）　企业财产已被其他国家机关依法查封、冻结的，不得重复查封、冻结。
条件禁止
-/
def check_0b1dfaaef8bd_21 : Clause := .ban "企业财产已被其他国家机关依法查封、冻结的" "" "重复查封、冻结"
theorem rule_0b1dfaaef8bd_21 (f : Key → Fact) :
    evaluate check_0b1dfaaef8bd_21 f = .opposed ↔ Opposed check_0b1dfaaef8bd_21 f :=
  opposed_iff _ _
example : probes check_0b1dfaaef8bd_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第二十一条（节选）　占用耕地建砖瓦窑生产粘土砖或者新建、扩建粘土砖生产企业的，自然资源主管部门不得为其办理土地使用证、采矿许可证和临时用地许可证。
条件禁止
-/
def check_5d2f0703a737_21 : Clause := .ban "占用耕地建砖瓦窑生产粘土砖或者新建、扩建粘土砖生产企业的" "自然资源主管部门" "为其办理土地使用证、采矿许可证和临时用地许可证"
theorem rule_5d2f0703a737_21 (f : Key → Fact) :
    evaluate check_5d2f0703a737_21 f = .opposed ↔ Opposed check_5d2f0703a737_21 f :=
  opposed_iff _ _
example : probes check_5d2f0703a737_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十一条（节选）　情况属实的，有关人员必须回避。
条件义务
-/
def check_a748fcf009d4_11 : Clause := .duty "情况属实的" "有关人员" "回避"
theorem rule_a748fcf009d4_11 (f : Key → Fact) :
    evaluate check_a748fcf009d4_11 f = .opposed ↔ Opposed check_a748fcf009d4_11 f :=
  opposed_iff _ _
example : probes check_a748fcf009d4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第三十一条（节选）　采取环志标记、卫星跟踪等方式跟踪监测白鹤迁飞的，应当依法办理有关手续并遵守有关技术规范。
条件义务
-/
def check_8654a3aeaf9c_31 : Clause := .duty "采取环志标记、卫星跟踪等方式跟踪监测白鹤迁飞的" "" "依法办理有关手续并遵守有关技术规范"
theorem rule_8654a3aeaf9c_31 (f : Key → Fact) :
    evaluate check_8654a3aeaf9c_31 f = .opposed ↔ Opposed check_8654a3aeaf9c_31 f :=
  opposed_iff _ _
example : probes check_8654a3aeaf9c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第二十九条（节选）　延时开放的，应当依照《中华人民共和国劳动法》等有关法律的规定对有关工作人员支付工资报酬或者给予补休。
条件义务
-/
def check_4043d8a9983f_29 : Clause := .duty "延时开放的" "" "依照《中华人民共和国劳动法》等有关法律的规定对有关工作人员支付工资报酬或者给予补休"
theorem rule_4043d8a9983f_29 (f : Key → Fact) :
    evaluate check_4043d8a9983f_29 f = .opposed ↔ Opposed check_4043d8a9983f_29 f :=
  opposed_iff _ _
example : probes check_4043d8a9983f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第九条（节选）　本系统、本行业有植树造林生产任务的，不得免除绿化委员会下达的义务植树任务。
条件禁止
-/
def check_2928b3afe208_9 : Clause := .ban "本系统、本行业有植树造林生产任务的" "" "免除绿化委员会下达的义务植树任务"
theorem rule_2928b3afe208_9 (f : Key → Fact) :
    evaluate check_2928b3afe208_9 f = .opposed ↔ Opposed check_2928b3afe208_9 f :=
  opposed_iff _ _
example : probes check_2928b3afe208_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十一条（节选）　绿化委员会应当对本年度义务植树任务的执行情况进行检查验收，并建立义务植树登记卡。
并列义务
-/
def check_2928b3afe208_11 : Clause := .both "绿化委员会" "对本年度义务植树任务的执行情况进行检查验收" "建立义务植树登记卡"
theorem rule_2928b3afe208_11 (f : Key → Fact) :
    evaluate check_2928b3afe208_11 f = .opposed ↔ Opposed check_2928b3afe208_11 f :=
  opposed_iff _ _
example : probes check_2928b3afe208_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十四条（节选）　采伐和更新义务栽植的林木的，应当按照《中华人民共和国森林法》和国家《城市绿化条例》的有关规定执行。
条件义务
-/
def check_2928b3afe208_14 : Clause := .duty "采伐和更新义务栽植的林木的" "" "按照《中华人民共和国森林法》和国家《城市绿化条例》的有关规定执行"
theorem rule_2928b3afe208_14 (f : Key → Fact) :
    evaluate check_2928b3afe208_14 f = .opposed ↔ Opposed check_2928b3afe208_14 f :=
  opposed_iff _ _
example : probes check_2928b3afe208_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第十四条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_831da815302e_14 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_831da815302e_14 (f : Key → Fact) :
    evaluate check_831da815302e_14 f = .opposed ↔ Opposed check_831da815302e_14 f :=
  opposed_iff _ _
example : probes check_831da815302e_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十五条（节选）　确需从事上述活动的，应当按照管理权限报经有关军事机关批准。
条件义务
-/
def check_1e6ac418b375_15 : Clause := .duty "确需从事上述活动的" "" "按照管理权限报经有关军事机关批准"
theorem rule_1e6ac418b375_15 (f : Key → Fact) :
    evaluate check_1e6ac418b375_15 f = .opposed ↔ Opposed check_1e6ac418b375_15 f :=
  opposed_iff _ _
example : probes check_1e6ac418b375_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第二十九条（节选）　军事禁区、军事管理区范围的划定或者调整需要征收、征用土地、房屋等不动产的，县级以上人民政府及其相关部门应当依法办理土地征收、征用手续。
条件义务
-/
def check_1e6ac418b375_29 : Clause := .duty "军事禁区、军事管理区范围的划定或者调整需要征收、征用土地、房屋等不动产的" "县级以上人民政府及其相关部门" "依法办理土地征收、征用手续"
theorem rule_1e6ac418b375_29 (f : Key → Fact) :
    evaluate check_1e6ac418b375_29 f = .opposed ↔ Opposed check_1e6ac418b375_29 f :=
  opposed_iff _ _
example : probes check_1e6ac418b375_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第十三条（节选）　承包的农村土地被征收、征用或者占用的，应当依法给予补偿。
条件义务
-/
def check_e2edd1c806f3_13 : Clause := .duty "承包的农村土地被征收、征用或者占用的" "" "依法给予补偿"
theorem rule_e2edd1c806f3_13 (f : Key → Fact) :
    evaluate check_e2edd1c806f3_13 f = .opposed ↔ Opposed check_e2edd1c806f3_13 f :=
  opposed_iff _ _
example : probes check_e2edd1c806f3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第十七条（节选）　无条件设置的，应当设置军人优先标志牌。
条件义务
-/
def check_e2edd1c806f3_17 : Clause := .duty "无条件设置的" "" "设置军人优先标志牌"
theorem rule_e2edd1c806f3_17 (f : Key → Fact) :
    evaluate check_e2edd1c806f3_17 f = .opposed ↔ Opposed check_e2edd1c806f3_17 f :=
  opposed_iff _ _
example : probes check_e2edd1c806f3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十一条（节选）　安置到乡镇人民政府、街道办事处工作的，应当按照安置计划安排相应的公务员职位。
条件义务
-/
def check_e2edd1c806f3_21 : Clause := .duty "安置到乡镇人民政府、街道办事处工作的" "" "按照安置计划安排相应的公务员职位"
theorem rule_e2edd1c806f3_21 (f : Key → Fact) :
    evaluate check_e2edd1c806f3_21 f = .opposed ↔ Opposed check_e2edd1c806f3_21 f :=
  opposed_iff _ _
example : probes check_e2edd1c806f3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十四条（节选）　驻军所在地的公共就业服务机构应当为随军家属提供职业介绍、职业指导和职业培训等就业服务，并根据用工单位的需求在同等条件下优先推荐随军家属就业。
并列义务
-/
def check_4fc0fa2ae057_34 : Clause := .both "驻军所在地的公共就业服务机构" "为随军家属提供职业介绍、职业指导和职业培训等就业服务" "根据用工单位的需求在同等条件下优先推荐随军家属就业"
theorem rule_4fc0fa2ae057_34 (f : Key → Fact) :
    evaluate check_4fc0fa2ae057_34 f = .opposed ↔ Opposed check_4fc0fa2ae057_34 f :=
  opposed_iff _ _
example : probes check_4fc0fa2ae057_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十八条（节选）　对申请材料不全或者其他不符合登记条件的，应当一次性告知申请人需要补正的内容。
条件义务
-/
def check_da1a1e9ed21e_38 : Clause := .duty "对申请材料不全或者其他不符合登记条件的" "" "一次性告知申请人需要补正的内容"
theorem rule_da1a1e9ed21e_38 (f : Key → Fact) :
    evaluate check_da1a1e9ed21e_38 f = .opposed ↔ Opposed check_da1a1e9ed21e_38 f :=
  opposed_iff _ _
example : probes check_da1a1e9ed21e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四十二条（节选）　案件处理完毕或者农业机械事故肇事方提供担保的，应当及时退还被扣押的农业机械及证书、牌照、操作证件。
条件义务
-/
def check_da1a1e9ed21e_42 : Clause := .duty "案件处理完毕或者农业机械事故肇事方提供担保的" "" "及时退还被扣押的农业机械及证书、牌照、操作证件"
theorem rule_da1a1e9ed21e_42 (f : Key → Fact) :
    evaluate check_da1a1e9ed21e_42 f = .opposed ↔ Opposed check_da1a1e9ed21e_42 f :=
  opposed_iff _ _
example : probes check_da1a1e9ed21e_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第二十三条（节选）　县级以上人民政府农业主管部门应当加强对农业外来入侵生物的监控，并对农业外来入侵有害生物组织灭杀。
并列义务
-/
def check_9daca2d18a89_23 : Clause := .both "县级以上人民政府农业主管部门" "加强对农业外来入侵生物的监控" "对农业外来入侵有害生物组织灭杀"
theorem rule_9daca2d18a89_23 (f : Key → Fact) :
    evaluate check_9daca2d18a89_23 f = .opposed ↔ Opposed check_9daca2d18a89_23 f :=
  opposed_iff _ _
example : probes check_9daca2d18a89_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第二十五条（节选）　畜禽养殖场（小区）未自行建设废弃物综合利用和无害化处理设施的，应当委托有能力的单位代为处理。
条件义务
-/
def check_9daca2d18a89_25 : Clause := .duty "畜禽养殖场（小区）未自行建设废弃物综合利用和无害化处理设施的" "" "委托有能力的单位代为处理"
theorem rule_9daca2d18a89_25 (f : Key → Fact) :
    evaluate check_9daca2d18a89_25 f = .opposed ↔ Opposed check_9daca2d18a89_25 f :=
  opposed_iff _ _
example : probes check_9daca2d18a89_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第三十条（节选）　向农业生产者提供城镇垃圾、粉煤灰和污泥作为肥料的，应当符合国家和省有关标准。
条件义务
-/
def check_9daca2d18a89_30 : Clause := .duty "向农业生产者提供城镇垃圾、粉煤灰和污泥作为肥料的" "" "符合国家和省有关标准"
theorem rule_9daca2d18a89_30 (f : Key → Fact) :
    evaluate check_9daca2d18a89_30 f = .opposed ↔ Opposed check_9daca2d18a89_30 f :=
  opposed_iff _ _
example : probes check_9daca2d18a89_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第八条（节选）　因科研等特殊情况需要采集或者采伐的，应当依法办理审批手续。
条件义务
-/
def check_71ae564d8fc3_8 : Clause := .duty "因科研等特殊情况需要采集或者采伐的" "" "依法办理审批手续"
theorem rule_71ae564d8fc3_8 (f : Key → Fact) :
    evaluate check_71ae564d8fc3_8 f = .opposed ↔ Opposed check_71ae564d8fc3_8 f :=
  opposed_iff _ _
example : probes check_71ae564d8fc3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第三十条（节选）　利用互联网等信息网络经营农作物种子的，应当在其首页显著位置持续公示农作物种子生产经营许可证或者备案信息。
条件义务
-/
def check_71ae564d8fc3_30 : Clause := .duty "利用互联网等信息网络经营农作物种子的" "" "在其首页显著位置持续公示农作物种子生产经营许可证或者备案信息"
theorem rule_71ae564d8fc3_30 (f : Key → Fact) :
    evaluate check_71ae564d8fc3_30 f = .opposed ↔ Opposed check_71ae564d8fc3_30 f :=
  opposed_iff _ _
example : probes check_71ae564d8fc3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十七条（节选）　农民专业合作社的名称、住所、成员出资总额、业务范围、法定代表人姓名发生变更的，应当依法办理变更登记手续。
条件义务
-/
def check_b3e0c991adfe_17 : Clause := .duty "农民专业合作社的名称、住所、成员出资总额、业务范围、法定代表人姓名发生变更的" "" "依法办理变更登记手续"
theorem rule_b3e0c991adfe_17 (f : Key → Fact) :
    evaluate check_b3e0c991adfe_17 f = .opposed ↔ Opposed check_b3e0c991adfe_17 f :=
  opposed_iff _ _
example : probes check_b3e0c991adfe_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第九条（节选）　村民委员会应当将农民负担监督卡分发到农户，并张榜公布筹资筹劳的事项、标准和数额。
并列义务
-/
def check_56059db365a8_9 : Clause := .both "村民委员会" "将农民负担监督卡分发到农户" "张榜公布筹资筹劳的事项、标准和数额"
theorem rule_56059db365a8_9 (f : Key → Fact) :
    evaluate check_56059db365a8_9 f = .opposed ↔ Opposed check_56059db365a8_9 f :=
  opposed_iff _ _
example : probes check_56059db365a8_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十六条（节选）　涉农收费单位应当事先将各项涉农行政事业性收费、实行政府定价和政府指导价的经营服务性收费项目、依据、标准等进行公示，并接受群众监督。
并列义务
-/
def check_56059db365a8_16 : Clause := .both "涉农收费单位" "事先将各项涉农行政事业性收费、实行政府定价和政府指导价的经营服务性收费项目、依据、标准等进行公示" "接受群众监督"
theorem rule_56059db365a8_16 (f : Key → Fact) :
    evaluate check_56059db365a8_16 f = .opposed ↔ Opposed check_56059db365a8_16 f :=
  opposed_iff _ _
example : probes check_56059db365a8_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十六条（节选）　收到举报、投诉的部门应当依法及时处理，并将处理情况告知本级农业农村主管部门。
并列义务
-/
def check_56059db365a8_26 : Clause := .both "收到举报、投诉的部门" "依法及时处理" "将处理情况告知本级农业农村主管部门"
theorem rule_56059db365a8_26 (f : Key → Fact) :
    evaluate check_56059db365a8_26 f = .opposed ↔ Opposed check_56059db365a8_26 f :=
  opposed_iff _ _
example : probes check_56059db365a8_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十一条（节选）　农田水利规划需要修改的，应当按照规划编制程序报批或者审定。
条件义务
-/
def check_be3134af0827_11 : Clause := .duty "农田水利规划需要修改的" "" "按照规划编制程序报批或者审定"
theorem rule_be3134af0827_11 (f : Key → Fact) :
    evaluate check_be3134af0827_11 f = .opposed ↔ Opposed check_be3134af0827_11 f :=
  opposed_iff _ _
example : probes check_be3134af0827_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十九条（节选）　农村土地承包经营权依法流转的，应当同时明确该土地上农田水利工程的管护责任。
条件义务
-/
def check_be3134af0827_19 : Clause := .duty "农村土地承包经营权依法流转的" "" "同时明确该土地上农田水利工程的管护责任"
theorem rule_be3134af0827_19 (f : Key → Fact) :
    evaluate check_be3134af0827_19 f = .opposed ↔ Opposed check_be3134af0827_19 f :=
  opposed_iff _ _
example : probes check_be3134af0827_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十八条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_e318118f0e45_18 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_e318118f0e45_18 (f : Key → Fact) :
    evaluate check_e318118f0e45_18 f = .opposed ↔ Opposed check_e318118f0e45_18 f :=
  opposed_iff _ _
example : probes check_e318118f0e45_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第四十条（节选）　跨省通过道路运输动物的，应当经指定通道入省境或者过省境。
条件义务
-/
def check_e318118f0e45_40 : Clause := .duty "跨省通过道路运输动物的" "" "经指定通道入省境或者过省境"
theorem rule_e318118f0e45_40 (f : Key → Fact) :
    evaluate check_e318118f0e45_40 f = .opposed ↔ Opposed check_e318118f0e45_40 f :=
  opposed_iff _ _
example : probes check_e318118f0e45_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二十五条（节选）　当事人拒绝签收的，应当在行政处罚决定书上注明。
条件义务
-/
def check_03cd4416a7de_25 : Clause := .duty "当事人拒绝签收的" "" "在行政处罚决定书上注明"
theorem rule_03cd4416a7de_25 (f : Key → Fact) :
    evaluate check_03cd4416a7de_25 f = .opposed ↔ Opposed check_03cd4416a7de_25 f :=
  opposed_iff _ _
example : probes check_03cd4416a7de_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三十六条（节选）　医患双方当事人有正当理由要求医疗纠纷人民调解员回避的，医疗纠纷人民调解委员会应当予以调换。
条件义务
-/
def check_6bc161365c4e_36 : Clause := .duty "医患双方当事人有正当理由要求医疗纠纷人民调解员回避的" "医疗纠纷人民调解委员会" "予以调换"
theorem rule_6bc161365c4e_36 (f : Key → Fact) :
    evaluate check_6bc161365c4e_36 f = .opposed ↔ Opposed check_6bc161365c4e_36 f :=
  opposed_iff _ _
example : probes check_6bc161365c4e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第五十四条（节选）　需要保险理赔的，医疗机构、医疗纠纷人民调解委员会应当向医疗责任保险的承保机构提供医疗纠纷有关证据材料。
条件义务
-/
def check_6bc161365c4e_54 : Clause := .duty "需要保险理赔的" "医疗机构、医疗纠纷人民调解委员会" "向医疗责任保险的承保机构提供医疗纠纷有关证据材料"
theorem rule_6bc161365c4e_54 (f : Key → Fact) :
    evaluate check_6bc161365c4e_54 f = .opposed ↔ Opposed check_6bc161365c4e_54 f :=
  opposed_iff _ _
example : probes check_6bc161365c4e_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第四十条（节选）　县级以上地方各级人民代表大会常务委员会代表工作机构和人民政府应当将当年代表建议、批评和意见办理工作的情况向本级人民代表大会常务委员会报告，并将办理工作情况报告印发本级人民代表大会会议。
并列义务
-/
def check_69e05ddb7c53_40 : Clause := .both "县级以上地方各级人民代表大会常务委员会代表工作机构和人民政府" "将当年代表建议、批评和意见办理工作的情况向本级人民代表大会常务委员会报告" "将办理工作情况报告印发本级人民代表大会会议"
theorem rule_69e05ddb7c53_40 (f : Key → Fact) :
    evaluate check_69e05ddb7c53_40 f = .opposed ↔ Opposed check_69e05ddb7c53_40 f :=
  opposed_iff _ _
example : probes check_69e05ddb7c53_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第二十一条（节选）　对实名举报并提供相关事实和证据的，监督检查部门应当将处理结果及时告知举报人。
条件义务
-/
def check_d7b7cc1a341d_21 : Clause := .duty "对实名举报并提供相关事实和证据的" "监督检查部门" "将处理结果及时告知举报人"
theorem rule_d7b7cc1a341d_21 (f : Key → Fact) :
    evaluate check_d7b7cc1a341d_21 f = .opposed ↔ Opposed check_d7b7cc1a341d_21 f :=
  opposed_iff _ _
example : probes check_d7b7cc1a341d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十一条（节选）　国家安全机关对涉及国家安全事项的建设项目提出采取国家安全防范措施的，建设单位应当将国家安全防范设施与建设项目统一设计、施工。
条件义务
-/
def check_a2d805f53855_31 : Clause := .duty "国家安全机关对涉及国家安全事项的建设项目提出采取国家安全防范措施的" "建设单位" "将国家安全防范设施与建设项目统一设计、施工"
theorem rule_a2d805f53855_31 (f : Key → Fact) :
    evaluate check_a2d805f53855_31 f = .opposed ↔ Opposed check_a2d805f53855_31 f :=
  opposed_iff _ _
example : probes check_a2d805f53855_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十六条（节选）　查验中发现存在危害国家安全情形的，国家安全机关应当责令其采取措施立即整改。
条件义务
-/
def check_a2d805f53855_36 : Clause := .duty "查验中发现存在危害国家安全情形的" "国家安全机关" "责令其采取措施立即整改"
theorem rule_a2d805f53855_36 (f : Key → Fact) :
    evaluate check_a2d805f53855_36 f = .opposed ↔ Opposed check_a2d805f53855_36 f :=
  opposed_iff _ _
example : probes check_a2d805f53855_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第九条（节选）　个体工商户、私营企业从业人员因商务、学习考察、短期培训、技术交流等需要出国（境）的，公安、外事等部门应当依法及时为其办理相关手续。
条件义务
-/
def check_68b5880eb965_9 : Clause := .duty "个体工商户、私营企业从业人员因商务、学习考察、短期培训、技术交流等需要出国（境）的" "公安、外事等部门" "依法及时为其办理相关手续"
theorem rule_68b5880eb965_9 (f : Key → Fact) :
    evaluate check_68b5880eb965_9 f = .opposed ↔ Opposed check_68b5880eb965_9 f :=
  opposed_iff _ _
example : probes check_68b5880eb965_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十三条（节选）　从事生产经营活动的非本地户籍个体工商户、私营企业从业人员要求在本地落户并符合条件的，所在地公安机关应当及时办理落户手续。
条件义务
-/
def check_68b5880eb965_23 : Clause := .duty "从事生产经营活动的非本地户籍个体工商户、私营企业从业人员要求在本地落户并符合条件的" "所在地公安机关" "及时办理落户手续"
theorem rule_68b5880eb965_23 (f : Key → Fact) :
    evaluate check_68b5880eb965_23 f = .opposed ↔ Opposed check_68b5880eb965_23 f :=
  opposed_iff _ _
example : probes check_68b5880eb965_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第十七条（节选）　建设项目影响古树名木正常生长的，应当采取避让和保护措施。
条件义务
-/
def check_eebe8a9883e1_17 : Clause := .duty "建设项目影响古树名木正常生长的" "" "采取避让和保护措施"
theorem rule_eebe8a9883e1_17 (f : Key → Fact) :
    evaluate check_eebe8a9883e1_17 f = .opposed ↔ Opposed check_eebe8a9883e1_17 f :=
  opposed_iff _ _
example : probes check_eebe8a9883e1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第九条（节选）　鉴定机构和鉴定人未经省司法行政部门审核登记或者备案登记并列入名册的，不得从事第四条规定的司法鉴定业务。
条件禁止
-/
def check_f31bf9506cb9_9 : Clause := .ban "鉴定机构和鉴定人未经省司法行政部门审核登记或者备案登记并列入名册的" "" "从事第四条规定的司法鉴定业务"
theorem rule_f31bf9506cb9_9 (f : Key → Fact) :
    evaluate check_f31bf9506cb9_9 f = .opposed ↔ Opposed check_f31bf9506cb9_9 f :=
  opposed_iff _ _
example : probes check_f31bf9506cb9_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第十四条（节选）　行使侦查权的机关设立的鉴定机构及其鉴定人的备案登记事项发生变化的，设立机关应当及时将变更事项书面报送省司法行政部门。
条件义务
-/
def check_f31bf9506cb9_14 : Clause := .duty "行使侦查权的机关设立的鉴定机构及其鉴定人的备案登记事项发生变化的" "设立机关" "及时将变更事项书面报送省司法行政部门"
theorem rule_f31bf9506cb9_14 (f : Key → Fact) :
    evaluate check_f31bf9506cb9_14 f = .opposed ↔ Opposed check_f31bf9506cb9_14 f :=
  opposed_iff _ _
example : probes check_f31bf9506cb9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第四十条（节选）　鉴定机构和鉴定人有新增、变更、撤销、注销、停业整改等情形的，省司法行政部门应当及时更新电子版名册并向社会公告。
条件义务
-/
def check_f31bf9506cb9_40 : Clause := .duty "鉴定机构和鉴定人有新增、变更、撤销、注销、停业整改等情形的" "省司法行政部门" "及时更新电子版名册并向社会公告"
theorem rule_f31bf9506cb9_40 (f : Key → Fact) :
    evaluate check_f31bf9506cb9_40 f = .opposed ↔ Opposed check_f31bf9506cb9_40 f :=
  opposed_iff _ _
example : probes check_f31bf9506cb9_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十七条（节选）　备案审查工作机构应当在每年第一季度向本级人民代表大会常务委员会报告上一年度规范性文件备案审查工作情况，并向社会公布。
并列义务
-/
def check_19dd859fe38f_17 : Clause := .both "备案审查工作机构" "在每年第一季度向本级人民代表大会常务委员会报告上一年度规范性文件备案审查工作情况" "向社会公布"
theorem rule_19dd859fe38f_17 (f : Key → Fact) :
    evaluate check_19dd859fe38f_17 f = .opposed ↔ Opposed check_19dd859fe38f_17 f :=
  opposed_iff _ _
example : probes check_19dd859fe38f_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二十二条（节选）　市场开办者因违法行为造成入场经营者经济损失的，应当承担赔偿责任。
条件义务
-/
def check_7380a93e5b7d_22 : Clause := .duty "市场开办者因违法行为造成入场经营者经济损失的" "" "承担赔偿责任"
theorem rule_7380a93e5b7d_22 (f : Key → Fact) :
    evaluate check_7380a93e5b7d_22 f = .opposed ↔ Opposed check_7380a93e5b7d_22 f :=
  opposed_iff _ _
example : probes check_7380a93e5b7d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十二条（节选）　财产被征用或者征用后毁损、灭失的，应当按照国家有关规定给予补偿。
条件义务
-/
def check_7ae6630cecfb_32 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "按照国家有关规定给予补偿"
theorem rule_7ae6630cecfb_32 (f : Key → Fact) :
    evaluate check_7ae6630cecfb_32 f = .opposed ↔ Opposed check_7ae6630cecfb_32 f :=
  opposed_iff _ _
example : probes check_7ae6630cecfb_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十六条（节选）　造成他人损失的，责任单位应当依法赔偿。
条件义务
-/
def check_7ae6630cecfb_36 : Clause := .duty "造成他人损失的" "责任单位" "依法赔偿"
theorem rule_7ae6630cecfb_36 (f : Key → Fact) :
    evaluate check_7ae6630cecfb_36 f = .opposed ↔ Opposed check_7ae6630cecfb_36 f :=
  opposed_iff _ _
example : probes check_7ae6630cecfb_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六条（节选）　城市、县人民政府城乡规划主管部门在乡、镇设立派出机构的，乡、镇人民政府应当会同其做好城乡规划的管理工作。
条件义务
-/
def check_e1b3cf9d3cad_6 : Clause := .duty "城市、县人民政府城乡规划主管部门在乡、镇设立派出机构的" "乡、镇人民政府" "会同其做好城乡规划的管理工作"
theorem rule_e1b3cf9d3cad_6 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_6 f = .opposed ↔ Opposed check_e1b3cf9d3cad_6 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第二十九条（节选）　对不符合城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划的，近期建设规划制定机关应当按照审查意见进行修改。
条件义务
-/
def check_e1b3cf9d3cad_29 : Clause := .duty "对不符合城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划的" "近期建设规划制定机关" "按照审查意见进行修改"
theorem rule_e1b3cf9d3cad_29 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_29 f = .opposed ↔ Opposed check_e1b3cf9d3cad_29 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十七条（节选）　给当事人造成损失的，应当依法给予赔偿。
条件义务
-/
def check_e1b3cf9d3cad_37 : Clause := .duty "给当事人造成损失的" "" "依法给予赔偿"
theorem rule_e1b3cf9d3cad_37 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_37 f = .opposed ↔ Opposed check_e1b3cf9d3cad_37 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十八条（节选）　需要建设单位编制修建性详细规划的，应当在规划条件中予以明确。
条件义务
-/
def check_e1b3cf9d3cad_38 : Clause := .duty "需要建设单位编制修建性详细规划的" "" "在规划条件中予以明确"
theorem rule_e1b3cf9d3cad_38 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_38 f = .opposed ↔ Opposed check_e1b3cf9d3cad_38 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第四十一条（节选）　国有土地使用权依法转让的，不得改变规划条件。
条件禁止
-/
def check_e1b3cf9d3cad_41 : Clause := .ban "国有土地使用权依法转让的" "" "改变规划条件"
theorem rule_e1b3cf9d3cad_41 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_41 f = .opposed ↔ Opposed check_e1b3cf9d3cad_41 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六十三条（节选）　确需变更的，应当依法办理批准手续。
条件义务
-/
def check_e1b3cf9d3cad_63 : Clause := .duty "确需变更的" "" "依法办理批准手续"
theorem rule_e1b3cf9d3cad_63 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_63 f = .opposed ↔ Opposed check_e1b3cf9d3cad_63 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第十五条（节选）　公众对规划草案提出重大异议的，城乡规划行政主管部门和镇人民政府应当通过论证会、听证会等方式进行论证。
条件义务
-/
def check_466bca7dd46a_15 : Clause := .duty "公众对规划草案提出重大异议的" "城乡规划行政主管部门和镇人民政府" "通过论证会、听证会等方式进行论证"
theorem rule_466bca7dd46a_15 (f : Key → Fact) :
    evaluate check_466bca7dd46a_15 f = .opposed ↔ Opposed check_466bca7dd46a_15 f :=
  opposed_iff _ _
example : probes check_466bca7dd46a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第十六条（节选）　城市、县人民政府城乡规划行政主管部门和镇人民政府应当将规划草案、专家论证意见及审查意见提交城市规划委员会审议，并附公众意见及采纳情况和理由。
并列义务
-/
def check_466bca7dd46a_16 : Clause := .both "城市、县人民政府城乡规划行政主管部门和镇人民政府" "将规划草案、专家论证意见及审查意见提交城市规划委员会审议" "附公众意见及采纳情况和理由"
theorem rule_466bca7dd46a_16 (f : Key → Fact) :
    evaluate check_466bca7dd46a_16 f = .opposed ↔ Opposed check_466bca7dd46a_16 f :=
  opposed_iff _ _
example : probes check_466bca7dd46a_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第二十九条（节选）　因撤销行政许可对当事人合法权益造成损失的，应当依法予以赔偿。
条件义务
-/
def check_466bca7dd46a_29 : Clause := .duty "因撤销行政许可对当事人合法权益造成损失的" "" "依法予以赔偿"
theorem rule_466bca7dd46a_29 (f : Key → Fact) :
    evaluate check_466bca7dd46a_29 f = .opposed ↔ Opposed check_466bca7dd46a_29 f :=
  opposed_iff _ _
example : probes check_466bca7dd46a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第七条（节选）　建设过程中确需调整规划控制指标和设计条件的，必须报原批准单位审批。
条件义务
-/
def check_8f8537c30b88_7 : Clause := .duty "建设过程中确需调整规划控制指标和设计条件的" "" "报原批准单位审批"
theorem rule_8f8537c30b88_7 (f : Key → Fact) :
    evaluate check_8f8537c30b88_7 f = .opposed ↔ Opposed check_8f8537c30b88_7 f :=
  opposed_iff _ _
example : probes check_8f8537c30b88_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第七条（节选）　各级人民政府应当畅通各类主体参与城市更新活动的渠道，并依法保障其合法权益。
并列义务
-/
def check_17ff11528cde_7 : Clause := .both "各级人民政府" "畅通各类主体参与城市更新活动的渠道" "依法保障其合法权益"
theorem rule_17ff11528cde_7 (f : Key → Fact) :
    evaluate check_17ff11528cde_7 f = .opposed ↔ Opposed check_17ff11528cde_7 f :=
  opposed_iff _ _
example : probes check_17ff11528cde_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第四十六条（节选）　可能发生重污染天气的，应当及时向所在地人民政府报告。
条件义务
-/
def check_22c0a992b1de_46 : Clause := .duty "可能发生重污染天气的" "" "及时向所在地人民政府报告"
theorem rule_22c0a992b1de_46 (f : Key → Fact) :
    evaluate check_22c0a992b1de_46 f = .opposed ↔ Opposed check_22c0a992b1de_46 f :=
  opposed_iff _ _
example : probes check_22c0a992b1de_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第八十条（节选）　因污染大气环境造成损害的，应当依法承担侵权责任。
条件义务
-/
def check_22c0a992b1de_80 : Clause := .duty "因污染大气环境造成损害的" "" "依法承担侵权责任"
theorem rule_22c0a992b1de_80 (f : Key → Fact) :
    evaluate check_22c0a992b1de_80 f = .opposed ↔ Opposed check_22c0a992b1de_80 f :=
  opposed_iff _ _
example : probes check_22c0a992b1de_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十四条（节选）　出现重伤、死亡的，学校应当立即向当地公安机关报案。
条件义务
-/
def check_16bc05201aec_24 : Clause := .duty "出现重伤、死亡的" "学校" "立即向当地公安机关报案"
theorem rule_16bc05201aec_24 (f : Key → Fact) :
    evaluate check_16bc05201aec_24 f = .opposed ↔ Opposed check_16bc05201aec_24 f :=
  opposed_iff _ _
example : probes check_16bc05201aec_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十五条（节选）　出现影响社会稳定的群体性事件的，学校应当向社会治安综合治理机构报告。
条件义务
-/
def check_16bc05201aec_25 : Clause := .duty "出现影响社会稳定的群体性事件的" "学校" "向社会治安综合治理机构报告"
theorem rule_16bc05201aec_25 (f : Key → Fact) :
    evaluate check_16bc05201aec_25 f = .opposed ↔ Opposed check_16bc05201aec_25 f :=
  opposed_iff _ _
example : probes check_16bc05201aec_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十九条（节选）　对自建房擅自改扩建、更改承重结构的，不得用于生产经营活动。
条件禁止
-/
def check_3dc590c7f321_29 : Clause := .ban "对自建房擅自改扩建、更改承重结构的" "" "用于生产经营活动"
theorem rule_3dc590c7f321_29 (f : Key → Fact) :
    evaluate check_3dc590c7f321_29 f = .opposed ↔ Opposed check_3dc590c7f321_29 f :=
  opposed_iff _ _
example : probes check_3dc590c7f321_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十六条（节选）　宗教教职人员跨县（市、区）或者跨设区的市主持宗教活动的，应当经所在地和前往地的县（市、区）或者设区的市宗教团体同意。
条件义务
-/
def check_6d7e5fd787dc_26 : Clause := .duty "宗教教职人员跨县（市、区）或者跨设区的市主持宗教活动的" "" "经所在地和前往地的县（市、区）或者设区的市宗教团体同意"
theorem rule_6d7e5fd787dc_26 (f : Key → Fact) :
    evaluate check_6d7e5fd787dc_26 f = .opposed ↔ Opposed check_6d7e5fd787dc_26 f :=
  opposed_iff _ _
example : probes check_6d7e5fd787dc_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第六条（节选）　有关部门和单位应当按规定建设和完善重要经济目标的防护设施，并负责维护管理。
并列义务
-/
def check_313f0374b5f5_6 : Clause := .both "有关部门和单位" "按规定建设和完善重要经济目标的防护设施" "负责维护管理"
theorem rule_313f0374b5f5_6 (f : Key → Fact) :
    evaluate check_313f0374b5f5_6 f = .opposed ↔ Opposed check_313f0374b5f5_6 f :=
  opposed_iff _ _
example : probes check_313f0374b5f5_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第二十四条（节选）　通信、广播电视主管部门应当制定战时优先传递、发送防空警报信号方案，并报经人民防空主管部门批准。
并列义务
-/
def check_313f0374b5f5_24 : Clause := .both "通信、广播电视主管部门" "制定战时优先传递、发送防空警报信号方案" "报经人民防空主管部门批准"
theorem rule_313f0374b5f5_24 (f : Key → Fact) :
    evaluate check_313f0374b5f5_24 f = .opposed ↔ Opposed check_313f0374b5f5_24 f :=
  opposed_iff _ _
example : probes check_313f0374b5f5_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第二十九条（节选）　各组建单位应当对群众防空组织进行年度组织整顿，并报人民防空主管部门备案。
并列义务
-/
def check_313f0374b5f5_29 : Clause := .both "各组建单位" "对群众防空组织进行年度组织整顿" "报人民防空主管部门备案"
theorem rule_313f0374b5f5_29 (f : Key → Fact) :
    evaluate check_313f0374b5f5_29 f = .opposed ↔ Opposed check_313f0374b5f5_29 f :=
  opposed_iff _ _
example : probes check_313f0374b5f5_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第十八条（节选）　检查结论有错误的，应当立即改正。
条件义务
-/
def check_306f0468118d_18 : Clause := .duty "检查结论有错误的" "" "立即改正"
theorem rule_306f0468118d_18 (f : Key → Fact) :
    evaluate check_306f0468118d_18 f = .opposed ↔ Opposed check_306f0468118d_18 f :=
  opposed_iff _ _
example : probes check_306f0468118d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第三十一条（节选）　未移交的，不得离职。
条件禁止
-/
def check_306f0468118d_31 : Clause := .ban "未移交的" "" "离职"
theorem rule_306f0468118d_31 (f : Key → Fact) :
    evaluate check_306f0468118d_31 f = .opposed ↔ Opposed check_306f0468118d_31 f :=
  opposed_iff _ _
example : probes check_306f0468118d_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十九条（节选）　参加视察、专题调研活动的半数以上代表对研究处理情况不满意的，有关机关、组织应当重新研究处理并在两个月内反馈代表。
条件义务
-/
def check_edbfb52739d6_19 : Clause := .duty "参加视察、专题调研活动的半数以上代表对研究处理情况不满意的" "有关机关、组织" "重新研究处理并在两个月内反馈代表"
theorem rule_edbfb52739d6_19 (f : Key → Fact) :
    evaluate check_edbfb52739d6_19 f = .opposed ↔ Opposed check_edbfb52739d6_19 f :=
  opposed_iff _ _
example : probes check_edbfb52739d6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第十九条（节选）　大中专院校毕业生到乡（镇）从事农业技术推广工作的，应当按照国家有关规定上浮工资。
条件义务
-/
def check_87477599c5d5_19 : Clause := .duty "大中专院校毕业生到乡（镇）从事农业技术推广工作的" "" "按照国家有关规定上浮工资"
theorem rule_87477599c5d5_19 (f : Key → Fact) :
    evaluate check_87477599c5d5_19 f = .opposed ↔ Opposed check_87477599c5d5_19 f :=
  opposed_iff _ _
example : probes check_87477599c5d5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十二条（节选）　承包方申请办理权证变更登记的，应当提交变更的书面申请、已变更的土地承包合同或者其他证明以及土地承包经营权证原件等材料。
条件义务
-/
def check_e091b4510f99_42 : Clause := .duty "承包方申请办理权证变更登记的" "" "提交变更的书面申请、已变更的土地承包合同或者其他证明以及土地承包经营权证原件等材料"
theorem rule_e091b4510f99_42 (f : Key → Fact) :
    evaluate check_e091b4510f99_42 f = .opposed ↔ Opposed check_e091b4510f99_42 f :=
  opposed_iff _ _
example : probes check_e091b4510f99_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十四条（节选）　土地承包经营权证损毁、遗失的，承包方应当向登记机构申请换发、补发。
条件义务
-/
def check_e091b4510f99_44 : Clause := .duty "土地承包经营权证损毁、遗失的" "承包方" "向登记机构申请换发、补发"
theorem rule_e091b4510f99_44 (f : Key → Fact) :
    evaluate check_e091b4510f99_44 f = .opposed ↔ Opposed check_e091b4510f99_44 f :=
  opposed_iff _ _
example : probes check_e091b4510f99_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十八条（节选）　经调解达成协议的，应当制作调解协议书。
条件义务
-/
def check_e091b4510f99_48 : Clause := .duty "经调解达成协议的" "" "制作调解协议书"
theorem rule_e091b4510f99_48 (f : Key → Fact) :
    evaluate check_e091b4510f99_48 f = .opposed ↔ Opposed check_e091b4510f99_48 f :=
  opposed_iff _ _
example : probes check_e091b4510f99_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第五十四条（节选）　未签订土地承包合同的，应当自本办法实施之日起六个月内补签。
条件义务
-/
def check_e091b4510f99_54 : Clause := .duty "未签订土地承包合同的" "" "自本办法实施之日起六个月内补签"
theorem rule_e091b4510f99_54 (f : Key → Fact) :
    evaluate check_e091b4510f99_54 f = .opposed ↔ Opposed check_e091b4510f99_54 f :=
  opposed_iff _ _
example : probes check_e091b4510f99_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十八条（节选）　台湾同胞在本省活动中使用台湾居民居住证证明身份的，有关组织和个人不得拒绝。
条件禁止
-/
def check_287fae14f6aa_18 : Clause := .ban "台湾同胞在本省活动中使用台湾居民居住证证明身份的" "有关组织和个人" "拒绝"
theorem rule_287fae14f6aa_18 (f : Key → Fact) :
    evaluate check_287fae14f6aa_18 f = .opposed ↔ Opposed check_287fae14f6aa_18 f :=
  opposed_iff _ _
example : probes check_287fae14f6aa_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十二条（节选）　人民政府、监察委员会、人民法院、人民检察院要求向常务委员会报告专项工作的，应当于每年十一月底前向常务委员会提出下一年度监督工作的议题建议。
条件义务
-/
def check_269aa5382a83_12 : Clause := .duty "人民政府、监察委员会、人民法院、人民检察院要求向常务委员会报告专项工作的" "" "于每年十一月底前向常务委员会提出下一年度监督工作的议题建议"
theorem rule_269aa5382a83_12 (f : Key → Fact) :
    evaluate check_269aa5382a83_12 f = .opposed ↔ Opposed check_269aa5382a83_12 f :=
  opposed_iff _ _
example : probes check_269aa5382a83_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第三十条（节选）　经人民代表大会批准的国民经济和社会发展计划在执行过程中需要作出部分调整的，人民政府应当最迟于当年十月底前将调整方案报请常务委员会审查和批准。
条件义务
-/
def check_269aa5382a83_30 : Clause := .duty "经人民代表大会批准的国民经济和社会发展计划在执行过程中需要作出部分调整的" "人民政府" "最迟于当年十月底前将调整方案报请常务委员会审查和批准"
theorem rule_269aa5382a83_30 (f : Key → Fact) :
    evaluate check_269aa5382a83_30 f = .opposed ↔ Opposed check_269aa5382a83_30 f :=
  opposed_iff _ _
example : probes check_269aa5382a83_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第十八条（节选）　乡（镇）人民政府应当将永久基本农田的位置、范围向社会公告，并设立保护标志。
并列义务
-/
def check_a99591739121_18 : Clause := .both "乡（镇）人民政府" "将永久基本农田的位置、范围向社会公告" "设立保护标志"
theorem rule_a99591739121_18 (f : Key → Fact) :
    evaluate check_a99591739121_18 f = .opposed ↔ Opposed check_a99591739121_18 f :=
  opposed_iff _ _
example : probes check_a99591739121_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十九条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一土地有两个以上意向用地者的，应当采取招标、拍卖、挂牌等竞争性方式确定土地使用者。
条件义务
-/
def check_a99591739121_29 : Clause := .duty "工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一土地有两个以上意向用地者的" "" "采取招标、拍卖、挂牌等竞争性方式确定土地使用者"
theorem rule_a99591739121_29 (f : Key → Fact) :
    evaluate check_a99591739121_29 f = .opposed ↔ Opposed check_a99591739121_29 f :=
  opposed_iff _ _
example : probes check_a99591739121_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十八条（节选）　设区的市、县（市）人民政府应当依法保障乡村产业发展、乡（镇）村公共设施、公益事业建设用地需求，并按照国家规定预留相关建设用地指标。
并列义务
-/
def check_a99591739121_38 : Clause := .both "设区的市、县（市）人民政府" "依法保障乡村产业发展、乡（镇）村公共设施、公益事业建设用地需求" "按照国家规定预留相关建设用地指标"
theorem rule_a99591739121_38 (f : Key → Fact) :
    evaluate check_a99591739121_38 f = .opposed ↔ Opposed check_a99591739121_38 f :=
  opposed_iff _ _
example : probes check_a99591739121_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十四条（节选）　经批准异地建住宅的，应当将原宅基地交还原农村集体经济组织。
条件义务
-/
def check_a99591739121_44 : Clause := .duty "经批准异地建住宅的" "" "将原宅基地交还原农村集体经济组织"
theorem rule_a99591739121_44 (f : Key → Fact) :
    evaluate check_a99591739121_44 f = .opposed ↔ Opposed check_a99591739121_44 f :=
  opposed_iff _ _
example : probes check_a99591739121_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十九条（节选）　社会资本投入土地综合整治有两个以上意向投资者的，应当采取公平竞争方式确定投资主体。
条件义务
-/
def check_a99591739121_49 : Clause := .duty "社会资本投入土地综合整治有两个以上意向投资者的" "" "采取公平竞争方式确定投资主体"
theorem rule_a99591739121_49 (f : Key → Fact) :
    evaluate check_a99591739121_49 f = .opposed ↔ Opposed check_a99591739121_49 f :=
  opposed_iff _ _
example : probes check_a99591739121_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第十九条（节选）　经有关部门和工会共同审查、验收不合格的，不得施工、投产和使用。
条件禁止
-/
def check_3d0fd4af6e80_19 : Clause := .ban "经有关部门和工会共同审查、验收不合格的" "" "施工、投产和使用"
theorem rule_3d0fd4af6e80_19 (f : Key → Fact) :
    evaluate check_3d0fd4af6e80_19 f = .opposed ↔ Opposed check_3d0fd4af6e80_19 f :=
  opposed_iff _ _
example : probes check_3d0fd4af6e80_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十三条（节选）　企业、事业单位应当认真研究工会的意见，并及时予以答复。
并列义务
-/
def check_3d0fd4af6e80_23 : Clause := .both "企业、事业单位" "认真研究工会的意见" "及时予以答复"
theorem rule_3d0fd4af6e80_23 (f : Key → Fact) :
    evaluate check_3d0fd4af6e80_23 f = .opposed ↔ Opposed check_3d0fd4af6e80_23 f :=
  opposed_iff _ _
example : probes check_3d0fd4af6e80_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十三条（节选）　政府财政部门应当将由财政拨款的机关、事业单位的工会经费列入年度财政预算，并将由财政统发工资单位的工会经费按月足额直接划拨给本级地方总工会。
并列义务
-/
def check_3d0fd4af6e80_33 : Clause := .both "政府财政部门" "将由财政拨款的机关、事业单位的工会经费列入年度财政预算" "将由财政统发工资单位的工会经费按月足额直接划拨给本级地方总工会"
theorem rule_3d0fd4af6e80_33 (f : Key → Fact) :
    evaluate check_3d0fd4af6e80_33 f = .opposed ↔ Opposed check_3d0fd4af6e80_33 f :=
  opposed_iff _ _
example : probes check_3d0fd4af6e80_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十四条（节选）　对在引进、引荐工作中做出突出贡献的，当地人民政府和有关部门应当给予表彰、奖励。
条件义务
-/
def check_4fac66943432_14 : Clause := .duty "对在引进、引荐工作中做出突出贡献的" "当地人民政府和有关部门" "给予表彰、奖励"
theorem rule_4fac66943432_14 (f : Key → Fact) :
    evaluate check_4fac66943432_14 f = .opposed ↔ Opposed check_4fac66943432_14 f :=
  opposed_iff _ _
example : probes check_4fac66943432_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十七条（节选）　慈善组织接受个人求助的，应当对求助信息的真实性进行核实。
条件义务
-/
def check_b7594f51f245_17 : Clause := .duty "慈善组织接受个人求助的" "" "对求助信息的真实性进行核实"
theorem rule_b7594f51f245_17 (f : Key → Fact) :
    evaluate check_b7594f51f245_17 f = .opposed ↔ Opposed check_b7594f51f245_17 f :=
  opposed_iff _ _
example : probes check_b7594f51f245_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十六条（节选）　志愿者需要志愿服务记录证明的，慈善组织应当依据志愿服务记录及时无偿、如实出具。
条件义务
-/
def check_b7594f51f245_36 : Clause := .duty "志愿者需要志愿服务记录证明的" "慈善组织" "依据志愿服务记录及时无偿、如实出具"
theorem rule_b7594f51f245_36 (f : Key → Fact) :
    evaluate check_b7594f51f245_36 f = .opposed ↔ Opposed check_b7594f51f245_36 f :=
  opposed_iff _ _
example : probes check_b7594f51f245_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十七条（节选）　慈善组织安排志愿者参与慈善服务的，应当提供必要的培训。
条件义务
-/
def check_b7594f51f245_37 : Clause := .duty "慈善组织安排志愿者参与慈善服务的" "" "提供必要的培训"
theorem rule_b7594f51f245_37 (f : Key → Fact) :
    evaluate check_b7594f51f245_37 f = .opposed ↔ Opposed check_b7594f51f245_37 f :=
  opposed_iff _ _
example : probes check_b7594f51f245_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十七条（节选）　招标人采用公开招标方式的，应当发布招标公告。
条件义务
-/
def check_db8c38cd5f79_17 : Clause := .duty "招标人采用公开招标方式的" "" "发布招标公告"
theorem rule_db8c38cd5f79_17 (f : Key → Fact) :
    evaluate check_db8c38cd5f79_17 f = .opposed ↔ Opposed check_db8c38cd5f79_17 f :=
  opposed_iff _ _
example : probes check_db8c38cd5f79_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十六条（节选）　提交投标文件的投标人少于三个的，招标人应当在分析招标失败的原因并采取相应措施后依照本办法重新招标。
条件义务
-/
def check_db8c38cd5f79_26 : Clause := .duty "提交投标文件的投标人少于三个的" "招标人" "在分析招标失败的原因并采取相应措施后依照本办法重新招标"
theorem rule_db8c38cd5f79_26 (f : Key → Fact) :
    evaluate check_db8c38cd5f79_26 f = .opposed ↔ Opposed check_db8c38cd5f79_26 f :=
  opposed_iff _ _
example : probes check_db8c38cd5f79_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三十五条（节选）　评标委员会成员遇有疑难问题需要咨询的，有关人员应当在公共资源交易中心专设的答疑区回答咨询。
条件义务
-/
def check_db8c38cd5f79_35 : Clause := .duty "评标委员会成员遇有疑难问题需要咨询的" "有关人员" "在公共资源交易中心专设的答疑区回答咨询"
theorem rule_db8c38cd5f79_35 (f : Key → Fact) :
    evaluate check_db8c38cd5f79_35 f = .opposed ↔ Opposed check_db8c38cd5f79_35 f :=
  opposed_iff _ _
example : probes check_db8c38cd5f79_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五十三条（节选）　行政监督部门在查处招标投标违法行为时需要相关单位配合的，有关单位应当予以协助。
条件义务
-/
def check_db8c38cd5f79_53 : Clause := .duty "行政监督部门在查处招标投标违法行为时需要相关单位配合的" "有关单位" "予以协助"
theorem rule_db8c38cd5f79_53 (f : Key → Fact) :
    evaluate check_db8c38cd5f79_53 f = .opposed ↔ Opposed check_db8c38cd5f79_53 f :=
  opposed_iff _ _
example : probes check_db8c38cd5f79_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五十七条（节选）　因行政监督部门工作人员失职渎职而出现招标投标违法违纪行为的，监察机关应当依法追究相关责任人员的责任。
条件义务
-/
def check_db8c38cd5f79_57 : Clause := .duty "因行政监督部门工作人员失职渎职而出现招标投标违法违纪行为的" "监察机关" "依法追究相关责任人员的责任"
theorem rule_db8c38cd5f79_57 (f : Key → Fact) :
    evaluate check_db8c38cd5f79_57 f = .opposed ↔ Opposed check_db8c38cd5f79_57 f :=
  opposed_iff _ _
example : probes check_db8c38cd5f79_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第十九条（节选）　村民委员会应当保证所公布事项的真实性，并接受村民的查询。
并列义务
-/
def check_a76189e16ff2_19 : Clause := .both "村民委员会" "保证所公布事项的真实性" "接受村民的查询"
theorem rule_a76189e16ff2_19 (f : Key → Fact) :
    evaluate check_a76189e16ff2_19 f = .opposed ↔ Opposed check_a76189e16ff2_19 f :=
  opposed_iff _ _
example : probes check_a76189e16ff2_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十七条（节选）　医疗、保健机构应当按照国家有关规定负责对收养婴儿的福利机构和幼儿园、托育机构的卫生保健进行业务指导，并定期对其卫生保健状况进行监测。
并列义务
-/
def check_930992925cd6_17 : Clause := .both "医疗、保健机构" "按照国家有关规定负责对收养婴儿的福利机构和幼儿园、托育机构的卫生保健进行业务指导" "定期对其卫生保健状况进行监测"
theorem rule_930992925cd6_17 (f : Key → Fact) :
    evaluate check_930992925cd6_17 f = .opposed ↔ Opposed check_930992925cd6_17 f :=
  opposed_iff _ _
example : probes check_930992925cd6_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十七条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_9635c3aa9001_27 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_9635c3aa9001_27 (f : Key → Fact) :
    evaluate check_9635c3aa9001_27 f = .opposed ↔ Opposed check_9635c3aa9001_27 f :=
  opposed_iff _ _
example : probes check_9635c3aa9001_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十九条（节选）　经营者以广告、产品说明、实物样品或者其他方式表明商品或者服务质量、售后服务、消费环境等状况的，应当保证其提供的商品或者服务的实际状况与表明的状况相符。
条件义务
-/
def check_35382b1984c0_19 : Clause := .duty "经营者以广告、产品说明、实物样品或者其他方式表明商品或者服务质量、售后服务、消费环境等状况的" "" "保证其提供的商品或者服务的实际状况与表明的状况相符"
theorem rule_35382b1984c0_19 (f : Key → Fact) :
    evaluate check_35382b1984c0_19 f = .opposed ↔ Opposed check_35382b1984c0_19 f :=
  opposed_iff _ _
example : probes check_35382b1984c0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六十六条（节选）　消费者权益保护委员会或者有关行政主管部门进行调解的，消费者应当提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系存在的证据。
条件义务
-/
def check_35382b1984c0_66 : Clause := .duty "消费者权益保护委员会或者有关行政主管部门进行调解的" "消费者" "提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系存在的证据"
theorem rule_35382b1984c0_66 (f : Key → Fact) :
    evaluate check_35382b1984c0_66 f = .opposed ↔ Opposed check_35382b1984c0_66 f :=
  opposed_iff _ _
example : probes check_35382b1984c0_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十条（节选）　未取得安全生产许可证的，不得从事煤炭生产活动。
条件禁止
-/
def check_837e4969f6ce_10 : Clause := .ban "未取得安全生产许可证的" "" "从事煤炭生产活动"
theorem rule_837e4969f6ce_10 (f : Key → Fact) :
    evaluate check_837e4969f6ce_10 f = .opposed ↔ Opposed check_837e4969f6ce_10 f :=
  opposed_iff _ _
example : probes check_837e4969f6ce_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第五条（节选）　修改或者变更设计文件涉及生产安全的，必须经原批准机关以及同级人民政府矿山安全监管部门、卫生部门和工会同意。
条件义务
-/
def check_ff68e9000a86_5 : Clause := .duty "修改或者变更设计文件涉及生产安全的" "" "经原批准机关以及同级人民政府矿山安全监管部门、卫生部门和工会同意"
theorem rule_ff68e9000a86_5 (f : Key → Fact) :
    evaluate check_ff68e9000a86_5 f = .opposed ↔ Opposed check_ff68e9000a86_5 f :=
  opposed_iff _ _
example : probes check_ff68e9000a86_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第九条（节选）　不符合标准的，不得使用。
条件禁止
-/
def check_ff68e9000a86_9 : Clause := .ban "不符合标准的" "" "使用"
theorem rule_ff68e9000a86_9 (f : Key → Fact) :
    evaluate check_ff68e9000a86_9 f = .opposed ↔ Opposed check_ff68e9000a86_9 f :=
  opposed_iff _ _
example : probes check_ff68e9000a86_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三十五条（节选）　因无证开采或者越界开采致使毗邻矿山企业人员伤亡或者财产损失的，应当承担赔偿责任和其他法律责任。
条件义务
-/
def check_ff68e9000a86_35 : Clause := .duty "因无证开采或者越界开采致使毗邻矿山企业人员伤亡或者财产损失的" "" "承担赔偿责任和其他法律责任"
theorem rule_ff68e9000a86_35 (f : Key → Fact) :
    evaluate check_ff68e9000a86_35 f = .opposed ↔ Opposed check_ff68e9000a86_35 f :=
  opposed_iff _ _
example : probes check_ff68e9000a86_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第四十六条（节选）　其代理人代为办理的，应当严格依法审查其代理资格。
条件义务
-/
def check_a0a3e8b3a550_46 : Clause := .duty "其代理人代为办理的" "" "严格依法审查其代理资格"
theorem rule_a0a3e8b3a550_46 (f : Key → Fact) :
    evaluate check_a0a3e8b3a550_46 f = .opposed ↔ Opposed check_a0a3e8b3a550_46 f :=
  opposed_iff _ _
example : probes check_a0a3e8b3a550_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第四十七条（节选）　对行动不便的老年人因合法权益受到侵害而投诉或者求助的，县级以上人民政府司法行政、人力资源和社会保障等有关部门应当上门或者采取其他方便的形式调查处理。
条件义务
-/
def check_a0a3e8b3a550_47 : Clause := .duty "对行动不便的老年人因合法权益受到侵害而投诉或者求助的" "县级以上人民政府司法行政、人力资源和社会保障等有关部门" "上门或者采取其他方便的形式调查处理"
theorem rule_a0a3e8b3a550_47 (f : Key → Fact) :
    evaluate check_a0a3e8b3a550_47 f = .opposed ↔ Opposed check_a0a3e8b3a550_47 f :=
  opposed_iff _ _
example : probes check_a0a3e8b3a550_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第五十六条（节选）　老年人因工伤亡的，用人单位应当依法参照工伤保险赔偿标准对其承担人身损害赔偿责任。
条件义务
-/
def check_a0a3e8b3a550_56 : Clause := .duty "老年人因工伤亡的" "用人单位" "依法参照工伤保险赔偿标准对其承担人身损害赔偿责任"
theorem rule_a0a3e8b3a550_56 (f : Key → Fact) :
    evaluate check_a0a3e8b3a550_56 f = .opposed ↔ Opposed check_a0a3e8b3a550_56 f :=
  opposed_iff _ _
example : probes check_a0a3e8b3a550_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第十三条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_c18e0e5a40f5_13 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_c18e0e5a40f5_13 (f : Key → Fact) :
    evaluate check_c18e0e5a40f5_13 f = .opposed ↔ Opposed check_c18e0e5a40f5_13 f :=
  opposed_iff _ _
example : probes check_c18e0e5a40f5_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二十六条（节选）　设置限速标志的，应当设置相应的解除限速标志。
条件义务
-/
def check_618dfc6ecd17_26 : Clause := .duty "设置限速标志的" "" "设置相应的解除限速标志"
theorem rule_618dfc6ecd17_26 (f : Key → Fact) :
    evaluate check_618dfc6ecd17_26 f = .opposed ↔ Opposed check_618dfc6ecd17_26 f :=
  opposed_iff _ _
example : probes check_618dfc6ecd17_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二十八条（节选）　城市道路宽度超过四条机动车道的，道路管理部门应当在车行道的中央分隔带或者机动车道与非机动车道之间的分隔带上设置行人安全岛。
条件义务
-/
def check_618dfc6ecd17_28 : Clause := .duty "城市道路宽度超过四条机动车道的" "道路管理部门" "在车行道的中央分隔带或者机动车道与非机动车道之间的分隔带上设置行人安全岛"
theorem rule_618dfc6ecd17_28 (f : Key → Fact) :
    evaluate check_618dfc6ecd17_28 f = .opposed ↔ Opposed check_618dfc6ecd17_28 f :=
  opposed_iff _ _
example : probes check_618dfc6ecd17_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第五十八条（节选）　因抢救受伤人员变动现场的，应当标明位置。
条件义务
-/
def check_618dfc6ecd17_58 : Clause := .duty "因抢救受伤人员变动现场的" "" "标明位置"
theorem rule_618dfc6ecd17_58 (f : Key → Fact) :
    evaluate check_618dfc6ecd17_58 f = .opposed ↔ Opposed check_618dfc6ecd17_58 f :=
  opposed_iff _ _
example : probes check_618dfc6ecd17_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第五十九条（节选）　高速公路上发生交通事故需要清障施救的，公安机关交通管理部门应当及时通知交通运输主管部门统一管理的清障施救队伍。
条件义务
-/
def check_618dfc6ecd17_59 : Clause := .duty "高速公路上发生交通事故需要清障施救的" "公安机关交通管理部门" "及时通知交通运输主管部门统一管理的清障施救队伍"
theorem rule_618dfc6ecd17_59 (f : Key → Fact) :
    evaluate check_618dfc6ecd17_59 f = .opposed ↔ Opposed check_618dfc6ecd17_59 f :=
  opposed_iff _ _
example : probes check_618dfc6ecd17_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第六十九条（节选）　因抢救受伤人员需要保险公司在机动车交通事故责任强制保险责任限额范围内支付或者垫付抢救费用的，公安机关交通管理部门应当及时向保险公司发出支付或者垫付通知。
条件义务
-/
def check_618dfc6ecd17_69 : Clause := .duty "因抢救受伤人员需要保险公司在机动车交通事故责任强制保险责任限额范围内支付或者垫付抢救费用的" "公安机关交通管理部门" "及时向保险公司发出支付或者垫付通知"
theorem rule_618dfc6ecd17_69 (f : Key → Fact) :
    evaluate check_618dfc6ecd17_69 f = .opposed ↔ Opposed check_618dfc6ecd17_69 f :=
  opposed_iff _ _
example : probes check_618dfc6ecd17_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十四条（节选）　运输、携带、邮寄受保护的野生动物或者其产品出县境的，应当持有县级以上人民政府野生动物主管部门核发的野生动物或者其产品运输证明。
条件义务
-/
def check_ef334dbfde52_24 : Clause := .duty "运输、携带、邮寄受保护的野生动物或者其产品出县境的" "" "持有县级以上人民政府野生动物主管部门核发的野生动物或者其产品运输证明"
theorem rule_ef334dbfde52_24 (f : Key → Fact) :
    evaluate check_ef334dbfde52_24 f = .opposed ↔ Opposed check_ef334dbfde52_24 f :=
  opposed_iff _ _
example : probes check_ef334dbfde52_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十六条（节选）　以营利为目的的，必须凭驯养繁殖许可证向工商行政管理部门申请登记注册。
条件义务
-/
def check_ef334dbfde52_26 : Clause := .duty "以营利为目的的" "" "凭驯养繁殖许可证向工商行政管理部门申请登记注册"
theorem rule_ef334dbfde52_26 (f : Key → Fact) :
    evaluate check_ef334dbfde52_26 f = .opposed ↔ Opposed check_ef334dbfde52_26 f :=
  opposed_iff _ _
example : probes check_ef334dbfde52_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十八条（节选）　持有狩猎证的单位和个人需要销售依法猎获的省保护的有益的或者有重要经济、科学研究价值的陆生野生动物或者其产品的，应当凭狩猎证到集贸市场销售。
条件义务
-/
def check_ef334dbfde52_28 : Clause := .duty "持有狩猎证的单位和个人需要销售依法猎获的省保护的有益的或者有重要经济、科学研究价值的陆生野生动物或者其产品的" "" "凭狩猎证到集贸市场销售"
theorem rule_ef334dbfde52_28 (f : Key → Fact) :
    evaluate check_ef334dbfde52_28 f = .opposed ↔ Opposed check_ef334dbfde52_28 f :=
  opposed_iff _ _
example : probes check_ef334dbfde52_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第二十四条（节选）　洪水影响评价报告未经有关水行政主管部门审查批准的，建设单位不得开工建设。
条件禁止
-/
def check_b5d1a5ca8b9e_24 : Clause := .ban "洪水影响评价报告未经有关水行政主管部门审查批准的" "建设单位" "开工建设"
theorem rule_b5d1a5ca8b9e_24 (f : Key → Fact) :
    evaluate check_b5d1a5ca8b9e_24 f = .opposed ↔ Opposed check_b5d1a5ca8b9e_24 f :=
  opposed_iff _ _
example : probes check_b5d1a5ca8b9e_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十一条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_406dceff1c4c_11 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_406dceff1c4c_11 (f : Key → Fact) :
    evaluate check_406dceff1c4c_11 f = .opposed ↔ Opposed check_406dceff1c4c_11 f :=
  opposed_iff _ _
example : probes check_406dceff1c4c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十三条（节选）　参加人已经集合的，应当负责解散。
条件义务
-/
def check_406dceff1c4c_13 : Clause := .duty "参加人已经集合的" "" "负责解散"
theorem rule_406dceff1c4c_13 (f : Key → Fact) :
    evaluate check_406dceff1c4c_13 f = .opposed ↔ Opposed check_406dceff1c4c_13 f :=
  opposed_iff _ _
example : probes check_406dceff1c4c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
