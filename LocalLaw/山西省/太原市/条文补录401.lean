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

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十一条（节选）　没有国家标准和设计规范的，应当符合省和市制定的地方标准和设计规范。
条件义务
-/
def check_664e89766914_11 : Clause := .duty "没有国家标准和设计规范的" "" "符合省和市制定的地方标准和设计规范"
theorem rule_664e89766914_11 (f : Key → Fact) :
    evaluate check_664e89766914_11 f = .opposed ↔ Opposed check_664e89766914_11 f :=
  opposed_iff _ _
example : probes check_664e89766914_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第二十四条（节选）　社会组织和个人投资、捐赠建设中小学校、幼儿园的，应当按照国家有关规定给予优惠。
条件义务
-/
def check_664e89766914_24 : Clause := .duty "社会组织和个人投资、捐赠建设中小学校、幼儿园的" "" "按照国家有关规定给予优惠"
theorem rule_664e89766914_24 (f : Key → Fact) :
    evaluate check_664e89766914_24 f = .opposed ↔ Opposed check_664e89766914_24 f :=
  opposed_iff _ _
example : probes check_664e89766914_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十条（节选）　住宅建设项目不具备配建中小学校、幼儿园条件的，市、县（市、区）人民政府应当统筹协调教育资源。
条件义务
-/
def check_664e89766914_30 : Clause := .duty "住宅建设项目不具备配建中小学校、幼儿园条件的" "市、县（市、区）人民政府" "统筹协调教育资源"
theorem rule_664e89766914_30 (f : Key → Fact) :
    evaluate check_664e89766914_30 f = .opposed ↔ Opposed check_664e89766914_30 f :=
  opposed_iff _ _
example : probes check_664e89766914_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十一条（节选）　配建中小学校、幼儿园不符合相关标准和规范要求的，建设单位应当及时整改。
条件义务
-/
def check_664e89766914_31 : Clause := .duty "配建中小学校、幼儿园不符合相关标准和规范要求的" "建设单位" "及时整改"
theorem rule_664e89766914_31 (f : Key → Fact) :
    evaluate check_664e89766914_31 f = .opposed ↔ Opposed check_664e89766914_31 f :=
  opposed_iff _ _
example : probes check_664e89766914_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十五条（节选）　教育行政部门应当组织对因城市建设、人口变化等因素影响学校布局、学生就学的情况进行评估，并及时将评估结果向本级人民政府报告。
并列义务
-/
def check_664e89766914_35 : Clause := .both "教育行政部门" "组织对因城市建设、人口变化等因素影响学校布局、学生就学的情况进行评估" "及时将评估结果向本级人民政府报告"
theorem rule_664e89766914_35 (f : Key → Fact) :
    evaluate check_664e89766914_35 f = .opposed ↔ Opposed check_664e89766914_35 f :=
  opposed_iff _ _
example : probes check_664e89766914_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第二十四条（节选）　单位从未缴存住房公积金的，应当补缴自国务院《住房公积金管理条例》实施之月起欠缴职工的住房公积金。
条件义务
-/
def check_9910a0d76cfa_24 : Clause := .duty "单位从未缴存住房公积金的" "" "补缴自国务院《住房公积金管理条例》实施之月起欠缴职工的住房公积金"
theorem rule_9910a0d76cfa_24 (f : Key → Fact) :
    evaluate check_9910a0d76cfa_24 f = .opposed ↔ Opposed check_9910a0d76cfa_24 f :=
  opposed_iff _ _
example : probes check_9910a0d76cfa_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第十五条（节选）　经批准拆除公共体育设施或者改变其功能、用途的，应当依照国家有关法律、行政法规的规定择地重建。
条件义务
-/
def check_4d6bf2d4a39f_15 : Clause := .duty "经批准拆除公共体育设施或者改变其功能、用途的" "" "依照国家有关法律、行政法规的规定择地重建"
theorem rule_4d6bf2d4a39f_15 (f : Key → Fact) :
    evaluate check_4d6bf2d4a39f_15 f = .opposed ↔ Opposed check_4d6bf2d4a39f_15 f :=
  opposed_iff _ _
example : probes check_4d6bf2d4a39f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第二十条（节选）　展会的举办者发现有假冒他人专利或者冒充专利行为的，应当向专利管理部门举报。
条件义务
-/
def check_1a7ec86dc159_20 : Clause := .duty "展会的举办者发现有假冒他人专利或者冒充专利行为的" "" "向专利管理部门举报"
theorem rule_1a7ec86dc159_20 (f : Key → Fact) :
    evaluate check_1a7ec86dc159_20 f = .opposed ↔ Opposed check_1a7ec86dc159_20 f :=
  opposed_iff _ _
example : probes check_1a7ec86dc159_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十八条（节选）　市、县（市、区）文化行政部门应当会同有关部门对促进文化产业发展专项资金的使用情况进行年度评价，并将评价结果报告本级人民政府。
并列义务
-/
def check_d51a232df57c_18 : Clause := .both "市、县（市、区）文化行政部门" "会同有关部门对促进文化产业发展专项资金的使用情况进行年度评价" "将评价结果报告本级人民政府"
theorem rule_d51a232df57c_18 (f : Key → Fact) :
    evaluate check_d51a232df57c_18 f = .opposed ↔ Opposed check_d51a232df57c_18 f :=
  opposed_iff _ _
example : probes check_d51a232df57c_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立文化产业人才培养和引进机制，并将文化产业人才的培养和引进纳入人才管理工作规划。
并列义务
-/
def check_d51a232df57c_24 : Clause := .both "市、县（市、区）人民政府" "建立文化产业人才培养和引进机制" "将文化产业人才的培养和引进纳入人才管理工作规划"
theorem rule_d51a232df57c_24 (f : Key → Fact) :
    evaluate check_d51a232df57c_24 f = .opposed ↔ Opposed check_d51a232df57c_24 f :=
  opposed_iff _ _
example : probes check_d51a232df57c_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其有关部门应当指导、支持文化企业从事文化产品和服务出口业务，并在创意策划、研发设计、出国参展、知识产权保护、境外投资、广告宣传、整体推广、营销网络、金融保险、公共信息服务等方面给予扶持。
并列义务
-/
def check_d51a232df57c_45 : Clause := .both "市、县（市、区）人民政府及其有关部门" "指导、支持文化企业从事文化产品和服务出口业务" "在创意策划、研发设计、出国参展、知识产权保护、境外投资、广告宣传、整体推广、营销网络、金融保险、公共信息服务等方面给予扶持"
theorem rule_d51a232df57c_45 (f : Key → Fact) :
    evaluate check_d51a232df57c_45 f = .opposed ↔ Opposed check_d51a232df57c_45 f :=
  opposed_iff _ _
example : probes check_d51a232df57c_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第五条（节选）　市、县（市、区）人民政府应当安排科技服务业发展引导资金，并随着经济发展逐步增加。
并列义务
-/
def check_c37173d4ef99_5 : Clause := .both "市、县（市、区）人民政府" "安排科技服务业发展引导资金" "随着经济发展逐步增加"
theorem rule_c37173d4ef99_5 (f : Key → Fact) :
    evaluate check_c37173d4ef99_5 f = .opposed ↔ Opposed check_c37173d4ef99_5 f :=
  opposed_iff _ _
example : probes check_c37173d4ef99_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十二条（节选）　已建成公园的绿化用地比例未达到规定标准的，不得新建、扩建各类建（构）筑物。
条件禁止
-/
def check_22daefde6d10_12 : Clause := .ban "已建成公园的绿化用地比例未达到规定标准的" "" "新建、扩建各类建（构）筑物"
theorem rule_22daefde6d10_12 (f : Key → Fact) :
    evaluate check_22daefde6d10_12 f = .opposed ↔ Opposed check_22daefde6d10_12 f :=
  opposed_iff _ _
example : probes check_22daefde6d10_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第二十条（节选）　市政公用工程涉及公园用地的，应当采取避让措施。
条件义务
-/
def check_22daefde6d10_20 : Clause := .duty "市政公用工程涉及公园用地的" "" "采取避让措施"
theorem rule_22daefde6d10_20 (f : Key → Fact) :
    evaluate check_22daefde6d10_20 f = .opposed ↔ Opposed check_22daefde6d10_20 f :=
  opposed_iff _ _
example : probes check_22daefde6d10_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第二十六条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_22daefde6d10_26 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_22daefde6d10_26 (f : Key → Fact) :
    evaluate check_22daefde6d10_26 f = .opposed ↔ Opposed check_22daefde6d10_26 f :=
  opposed_iff _ _
example : probes check_22daefde6d10_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十二条（节选）　对公园树木、草坪、设施造成损坏的，应当赔偿。
条件义务
-/
def check_22daefde6d10_32 : Clause := .duty "对公园树木、草坪、设施造成损坏的" "" "赔偿"
theorem rule_22daefde6d10_32 (f : Key → Fact) :
    evaluate check_22daefde6d10_32 f = .opposed ↔ Opposed check_22daefde6d10_32 f :=
  opposed_iff _ _
example : probes check_22daefde6d10_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十三条（节选）　涉及文物的，应当经文物行政主管部门批准。
条件义务
-/
def check_22daefde6d10_33 : Clause := .duty "涉及文物的" "" "经文物行政主管部门批准"
theorem rule_22daefde6d10_33 (f : Key → Fact) :
    evaluate check_22daefde6d10_33 f = .opposed ↔ Opposed check_22daefde6d10_33 f :=
  opposed_iff _ _
example : probes check_22daefde6d10_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十八条（节选）　发生突发事件需要进入公园避灾避险的，公园管理机构应当及时开放避难场所。
条件义务
-/
def check_22daefde6d10_38 : Clause := .duty "发生突发事件需要进入公园避灾避险的" "公园管理机构" "及时开放避难场所"
theorem rule_22daefde6d10_38 (f : Key → Fact) :
    evaluate check_22daefde6d10_38 f = .opposed ↔ Opposed check_22daefde6d10_38 f :=
  opposed_iff _ _
example : probes check_22daefde6d10_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十九条（节选）　在兰村泉域水资源保护区内取用地下水、地表水的，应当按照国家规定缴纳水资源税。
条件义务
-/
def check_d37420083469_19 : Clause := .duty "在兰村泉域水资源保护区内取用地下水、地表水的" "" "按照国家规定缴纳水资源税"
theorem rule_d37420083469_19 (f : Key → Fact) :
    evaluate check_d37420083469_19 f = .opposed ↔ Opposed check_d37420083469_19 f :=
  opposed_iff _ _
example : probes check_d37420083469_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_833d1365f39a_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_833d1365f39a_9 (f : Key → Fact) :
    evaluate check_833d1365f39a_9 f = .opposed ↔ Opposed check_833d1365f39a_9 f :=
  opposed_iff _ _
example : probes check_833d1365f39a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第十七条（节选）　重点管理区域内的单位因工作需要饲养大型犬只的，应当报经县（市、区）公安机关批准。
条件义务
-/
def check_8d9d6755b5dc_17 : Clause := .duty "重点管理区域内的单位因工作需要饲养大型犬只的" "" "报经县（市、区）公安机关批准"
theorem rule_8d9d6755b5dc_17 (f : Key → Fact) :
    evaluate check_8d9d6755b5dc_17 f = .opposed ↔ Opposed check_8d9d6755b5dc_17 f :=
  opposed_iff _ _
example : probes check_8d9d6755b5dc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第二十八条（节选）　养犬人放弃饲养犬只或者因不符合条件无法办理养犬登记的，应当将犬只转让他人饲养或者交由公安机关犬只留检机构收留。
条件义务
-/
def check_8d9d6755b5dc_28 : Clause := .duty "养犬人放弃饲养犬只或者因不符合条件无法办理养犬登记的" "" "将犬只转让他人饲养或者交由公安机关犬只留检机构收留"
theorem rule_8d9d6755b5dc_28 (f : Key → Fact) :
    evaluate check_8d9d6755b5dc_28 f = .opposed ↔ Opposed check_8d9d6755b5dc_28 f :=
  opposed_iff _ _
example : probes check_8d9d6755b5dc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第二十九条（节选）　其他单位和个人发现犬只疑似感染狂犬病的，应当立即向农业农村部门报告。
条件义务
-/
def check_8d9d6755b5dc_29 : Clause := .duty "其他单位和个人发现犬只疑似感染狂犬病的" "" "立即向农业农村部门报告"
theorem rule_8d9d6755b5dc_29 (f : Key → Fact) :
    evaluate check_8d9d6755b5dc_29 f = .opposed ↔ Opposed check_8d9d6755b5dc_29 f :=
  opposed_iff _ _
example : probes check_8d9d6755b5dc_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四十八条（节选）　公安机关发现犬只未进行狂犬病等疫病免疫的，应当立即通知农业农村部门给予强制免疫。
条件义务
-/
def check_8d9d6755b5dc_48 : Clause := .duty "公安机关发现犬只未进行狂犬病等疫病免疫的" "" "立即通知农业农村部门给予强制免疫"
theorem rule_8d9d6755b5dc_48 (f : Key → Fact) :
    evaluate check_8d9d6755b5dc_48 f = .opposed ↔ Opposed check_8d9d6755b5dc_48 f :=
  opposed_iff _ _
example : probes check_8d9d6755b5dc_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十五条（节选）　已建成居住区养老机构用房未达到规划要求和标准的，市、县（市、区）人民政府应当组织配建。
条件义务
-/
def check_b05487710c02_15 : Clause := .duty "已建成居住区养老机构用房未达到规划要求和标准的" "市、县（市、区）人民政府" "组织配建"
theorem rule_b05487710c02_15 (f : Key → Fact) :
    evaluate check_b05487710c02_15 f = .opposed ↔ Opposed check_b05487710c02_15 f :=
  opposed_iff _ _
example : probes check_b05487710c02_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第五十八条（节选）　审计部门应当依法对非营利性养老机构的财务状况以及政府补助资金的使用情况和营利性养老机构的财政投入部分进行审计监督，并向社会公布审计结果。
并列义务
-/
def check_b05487710c02_58 : Clause := .both "审计部门" "依法对非营利性养老机构的财务状况以及政府补助资金的使用情况和营利性养老机构的财政投入部分进行审计监督" "向社会公布审计结果"
theorem rule_b05487710c02_58 (f : Key → Fact) :
    evaluate check_b05487710c02_58 f = .opposed ↔ Opposed check_b05487710c02_58 f :=
  opposed_iff _ _
example : probes check_b05487710c02_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第十一条（节选）　确需对乡村建设规划许可证的内容进行修改的，应当依法依规修改并按照程序审批。
条件义务
-/
def check_76cfd516c917_11 : Clause := .duty "确需对乡村建设规划许可证的内容进行修改的" "" "依法依规修改并按照程序审批"
theorem rule_76cfd516c917_11 (f : Key → Fact) :
    evaluate check_76cfd516c917_11 f = .opposed ↔ Opposed check_76cfd516c917_11 f :=
  opposed_iff _ _
example : probes check_76cfd516c917_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第十三条（节选）　未编制村庄规划的，应当以村为单位开展综合评估后按照要求实施建房。
条件义务
-/
def check_76cfd516c917_13 : Clause := .duty "未编制村庄规划的" "" "以村为单位开展综合评估后按照要求实施建房"
theorem rule_76cfd516c917_13 (f : Key → Fact) :
    evaluate check_76cfd516c917_13 f = .opposed ↔ Opposed check_76cfd516c917_13 f :=
  opposed_iff _ _
example : probes check_76cfd516c917_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十条（节选）　未经鉴定或者鉴定不合格的，不得投入使用。
条件禁止
-/
def check_76cfd516c917_40 : Clause := .ban "未经鉴定或者鉴定不合格的" "" "投入使用"
theorem rule_76cfd516c917_40 (f : Key → Fact) :
    evaluate check_76cfd516c917_40 f = .opposed ↔ Opposed check_76cfd516c917_40 f :=
  opposed_iff _ _
example : probes check_76cfd516c917_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第六条（节选）　乡（镇）人民政府、涉农街道办事处及村（居）民委员会应当为农民专业合作社的设立、发展和生产经营活动提供相应的便利和服务，并依法协助调解和处理生产经营中的矛盾纠纷。
并列义务
-/
def check_e843eefbe43f_6 : Clause := .both "乡（镇）人民政府、涉农街道办事处及村（居）民委员会" "为农民专业合作社的设立、发展和生产经营活动提供相应的便利和服务" "依法协助调解和处理生产经营中的矛盾纠纷"
theorem rule_e843eefbe43f_6 (f : Key → Fact) :
    evaluate check_e843eefbe43f_6 f = .opposed ↔ Opposed check_e843eefbe43f_6 f :=
  opposed_iff _ _
example : probes check_e843eefbe43f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三十二条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_6db6170ec30e_32 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_6db6170ec30e_32 (f : Key → Fact) :
    evaluate check_6db6170ec30e_32 f = .opposed ↔ Opposed check_6db6170ec30e_32 f :=
  opposed_iff _ _
example : probes check_6db6170ec30e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第三十三条（节选）　患者及其家属因自身原因拒绝接受已派出的救护车提供医疗急救服务的，应当支付已经发生的救护车使用费。
条件义务
-/
def check_02613bc8e383_33 : Clause := .duty "患者及其家属因自身原因拒绝接受已派出的救护车提供医疗急救服务的" "" "支付已经发生的救护车使用费"
theorem rule_02613bc8e383_33 (f : Key → Fact) :
    evaluate check_02613bc8e383_33 f = .opposed ↔ Opposed check_02613bc8e383_33 f :=
  opposed_iff _ _
example : probes check_02613bc8e383_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第七条（节选）　市、县（市、区）人民政府应当将历史文化名城保护工作纳入本级国民经济和社会发展规划，并将保护资金列入本级财政预算。
并列义务
-/
def check_0484d56bea63_7 : Clause := .both "市、县（市、区）人民政府" "将历史文化名城保护工作纳入本级国民经济和社会发展规划" "将保护资金列入本级财政预算"
theorem rule_0484d56bea63_7 (f : Key → Fact) :
    evaluate check_0484d56bea63_7 f = .opposed ↔ Opposed check_0484d56bea63_7 f :=
  opposed_iff _ _
example : probes check_0484d56bea63_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对古树名木保护管理的组织领导，并将古树名木保护纳入城乡规划管理。
并列义务
-/
def check_0b4e1c458090_5 : Clause := .both "市、县（市、区）人民政府" "加强对古树名木保护管理的组织领导" "将古树名木保护纳入城乡规划管理"
theorem rule_0b4e1c458090_5 (f : Key → Fact) :
    evaluate check_0b4e1c458090_5 f = .opposed ↔ Opposed check_0b4e1c458090_5 f :=
  opposed_iff _ _
example : probes check_0b4e1c458090_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十六条（节选）　管护责任单位、管护责任人发现古树名木生长异常的，应当及时逐级上报。
条件义务
-/
def check_0b4e1c458090_16 : Clause := .duty "管护责任单位、管护责任人发现古树名木生长异常的" "" "及时逐级上报"
theorem rule_0b4e1c458090_16 (f : Key → Fact) :
    evaluate check_0b4e1c458090_16 f = .opposed ↔ Opposed check_0b4e1c458090_16 f :=
  opposed_iff _ _
example : probes check_0b4e1c458090_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十七条（节选）　用户新装、改装内部供水管道和计量水表的，应当向城市供水企业提出申请。
条件义务
-/
def check_ab59f7882512_17 : Clause := .duty "用户新装、改装内部供水管道和计量水表的" "" "向城市供水企业提出申请"
theorem rule_ab59f7882512_17 (f : Key → Fact) :
    evaluate check_ab59f7882512_17 f = .opposed ↔ Opposed check_ab59f7882512_17 f :=
  opposed_iff _ _
example : probes check_ab59f7882512_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第十四条（节选）　新建、改建、扩建建筑的地下管线与热网管道交叉、相邻、并行涉及热网管道安全的，相关管线单位应当协商解决。
条件义务
-/
def check_0d7fe684ef23_14 : Clause := .duty "新建、改建、扩建建筑的地下管线与热网管道交叉、相邻、并行涉及热网管道安全的" "相关管线单位" "协商解决"
theorem rule_0d7fe684ef23_14 (f : Key → Fact) :
    evaluate check_0d7fe684ef23_14 f = .opposed ↔ Opposed check_0d7fe684ef23_14 f :=
  opposed_iff _ _
example : probes check_0d7fe684ef23_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第二十八条（节选）　已经安装分户用热计量装置的，应当实行计量收费。
条件义务
-/
def check_0d7fe684ef23_28 : Clause := .duty "已经安装分户用热计量装置的" "" "实行计量收费"
theorem rule_0d7fe684ef23_28 (f : Key → Fact) :
    evaluate check_0d7fe684ef23_28 f = .opposed ↔ Opposed check_0d7fe684ef23_28 f :=
  opposed_iff _ _
example : probes check_0d7fe684ef23_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十六条（节选）　对暂时不能实施建设的，应当按照规划设计预留地下管线位置。
条件义务
-/
def check_95e8e9156565_16 : Clause := .duty "对暂时不能实施建设的" "" "按照规划设计预留地下管线位置"
theorem rule_95e8e9156565_16 (f : Key → Fact) :
    evaluate check_95e8e9156565_16 f = .opposed ↔ Opposed check_95e8e9156565_16 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十七条（节选）　需要占用或者挖掘城市道路的，地下管线建设单位应当依照有关规定办理城市道路占用、挖掘手续。
条件义务
-/
def check_95e8e9156565_17 : Clause := .duty "需要占用或者挖掘城市道路的" "地下管线建设单位" "依照有关规定办理城市道路占用、挖掘手续"
theorem rule_95e8e9156565_17 (f : Key → Fact) :
    evaluate check_95e8e9156565_17 f = .opposed ↔ Opposed check_95e8e9156565_17 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三十四条（节选）　管位变化或者管线迁移导致管线废弃的，管线产权单位应当向市城乡建设档案管理机构提供管线废弃相关资料。
条件义务
-/
def check_95e8e9156565_34 : Clause := .duty "管位变化或者管线迁移导致管线废弃的" "管线产权单位" "向市城乡建设档案管理机构提供管线废弃相关资料"
theorem rule_95e8e9156565_34 (f : Key → Fact) :
    evaluate check_95e8e9156565_34 f = .opposed ↔ Opposed check_95e8e9156565_34 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十六条（节选）　地下管网相关信息用于国家机关决策和社会公益性事业的，市城乡建设档案管理机构应当无偿提供。
条件义务
-/
def check_95e8e9156565_56 : Clause := .duty "地下管网相关信息用于国家机关决策和社会公益性事业的" "市城乡建设档案管理机构" "无偿提供"
theorem rule_95e8e9156565_56 (f : Key → Fact) :
    evaluate check_95e8e9156565_56 f = .opposed ↔ Opposed check_95e8e9156565_56 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第八条（节选）　确需修改的，应当报原审批机关批准。
条件义务
-/
def check_67c417e9b154_8 : Clause := .duty "确需修改的" "" "报原审批机关批准"
theorem rule_67c417e9b154_8 (f : Key → Fact) :
    evaluate check_67c417e9b154_8 f = .opposed ↔ Opposed check_67c417e9b154_8 f :=
  opposed_iff _ _
example : probes check_67c417e9b154_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第九条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_51625aff058f_9 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_51625aff058f_9 (f : Key → Fact) :
    evaluate check_51625aff058f_9 f = .opposed ↔ Opposed check_51625aff058f_9 f :=
  opposed_iff _ _
example : probes check_51625aff058f_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十四条（节选）　在城市桥梁安全保护范围内从事施工作业的，应当事先征得城市桥梁行政主管部门同意。
条件义务
-/
def check_51625aff058f_24 : Clause := .duty "在城市桥梁安全保护范围内从事施工作业的" "" "事先征得城市桥梁行政主管部门同意"
theorem rule_51625aff058f_24 (f : Key → Fact) :
    evaluate check_51625aff058f_24 f = .opposed ↔ Opposed check_51625aff058f_24 f :=
  opposed_iff _ _
example : probes check_51625aff058f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第十一条（节选）　确需改变的，应当报原批准机关审批。
条件义务
-/
def check_c2ddfae5d921_11 : Clause := .duty "确需改变的" "" "报原批准机关审批"
theorem rule_c2ddfae5d921_11 (f : Key → Fact) :
    evaluate check_c2ddfae5d921_11 f = .opposed ↔ Opposed check_c2ddfae5d921_11 f :=
  opposed_iff _ _
example : probes check_c2ddfae5d921_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第十六条（节选）　对达不到绿化用地标准的，不得批准。
条件禁止
-/
def check_c2ddfae5d921_16 : Clause := .ban "对达不到绿化用地标准的" "" "批准"
theorem rule_c2ddfae5d921_16 (f : Key → Fact) :
    evaluate check_c2ddfae5d921_16 f = .opposed ↔ Opposed check_c2ddfae5d921_16 f :=
  opposed_iff _ _
example : probes check_c2ddfae5d921_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二十三条（节选）　城市绿化工程建设单位应当督促勘察、设计、施工、监理等单位履行法定责任和义务，并建立各方责任主体质量责任信息档案。
并列义务
-/
def check_c2ddfae5d921_23 : Clause := .both "城市绿化工程建设单位" "督促勘察、设计、施工、监理等单位履行法定责任和义务" "建立各方责任主体质量责任信息档案"
theorem rule_c2ddfae5d921_23 (f : Key → Fact) :
    evaluate check_c2ddfae5d921_23 f = .opposed ↔ Opposed check_c2ddfae5d921_23 f :=
  opposed_iff _ _
example : probes check_c2ddfae5d921_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第四十三条（节选）　因交通、生产等事故损坏城市树木花草和绿化设施的，事故责任人应当依法承担赔偿责任。
条件义务
-/
def check_c2ddfae5d921_43 : Clause := .duty "因交通、生产等事故损坏城市树木花草和绿化设施的" "事故责任人" "依法承担赔偿责任"
theorem rule_c2ddfae5d921_43 (f : Key → Fact) :
    evaluate check_c2ddfae5d921_43 f = .opposed ↔ Opposed check_c2ddfae5d921_43 f :=
  opposed_iff _ _
example : probes check_c2ddfae5d921_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第十六条（节选）　需向其他单位和个人临时转供水的，应当经城市节约用水主管部门批准。
条件义务
-/
def check_eb9b05a7743c_16 : Clause := .duty "需向其他单位和个人临时转供水的" "" "经城市节约用水主管部门批准"
theorem rule_eb9b05a7743c_16 (f : Key → Fact) :
    evaluate check_eb9b05a7743c_16 f = .opposed ↔ Opposed check_eb9b05a7743c_16 f :=
  opposed_iff _ _
example : probes check_eb9b05a7743c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第十七条（节选）　确需改变供、用水性质的，应当经城市节约用水主管部门批准。
条件义务
-/
def check_eb9b05a7743c_17 : Clause := .duty "确需改变供、用水性质的" "" "经城市节约用水主管部门批准"
theorem rule_eb9b05a7743c_17 (f : Key → Fact) :
    evaluate check_eb9b05a7743c_17 f = .opposed ↔ Opposed check_eb9b05a7743c_17 f :=
  opposed_iff _ _
example : probes check_eb9b05a7743c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三十六条（节选）　建设工程规划许可证核发后十二个月内建设工程未完工的，应当向规划主管部门申请办理延期手续。
条件义务
-/
def check_177735afc76c_36 : Clause := .duty "建设工程规划许可证核发后十二个月内建设工程未完工的" "" "向规划主管部门申请办理延期手续"
theorem rule_177735afc76c_36 (f : Key → Fact) :
    evaluate check_177735afc76c_36 f = .opposed ↔ Opposed check_177735afc76c_36 f :=
  opposed_iff _ _
example : probes check_177735afc76c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第十条（节选）　验收不合格的，建设单位应当在规定期限内改正。
条件义务
-/
def check_4875b17260ec_10 : Clause := .duty "验收不合格的" "建设单位" "在规定期限内改正"
theorem rule_4875b17260ec_10 (f : Key → Fact) :
    evaluate check_4875b17260ec_10 f = .opposed ↔ Opposed check_4875b17260ec_10 f :=
  opposed_iff _ _
example : probes check_4875b17260ec_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第十八条（节选）　需要变动挖掘地段和延长施工时间的，应当提前办理变更审批手续。
条件义务
-/
def check_4875b17260ec_18 : Clause := .duty "需要变动挖掘地段和延长施工时间的" "" "提前办理变更审批手续"
theorem rule_4875b17260ec_18 (f : Key → Fact) :
    evaluate check_4875b17260ec_18 f = .opposed ↔ Opposed check_4875b17260ec_18 f :=
  opposed_iff _ _
example : probes check_4875b17260ec_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第十九条（节选）　影响交通的，应当同时报告市公安交通管理部门。
条件义务
-/
def check_4875b17260ec_19 : Clause := .duty "影响交通的" "" "同时报告市公安交通管理部门"
theorem rule_4875b17260ec_19 (f : Key → Fact) :
    evaluate check_4875b17260ec_19 f = .opposed ↔ Opposed check_4875b17260ec_19 f :=
  opposed_iff _ _
example : probes check_4875b17260ec_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十条（节选）　挖掘沥青混凝土路面或者水泥混凝土路面的，应当使用路面切割机械切割沟槽边线。
条件义务
-/
def check_4875b17260ec_20 : Clause := .duty "挖掘沥青混凝土路面或者水泥混凝土路面的" "" "使用路面切割机械切割沟槽边线"
theorem rule_4875b17260ec_20 (f : Key → Fact) :
    evaluate check_4875b17260ec_20 f = .opposed ↔ Opposed check_4875b17260ec_20 f :=
  opposed_iff _ _
example : probes check_4875b17260ec_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十二条（节选）　占用城市道路期满后仍需继续占用的，应当重新办理审批手续。
条件义务
-/
def check_4875b17260ec_22 : Clause := .duty "占用城市道路期满后仍需继续占用的" "" "重新办理审批手续"
theorem rule_4875b17260ec_22 (f : Key → Fact) :
    evaluate check_4875b17260ec_22 f = .opposed ↔ Opposed check_4875b17260ec_22 f :=
  opposed_iff _ _
example : probes check_4875b17260ec_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十九条（节选）　未安装的，不得开工建设。
条件禁止
-/
def check_a835eea91058_19 : Clause := .ban "未安装的" "" "开工建设"
theorem rule_a835eea91058_19 (f : Key → Fact) :
    evaluate check_a835eea91058_19 f = .opposed ↔ Opposed check_a835eea91058_19 f :=
  opposed_iff _ _
example : probes check_a835eea91058_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立健全学校安全风险防控协调机制，并将学校安全工作作为教育督导的重要内容。
并列义务
-/
def check_be0e44880a10_10 : Clause := .both "市、县（市、区）人民政府" "建立健全学校安全风险防控协调机制" "将学校安全工作作为教育督导的重要内容"
theorem rule_be0e44880a10_10 (f : Key → Fact) :
    evaluate check_be0e44880a10_10 f = .opposed ↔ Opposed check_be0e44880a10_10 f :=
  opposed_iff _ _
example : probes check_be0e44880a10_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十五条（节选）　有条件的，应当合理设置临时接送学生车辆的停车点。
条件义务
-/
def check_be0e44880a10_15 : Clause := .duty "有条件的" "" "合理设置临时接送学生车辆的停车点"
theorem rule_be0e44880a10_15 (f : Key → Fact) :
    evaluate check_be0e44880a10_15 f = .opposed ↔ Opposed check_be0e44880a10_15 f :=
  opposed_iff _ _
example : probes check_be0e44880a10_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十七条（节选）　学校或者学校主管部门发现学校周边区域存在危害学生人身、财产安全的情形或者重大安全隐患的，应当采取有效的预防措施并及时向有关部门和机构报告。
条件义务
-/
def check_be0e44880a10_17 : Clause := .duty "学校或者学校主管部门发现学校周边区域存在危害学生人身、财产安全的情形或者重大安全隐患的" "" "采取有效的预防措施并及时向有关部门和机构报告"
theorem rule_be0e44880a10_17 (f : Key → Fact) :
    evaluate check_be0e44880a10_17 f = .opposed ↔ Opposed check_be0e44880a10_17 f :=
  opposed_iff _ _
example : probes check_be0e44880a10_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第四十五条（节选）　学校安全事故符合启动安全事故应急预案条件的，市、县（市、区）人民政府及其有关部门应当按照规定立即启动相应级别的应急预案。
条件义务
-/
def check_be0e44880a10_45 : Clause := .duty "学校安全事故符合启动安全事故应急预案条件的" "市、县（市、区）人民政府及其有关部门" "按照规定立即启动相应级别的应急预案"
theorem rule_be0e44880a10_45 (f : Key → Fact) :
    evaluate check_be0e44880a10_45 f = .opposed ↔ Opposed check_be0e44880a10_45 f :=
  opposed_iff _ _
example : probes check_be0e44880a10_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第十条（节选）　客运出租汽车驾驶员在拾金不昧、救死扶伤、见义勇为等方面事迹突出的，市、县（市）交通运输行政主管部门应当给予表彰、奖励。
条件义务
-/
def check_3d90e3285a65_10 : Clause := .duty "客运出租汽车驾驶员在拾金不昧、救死扶伤、见义勇为等方面事迹突出的" "市、县（市）交通运输行政主管部门" "给予表彰、奖励"
theorem rule_3d90e3285a65_10 (f : Key → Fact) :
    evaluate check_3d90e3285a65_10 f = .opposed ↔ Opposed check_3d90e3285a65_10 f :=
  opposed_iff _ _
example : probes check_3d90e3285a65_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第十八条（节选）　未取得客运出租汽车经营资格的，不得从事客运出租经营。
条件禁止
-/
def check_3d90e3285a65_18 : Clause := .ban "未取得客运出租汽车经营资格的" "" "从事客运出租经营"
theorem rule_3d90e3285a65_18 (f : Key → Fact) :
    evaluate check_3d90e3285a65_18 f = .opposed ↔ Opposed check_3d90e3285a65_18 f :=
  opposed_iff _ _
example : probes check_3d90e3285a65_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第十八条（节选）　景区内原有的建筑物、构筑物不符合景区规划要求的，应当采取措施限期改正。
条件义务
-/
def check_bf479d4cf2c6_18 : Clause := .duty "景区内原有的建筑物、构筑物不符合景区规划要求的" "" "采取措施限期改正"
theorem rule_bf479d4cf2c6_18 (f : Key → Fact) :
    evaluate check_bf479d4cf2c6_18 f = .opposed ↔ Opposed check_bf479d4cf2c6_18 f :=
  opposed_iff _ _
example : probes check_bf479d4cf2c6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十五条（节选）　因教学、科研以及其他特殊需要饲养的，应当经市容环境卫生主管部门批准并实行圈养。
条件义务
-/
def check_978e1ca95937_35 : Clause := .duty "因教学、科研以及其他特殊需要饲养的" "" "经市容环境卫生主管部门批准并实行圈养"
theorem rule_978e1ca95937_35 (f : Key → Fact) :
    evaluate check_978e1ca95937_35 f = .opposed ↔ Opposed check_978e1ca95937_35 f :=
  opposed_iff _ _
example : probes check_978e1ca95937_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十五条（节选）　赡养人与老年人分开居住的，应当经常看望或者问候老年人。
条件义务
-/
def check_d817394c7037_15 : Clause := .duty "赡养人与老年人分开居住的" "" "经常看望或者问候老年人"
theorem rule_d817394c7037_15 (f : Key → Fact) :
    evaluate check_d817394c7037_15 f = .opposed ↔ Opposed check_d817394c7037_15 f :=
  opposed_iff _ _
example : probes check_d817394c7037_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第二十条（节选）　在晋祠泉域水资源保护区内取用地下水、地表水的，应当按照国家规定缴纳水资源税。
条件义务
-/
def check_5289593fbb88_20 : Clause := .duty "在晋祠泉域水资源保护区内取用地下水、地表水的" "" "按照国家规定缴纳水资源税"
theorem rule_5289593fbb88_20 (f : Key → Fact) :
    evaluate check_5289593fbb88_20 f = .opposed ↔ Opposed check_5289593fbb88_20 f :=
  opposed_iff _ _
example : probes check_5289593fbb88_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十四条（节选）　教育部门应当将晋阳历史文化知识编入中小学生乡土教材，并将晋阳古城遗址列为爱国主义教育基地。
并列义务
-/
def check_ce1786100d58_24 : Clause := .both "教育部门" "将晋阳历史文化知识编入中小学生乡土教材" "将晋阳古城遗址列为爱国主义教育基地"
theorem rule_ce1786100d58_24 (f : Key → Fact) :
    evaluate check_ce1786100d58_24 f = .opposed ↔ Opposed check_ce1786100d58_24 f :=
  opposed_iff _ _
example : probes check_ce1786100d58_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十七条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_6ba9e0822b7a_17 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_6ba9e0822b7a_17 (f : Key → Fact) :
    evaluate check_6ba9e0822b7a_17 f = .opposed ↔ Opposed check_6ba9e0822b7a_17 f :=
  opposed_iff _ _
example : probes check_6ba9e0822b7a_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十八条（节选）　森林防火区内驻地企事业单位应当接受当地林业主管部门和乡镇人民政府对森林防火的监督管理，并承担其驻地周边的森林防火责任。
并列义务
-/
def check_79e935a19015_18 : Clause := .both "森林防火区内驻地企事业单位" "接受当地林业主管部门和乡镇人民政府对森林防火的监督管理" "承担其驻地周边的森林防火责任"
theorem rule_79e935a19015_18 (f : Key → Fact) :
    evaluate check_79e935a19015_18 f = .opposed ↔ Opposed check_79e935a19015_18 f :=
  opposed_iff _ _
example : probes check_79e935a19015_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十九条（节选）　在森林防火区成片造林的，应当同时配套建设森林防火基础设施。
条件义务
-/
def check_79e935a19015_19 : Clause := .duty "在森林防火区成片造林的" "" "同时配套建设森林防火基础设施"
theorem rule_79e935a19015_19 (f : Key → Fact) :
    evaluate check_79e935a19015_19 f = .opposed ↔ Opposed check_79e935a19015_19 f :=
  opposed_iff _ _
example : probes check_79e935a19015_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将森林防火基础设施建设纳入国民经济和社会发展规划，并将森林防火经费列入同级财政预算。
并列义务
-/
def check_79e935a19015_29 : Clause := .both "市、县（市、区）人民政府" "将森林防火基础设施建设纳入国民经济和社会发展规划" "将森林防火经费列入同级财政预算"
theorem rule_79e935a19015_29 (f : Key → Fact) :
    evaluate check_79e935a19015_29 f = .opposed ↔ Opposed check_79e935a19015_29 f :=
  opposed_iff _ _
example : probes check_79e935a19015_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十三条（节选）　县（市、区）人民政府及森林、林木、林地经营单位应当配备专职、兼职护林员，并报所在地县（市、区）人民政府森林防火指挥机构备案。
并列义务
-/
def check_79e935a19015_33 : Clause := .both "县（市、区）人民政府及森林、林木、林地经营单位" "配备专职、兼职护林员" "报所在地县（市、区）人民政府森林防火指挥机构备案"
theorem rule_79e935a19015_33 (f : Key → Fact) :
    evaluate check_79e935a19015_33 f = .opposed ↔ Opposed check_79e935a19015_33 f :=
  opposed_iff _ _
example : probes check_79e935a19015_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第六条（节选）　市、县（市、区）人民政府应当将残疾人综合服务设施建设纳入城乡公益性建设项目，并在立项、规划、资金、土地征收、城市基础设施配套费、税费减免等方面依法给予支持。
并列义务
-/
def check_5adcd3d18e69_6 : Clause := .both "市、县（市、区）人民政府" "将残疾人综合服务设施建设纳入城乡公益性建设项目" "在立项、规划、资金、土地征收、城市基础设施配套费、税费减免等方面依法给予支持"
theorem rule_5adcd3d18e69_6 (f : Key → Fact) :
    evaluate check_5adcd3d18e69_6 f = .opposed ↔ Opposed check_5adcd3d18e69_6 f :=
  opposed_iff _ _
example : probes check_5adcd3d18e69_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十五条（节选）　残疾人康复机构应当具备相应的场地、设施、设备和专业人员，并按照技术规范开展康复服务。
并列义务
-/
def check_5adcd3d18e69_15 : Clause := .both "残疾人康复机构" "具备相应的场地、设施、设备和专业人员" "按照技术规范开展康复服务"
theorem rule_5adcd3d18e69_15 (f : Key → Fact) :
    evaluate check_5adcd3d18e69_15 f = .opposed ↔ Opposed check_5adcd3d18e69_15 f :=
  opposed_iff _ _
example : probes check_5adcd3d18e69_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十八条（节选）　普通幼儿教育单位应当接收能适应其生活、学习的残疾幼儿入园，并在相关费用上予以优惠。
并列义务
-/
def check_5adcd3d18e69_18 : Clause := .both "普通幼儿教育单位" "接收能适应其生活、学习的残疾幼儿入园" "在相关费用上予以优惠"
theorem rule_5adcd3d18e69_18 (f : Key → Fact) :
    evaluate check_5adcd3d18e69_18 f = .opposed ↔ Opposed check_5adcd3d18e69_18 f :=
  opposed_iff _ _
example : probes check_5adcd3d18e69_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当支持和鼓励社会力量兴办集中安置残疾人就业的社会福利企业、残疾人工（农）疗机构、按摩机构和辅助性工场等，并在生产、经营、技术、资金、场地等方面给予扶持。
并列义务
-/
def check_5adcd3d18e69_25 : Clause := .both "市、县（市、区）人民政府及其有关部门" "支持和鼓励社会力量兴办集中安置残疾人就业的社会福利企业、残疾人工（农）疗机构、按摩机构和辅助性工场等" "在生产、经营、技术、资金、场地等方面给予扶持"
theorem rule_5adcd3d18e69_25 (f : Key → Fact) :
    evaluate check_5adcd3d18e69_25 f = .opposed ↔ Opposed check_5adcd3d18e69_25 f :=
  opposed_iff _ _
example : probes check_5adcd3d18e69_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十九条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位应当按照不低于本单位在职职工总数百分之一点五的比例安置残疾人就业，并安排适宜的工种和岗位。
并列义务
-/
def check_5adcd3d18e69_29 : Clause := .both "国家机关、社会团体、企业事业单位、民办非企业单位" "按照不低于本单位在职职工总数百分之一点五的比例安置残疾人就业" "安排适宜的工种和岗位"
theorem rule_5adcd3d18e69_29 (f : Key → Fact) :
    evaluate check_5adcd3d18e69_29 f = .opposed ↔ Opposed check_5adcd3d18e69_29 f :=
  opposed_iff _ _
example : probes check_5adcd3d18e69_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十五条（节选）　体育场（馆）、广场等公共场所对举办残疾人体育训练、比赛和文艺演出等活动的，应当减免使用费。
条件义务
-/
def check_5adcd3d18e69_35 : Clause := .duty "体育场（馆）、广场等公共场所对举办残疾人体育训练、比赛和文艺演出等活动的" "" "减免使用费"
theorem rule_5adcd3d18e69_35 (f : Key → Fact) :
    evaluate check_5adcd3d18e69_35 f = .opposed ↔ Opposed check_5adcd3d18e69_35 f :=
  opposed_iff _ _
example : probes check_5adcd3d18e69_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第五十条（节选）　公共服务场所涉及医疗健康、社会保障、金融业务、生活缴费等服务事项的，应当保留现场指导、人工办理等传统服务方式。
条件义务
-/
def check_5adcd3d18e69_50 : Clause := .duty "公共服务场所涉及医疗健康、社会保障、金融业务、生活缴费等服务事项的" "" "保留现场指导、人工办理等传统服务方式"
theorem rule_5adcd3d18e69_50 (f : Key → Fact) :
    evaluate check_5adcd3d18e69_50 f = .opposed ↔ Opposed check_5adcd3d18e69_50 f :=
  opposed_iff _ _
example : probes check_5adcd3d18e69_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第二十八条（节选）　法律援助机构应当及时查明事实，并作出是否继续提供法律援助的决定。
并列义务
-/
def check_7b021c09fea8_28 : Clause := .both "法律援助机构" "及时查明事实" "作出是否继续提供法律援助的决定"
theorem rule_7b021c09fea8_28 (f : Key → Fact) :
    evaluate check_7b021c09fea8_28 f = .opposed ↔ Opposed check_7b021c09fea8_28 f :=
  opposed_iff _ _
example : probes check_7b021c09fea8_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第二十条（节选）　原登记信息发生变化的，应当一并更新。
条件义务
-/
def check_66864027d765_20 : Clause := .duty "原登记信息发生变化的" "" "一并更新"
theorem rule_66864027d765_20 (f : Key → Fact) :
    evaluate check_66864027d765_20 f = .opposed ↔ Opposed check_66864027d765_20 f :=
  opposed_iff _ _
example : probes check_66864027d765_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第十一条（节选）　因规划、地质等特殊原因确需调整的，应当保证项目所在地排水分区雨水年径流总量控制率不变。
条件义务
-/
def check_1364724a2e98_11 : Clause := .duty "因规划、地质等特殊原因确需调整的" "" "保证项目所在地排水分区雨水年径流总量控制率不变"
theorem rule_1364724a2e98_11 (f : Key → Fact) :
    evaluate check_1364724a2e98_11 f = .opposed ↔ Opposed check_1364724a2e98_11 f :=
  opposed_iff _ _
example : probes check_1364724a2e98_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第十六条（节选）　住房和城乡建设部门应当参加老旧城区海绵城市建设项目的竣工验收，并出具意见。
并列义务
-/
def check_1364724a2e98_16 : Clause := .both "住房和城乡建设部门" "参加老旧城区海绵城市建设项目的竣工验收" "出具意见"
theorem rule_1364724a2e98_16 (f : Key → Fact) :
    evaluate check_1364724a2e98_16 f = .opposed ↔ Opposed check_1364724a2e98_16 f :=
  opposed_iff _ _
example : probes check_1364724a2e98_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十条（节选）　双方续约的，应当重新签订物业服务合同。
条件义务
-/
def check_a9475638fdb3_30 : Clause := .duty "双方续约的" "" "重新签订物业服务合同"
theorem rule_a9475638fdb3_30 (f : Key → Fact) :
    evaluate check_a9475638fdb3_30 f = .opposed ↔ Opposed check_a9475638fdb3_30 f :=
  opposed_iff _ _
example : probes check_a9475638fdb3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立和完善生活垃圾分类管理的考核制度，并将考评结果纳入政府绩效考核体系。
并列义务
-/
def check_785c70d9d9af_34 : Clause := .both "市、县（市、区）人民政府" "建立和完善生活垃圾分类管理的考核制度" "将考评结果纳入政府绩效考核体系"
theorem rule_785c70d9d9af_34 (f : Key → Fact) :
    evaluate check_785c70d9d9af_34 f = .opposed ↔ Opposed check_785c70d9d9af_34 f :=
  opposed_iff _ _
example : probes check_785c70d9d9af_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第十七条（节选）　电动自行车行驶证、号牌灭失、丢失、损毁的，车辆所有人应当向公安机关交通管理部门申请补领或者换领。
条件义务
-/
def check_034014c7c57e_17 : Clause := .duty "电动自行车行驶证、号牌灭失、丢失、损毁的" "车辆所有人" "向公安机关交通管理部门申请补领或者换领"
theorem rule_034014c7c57e_17 (f : Key → Fact) :
    evaluate check_034014c7c57e_17 f = .opposed ↔ Opposed check_034014c7c57e_17 f :=
  opposed_iff _ _
example : probes check_034014c7c57e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第二十六条（节选）　因抢救伤员需变动现场的，应当标明位置。
条件义务
-/
def check_034014c7c57e_26 : Clause := .duty "因抢救伤员需变动现场的" "" "标明位置"
theorem rule_034014c7c57e_26 (f : Key → Fact) :
    evaluate check_034014c7c57e_26 f = .opposed ↔ Opposed check_034014c7c57e_26 f :=
  opposed_iff _ _
example : probes check_034014c7c57e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第四十四条（节选）　紧急情况下需要采取紧急处置措施的，应当随后补发特种设备安全监察指令。
条件义务
-/
def check_efcbc5125ba5_44 : Clause := .duty "紧急情况下需要采取紧急处置措施的" "" "随后补发特种设备安全监察指令"
theorem rule_efcbc5125ba5_44 (f : Key → Fact) :
    evaluate check_efcbc5125ba5_44 f = .opposed ↔ Opposed check_efcbc5125ba5_44 f :=
  opposed_iff _ _
example : probes check_efcbc5125ba5_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第四条（节选）　市、县（市、区）人民政府应当将科技资源开放共享工作纳入科技发展规划和计划，并列入年度工作目标责任制。
并列义务
-/
def check_1e83094b3ac4_4 : Clause := .both "市、县（市、区）人民政府" "将科技资源开放共享工作纳入科技发展规划和计划" "列入年度工作目标责任制"
theorem rule_1e83094b3ac4_4 (f : Key → Fact) :
    evaluate check_1e83094b3ac4_4 f = .opposed ↔ Opposed check_1e83094b3ac4_4 f :=
  opposed_iff _ _
example : probes check_1e83094b3ac4_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第十三条（节选）　以市或者县（市、区）财政性资金全额或者部分出资新购大型科学仪器设备或者新建研究试验基地的，科技、财政等相关部门应当组织有关专家就其必要性进行评价。
条件义务
-/
def check_1e83094b3ac4_13 : Clause := .duty "以市或者县（市、区）财政性资金全额或者部分出资新购大型科学仪器设备或者新建研究试验基地的" "科技、财政等相关部门" "组织有关专家就其必要性进行评价"
theorem rule_1e83094b3ac4_13 (f : Key → Fact) :
    evaluate check_1e83094b3ac4_13 f = .opposed ↔ Opposed check_1e83094b3ac4_13 f :=
  opposed_iff _ _
example : probes check_1e83094b3ac4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当由主任会议向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ed9f88aacf0d_33 : Clause := .duty "不列入常务委员会会议议程的" "" "由主任会议向常务委员会会议报告或者向提案人说明"
theorem rule_ed9f88aacf0d_33 (f : Key → Fact) :
    evaluate check_ed9f88aacf0d_33 f = .opposed ↔ Opposed check_ed9f88aacf0d_33 f :=
  opposed_iff _ _
example : probes check_ed9f88aacf0d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十八条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_ed9f88aacf0d_38 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_ed9f88aacf0d_38 (f : Key → Fact) :
    evaluate check_ed9f88aacf0d_38 f = .opposed ↔ Opposed check_ed9f88aacf0d_38 f :=
  opposed_iff _ _
example : probes check_ed9f88aacf0d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七十条（节选）　市人民政府未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_ed9f88aacf0d_70 : Clause := .duty "市人民政府未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_ed9f88aacf0d_70 (f : Key → Fact) :
    evaluate check_ed9f88aacf0d_70 f = .opposed ↔ Opposed check_ed9f88aacf0d_70 f :=
  opposed_iff _ _
example : probes check_ed9f88aacf0d_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十八条（节选）　承担终身教育职能的各类机构应当对学习者的注册入学、学习时间、课程和成绩等进行登记，并根据学习者的需求提供书面证明。
并列义务
-/
def check_13ee6d05dd8e_28 : Clause := .both "承担终身教育职能的各类机构" "对学习者的注册入学、学习时间、课程和成绩等进行登记" "根据学习者的需求提供书面证明"
theorem rule_13ee6d05dd8e_28 (f : Key → Fact) :
    evaluate check_13ee6d05dd8e_28 f = .opposed ↔ Opposed check_13ee6d05dd8e_28 f :=
  opposed_iff _ _
example : probes check_13ee6d05dd8e_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将终身教育与学习型社会建设工作纳入年度工作目标责任制，并定期进行考核。
并列义务
-/
def check_13ee6d05dd8e_29 : Clause := .both "市、县（市、区）人民政府" "将终身教育与学习型社会建设工作纳入年度工作目标责任制" "定期进行考核"
theorem rule_13ee6d05dd8e_29 (f : Key → Fact) :
    evaluate check_13ee6d05dd8e_29 f = .opposed ↔ Opposed check_13ee6d05dd8e_29 f :=
  opposed_iff _ _
example : probes check_13ee6d05dd8e_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第三十条（节选）　市、县（市、区）人民政府教育行政部门应当组织对本辖区内开展终身教育与学习型社会建设工作情况进行监督检查，并定期评估通报情况。
并列义务
-/
def check_13ee6d05dd8e_30 : Clause := .both "市、县（市、区）人民政府教育行政部门" "组织对本辖区内开展终身教育与学习型社会建设工作情况进行监督检查" "定期评估通报情况"
theorem rule_13ee6d05dd8e_30 (f : Key → Fact) :
    evaluate check_13ee6d05dd8e_30 f = .opposed ↔ Opposed check_13ee6d05dd8e_30 f :=
  opposed_iff _ _
example : probes check_13ee6d05dd8e_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十八条（节选）　聘用老年人从事生产活动的，不得安排有毒、有害、高空、井下、高温、低温、重体力以及其他不适宜老年人的工作。
条件禁止
-/
def check_8a3ff8ccc4bd_28 : Clause := .ban "聘用老年人从事生产活动的" "" "安排有毒、有害、高空、井下、高温、低温、重体力以及其他不适宜老年人的工作"
theorem rule_8a3ff8ccc4bd_28 (f : Key → Fact) :
    evaluate check_8a3ff8ccc4bd_28 f = .opposed ↔ Opposed check_8a3ff8ccc4bd_28 f :=
  opposed_iff _ _
example : probes check_8a3ff8ccc4bd_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十四条（节选）　老年人投诉有困难的，有关部门和单位应当派人员上门调查处理。
条件义务
-/
def check_8a3ff8ccc4bd_34 : Clause := .duty "老年人投诉有困难的" "有关部门和单位" "派人员上门调查处理"
theorem rule_8a3ff8ccc4bd_34 (f : Key → Fact) :
    evaluate check_8a3ff8ccc4bd_34 f = .opposed ↔ Opposed check_8a3ff8ccc4bd_34 f :=
  opposed_iff _ _
example : probes check_8a3ff8ccc4bd_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第二十六条（节选）　医疗卫生机构增设性病诊疗科目的，应当向卫生计生行政部门提出书面申请。
条件义务
-/
def check_dad72953b103_26 : Clause := .duty "医疗卫生机构增设性病诊疗科目的" "" "向卫生计生行政部门提出书面申请"
theorem rule_dad72953b103_26 (f : Key → Fact) :
    evaluate check_dad72953b103_26 f = .opposed ↔ Opposed check_dad72953b103_26 f :=
  opposed_iff _ _
example : probes check_dad72953b103_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十二条（节选）　供电企业确需对交通安全设施采取停电措施的，应当及时通知公安机关交通管理部门。
条件义务
-/
def check_58a46af76686_22 : Clause := .duty "供电企业确需对交通安全设施采取停电措施的" "" "及时通知公安机关交通管理部门"
theorem rule_58a46af76686_22 (f : Key → Fact) :
    evaluate check_58a46af76686_22 f = .opposed ↔ Opposed check_58a46af76686_22 f :=
  opposed_iff _ _
example : probes check_58a46af76686_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十条（节选）　有证据证明车辆驾驶人有引发交通事故的违法行为的，应当承担相应责任。
条件义务
-/
def check_58a46af76686_50 : Clause := .duty "有证据证明车辆驾驶人有引发交通事故的违法行为的" "" "承担相应责任"
theorem rule_58a46af76686_50 (f : Key → Fact) :
    evaluate check_58a46af76686_50 f = .opposed ↔ Opposed check_58a46af76686_50 f :=
  opposed_iff _ _
example : probes check_58a46af76686_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第七条（节选）　市、县（市、区）人民政府应当组织气象主管机构及有关部门制定本行政区域内的雷电灾害应急预案，并向社会公布。
并列义务
-/
def check_16545f4b3045_7 : Clause := .both "市、县（市、区）人民政府" "组织气象主管机构及有关部门制定本行政区域内的雷电灾害应急预案" "向社会公布"
theorem rule_16545f4b3045_7 (f : Key → Fact) :
    evaluate check_16545f4b3045_7 f = .opposed ↔ Opposed check_16545f4b3045_7 f :=
  opposed_iff _ _
example : probes check_16545f4b3045_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
