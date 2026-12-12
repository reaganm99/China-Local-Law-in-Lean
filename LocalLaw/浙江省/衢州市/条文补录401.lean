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

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第六条（节选）　市人民政府和柯城区、衢江区人民政府应当将信安湖保护工作纳入国民经济和社会发展规划，并定期向本级人民代表大会常务委员会报告信安湖保护工作情况。
并列义务
-/
def check_13b9d075f0b8_6 : Clause := .both "市人民政府和柯城区、衢江区人民政府" "将信安湖保护工作纳入国民经济和社会发展规划" "定期向本级人民代表大会常务委员会报告信安湖保护工作情况"
theorem rule_13b9d075f0b8_6 (f : Key → Fact) :
    evaluate check_13b9d075f0b8_6 f = .opposed ↔ Opposed check_13b9d075f0b8_6 f :=
  opposed_iff _ _
example : probes check_13b9d075f0b8_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第十三条（节选）　信安湖发生水质严重恶化等紧急情况的，生态环境主管部门和水行政主管部门应当依法采取相应措施并及时报告本级人民政府。
条件义务
-/
def check_13b9d075f0b8_13 : Clause := .duty "信安湖发生水质严重恶化等紧急情况的" "生态环境主管部门和水行政主管部门" "依法采取相应措施并及时报告本级人民政府"
theorem rule_13b9d075f0b8_13 (f : Key → Fact) :
    evaluate check_13b9d075f0b8_13 f = .opposed ↔ Opposed check_13b9d075f0b8_13 f :=
  opposed_iff _ _
example : probes check_13b9d075f0b8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第十九条（节选）　水行政、交通运输主管部门应当定期对信安湖内河道、航道组织疏浚、清障，并建立健全管理制度。
并列义务
-/
def check_13b9d075f0b8_19 : Clause := .both "水行政、交通运输主管部门" "定期对信安湖内河道、航道组织疏浚、清障" "建立健全管理制度"
theorem rule_13b9d075f0b8_19 (f : Key → Fact) :
    evaluate check_13b9d075f0b8_19 f = .opposed ↔ Opposed check_13b9d075f0b8_19 f :=
  opposed_iff _ _
example : probes check_13b9d075f0b8_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第十六条（节选）　养犬人将犬只送交犬只收容（留验）场所放弃饲养或者饲养犬只失踪、死亡的，应当在三十日内办理注销登记。
条件义务
-/
def check_19c6fb9332c4_16 : Clause := .duty "养犬人将犬只送交犬只收容（留验）场所放弃饲养或者饲养犬只失踪、死亡的" "" "在三十日内办理注销登记"
theorem rule_19c6fb9332c4_16 (f : Key → Fact) :
    evaluate check_19c6fb9332c4_16 f = .opposed ↔ Opposed check_19c6fb9332c4_16 f :=
  opposed_iff _ _
example : probes check_19c6fb9332c4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第二十四条（节选）　犬只咬伤他人的，养犬人或者犬只管理人应当及时自行将犬只处置或者在二十四小时内将伤人的犬只送至犬只收容（留验）场所依法处置。
条件义务
-/
def check_19c6fb9332c4_24 : Clause := .duty "犬只咬伤他人的" "养犬人或者犬只管理人" "及时自行将犬只处置或者在二十四小时内将伤人的犬只送至犬只收容（留验）场所依法处置"
theorem rule_19c6fb9332c4_24 (f : Key → Fact) :
    evaluate check_19c6fb9332c4_24 f = .opposed ↔ Opposed check_19c6fb9332c4_24 f :=
  opposed_iff _ _
example : probes check_19c6fb9332c4_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第十八条（节选）　农村村民申请宅基地的，应当以户为单位。
条件义务
-/
def check_b7005fb61a04_18 : Clause := .duty "农村村民申请宅基地的" "" "以户为单位"
theorem rule_b7005fb61a04_18 (f : Key → Fact) :
    evaluate check_b7005fb61a04_18 f = .opposed ↔ Opposed check_b7005fb61a04_18 f :=
  opposed_iff _ _
example : probes check_b7005fb61a04_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第二十二条（节选）　农村村民需要另行设计的，应当委托具有设计资质的建设工程设计单位或者具有建筑、结构专业中级以上职称的设计人员设计并出具施工图。
条件义务
-/
def check_b7005fb61a04_22 : Clause := .duty "农村村民需要另行设计的" "" "委托具有设计资质的建设工程设计单位或者具有建筑、结构专业中级以上职称的设计人员设计并出具施工图"
theorem rule_b7005fb61a04_22 (f : Key → Fact) :
    evaluate check_b7005fb61a04_22 f = .opposed ↔ Opposed check_b7005fb61a04_22 f :=
  opposed_iff _ _
example : probes check_b7005fb61a04_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第六条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_d830d133f043_6 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_d830d133f043_6 (f : Key → Fact) :
    evaluate check_d830d133f043_6 f = .opposed ↔ Opposed check_d830d133f043_6 f :=
  opposed_iff _ _
example : probes check_d830d133f043_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第七条（节选）　市有关部门和单位申报列入市人民代表大会常务委员会年度立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料。
条件义务
-/
def check_d830d133f043_7 : Clause := .duty "市有关部门和单位申报列入市人民代表大会常务委员会年度立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料"
theorem rule_d830d133f043_7 (f : Key → Fact) :
    evaluate check_d830d133f043_7 f = .opposed ↔ Opposed check_d830d133f043_7 f :=
  opposed_iff _ _
example : probes check_d830d133f043_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第十一条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_d830d133f043_11 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_d830d133f043_11 (f : Key → Fact) :
    evaluate check_d830d133f043_11 f = .opposed ↔ Opposed check_d830d133f043_11 f :=
  opposed_iff _ _
example : probes check_d830d133f043_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第二十六条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d830d133f043_26 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d830d133f043_26 (f : Key → Fact) :
    evaluate check_d830d133f043_26 f = .opposed ↔ Opposed check_d830d133f043_26 f :=
  opposed_iff _ _
example : probes check_d830d133f043_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三十七条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_d830d133f043_37 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_d830d133f043_37 (f : Key → Fact) :
    evaluate check_d830d133f043_37 f = .opposed ↔ Opposed check_d830d133f043_37 f :=
  opposed_iff _ _
example : probes check_d830d133f043_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第五十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_d830d133f043_51 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_d830d133f043_51 (f : Key → Fact) :
    evaluate check_d830d133f043_51 f = .opposed ↔ Opposed check_d830d133f043_51 f :=
  opposed_iff _ _
example : probes check_d830d133f043_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第十二条（节选）　单位和个人提供南孔文化资源线索的，南孔文化资源保护传承有关部门应当按照职责分工及时组织调查。
条件义务
-/
def check_a7216d840af1_12 : Clause := .duty "单位和个人提供南孔文化资源线索的" "南孔文化资源保护传承有关部门" "按照职责分工及时组织调查"
theorem rule_a7216d840af1_12 (f : Key → Fact) :
    evaluate check_a7216d840af1_12 f = .opposed ↔ Opposed check_a7216d840af1_12 f :=
  opposed_iff _ _
example : probes check_a7216d840af1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三条（节选）　在历史文化街区内涉及文物、非物质文化遗产、宗教活动场所和古树名木保护的，应当按照相关法律、行政法规、省的地方性法规和规章规定执行。
条件义务
-/
def check_4b0f51f78fb4_3 : Clause := .duty "在历史文化街区内涉及文物、非物质文化遗产、宗教活动场所和古树名木保护的" "" "按照相关法律、行政法规、省的地方性法规和规章规定执行"
theorem rule_4b0f51f78fb4_3 (f : Key → Fact) :
    evaluate check_4b0f51f78fb4_3 f = .opposed ↔ Opposed check_4b0f51f78fb4_3 f :=
  opposed_iff _ _
example : probes check_4b0f51f78fb4_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第十三条（节选）　县（市、区）人民政府应当自市历史文化街区批准公布之日起一年内组织编制完成保护规划，并报送市人民政府审批。
并列义务
-/
def check_4b0f51f78fb4_13 : Clause := .both "县（市、区）人民政府" "自市历史文化街区批准公布之日起一年内组织编制完成保护规划" "报送市人民政府审批"
theorem rule_4b0f51f78fb4_13 (f : Key → Fact) :
    evaluate check_4b0f51f78fb4_13 f = .opposed ↔ Opposed check_4b0f51f78fb4_13 f :=
  opposed_iff _ _
example : probes check_4b0f51f78fb4_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第二十七条（节选）　历史文化街区内的供水、排水、排污、燃气等管网和电力、通讯、有线电视等线网设施新建、改造的，应当与道路改造统一规划、同步实施、入地埋设。
条件义务
-/
def check_4b0f51f78fb4_27 : Clause := .duty "历史文化街区内的供水、排水、排污、燃气等管网和电力、通讯、有线电视等线网设施新建、改造的" "" "与道路改造统一规划、同步实施、入地埋设"
theorem rule_4b0f51f78fb4_27 (f : Key → Fact) :
    evaluate check_4b0f51f78fb4_27 f = .opposed ↔ Opposed check_4b0f51f78fb4_27 f :=
  opposed_iff _ _
example : probes check_4b0f51f78fb4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十六条（节选）　市教育主管部门应当将围棋文化融入地方课程，并将围棋培训课程列入教师培训学分登记范围。
并列义务
-/
def check_1c458dddcc82_16 : Clause := .both "市教育主管部门" "将围棋文化融入地方课程" "将围棋培训课程列入教师培训学分登记范围"
theorem rule_1c458dddcc82_16 (f : Key → Fact) :
    evaluate check_1c458dddcc82_16 f = .opposed ↔ Opposed check_1c458dddcc82_16 f :=
  opposed_iff _ _
example : probes check_1c458dddcc82_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第十条（节选）　确需开展项目建设的，应当符合城市绿地系统规划要求。
条件义务
-/
def check_6479b605db2b_10 : Clause := .duty "确需开展项目建设的" "" "符合城市绿地系统规划要求"
theorem rule_6479b605db2b_10 (f : Key → Fact) :
    evaluate check_6479b605db2b_10 f = .opposed ↔ Opposed check_6479b605db2b_10 f :=
  opposed_iff _ _
example : probes check_6479b605db2b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十条（节选）　国家机关办公建筑和政府投资或者以政府投资为主的其他公共建筑经评估不符合相应绿色建筑标准的，应当先行纳入改造计划。
条件义务
-/
def check_6479b605db2b_20 : Clause := .duty "国家机关办公建筑和政府投资或者以政府投资为主的其他公共建筑经评估不符合相应绿色建筑标准的" "" "先行纳入改造计划"
theorem rule_6479b605db2b_20 (f : Key → Fact) :
    evaluate check_6479b605db2b_20 f = .opposed ↔ Opposed check_6479b605db2b_20 f :=
  opposed_iff _ _
example : probes check_6479b605db2b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建设公共体育场馆、全民健身中心、体育公园、健身步道、多功能运动场等公共体育设施，并按照规定向公众开放。
并列义务
-/
def check_6479b605db2b_41 : Clause := .both "市、县（市、区）人民政府" "建设公共体育场馆、全民健身中心、体育公园、健身步道、多功能运动场等公共体育设施" "按照规定向公众开放"
theorem rule_6479b605db2b_41 (f : Key → Fact) :
    evaluate check_6479b605db2b_41 f = .opposed ↔ Opposed check_6479b605db2b_41 f :=
  opposed_iff _ _
example : probes check_6479b605db2b_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第八条（节选）　减少规划绿地的，规划行政主管部门应当会同城市绿化等行政主管部门落实新的规划绿地。
条件义务
-/
def check_18d95c5a4659_8 : Clause := .duty "减少规划绿地的" "规划行政主管部门" "会同城市绿化等行政主管部门落实新的规划绿地"
theorem rule_18d95c5a4659_8 (f : Key → Fact) :
    evaluate check_18d95c5a4659_8 f = .opposed ↔ Opposed check_18d95c5a4659_8 f :=
  opposed_iff _ _
example : probes check_18d95c5a4659_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第十一条（节选）　城市高架、桥梁、垃圾中转站等公共基础设施适宜采取垂直绿化的，应当实施垂直绿化。
条件义务
-/
def check_18d95c5a4659_11 : Clause := .duty "城市高架、桥梁、垃圾中转站等公共基础设施适宜采取垂直绿化的" "" "实施垂直绿化"
theorem rule_18d95c5a4659_11 (f : Key → Fact) :
    evaluate check_18d95c5a4659_11 f = .opposed ↔ Opposed check_18d95c5a4659_11 f :=
  opposed_iff _ _
example : probes check_18d95c5a4659_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第二十一条（节选）　民政部门应当会同有关部门根据评估结论确定由政府提供居家养老服务的对象、照护等级和服务标准，并向社会公示。
并列义务
-/
def check_e7d352b9b692_21 : Clause := .both "民政部门" "会同有关部门根据评估结论确定由政府提供居家养老服务的对象、照护等级和服务标准" "向社会公示"
theorem rule_e7d352b9b692_21 (f : Key → Fact) :
    evaluate check_e7d352b9b692_21 f = .opposed ↔ Opposed check_e7d352b9b692_21 f :=
  opposed_iff _ _
example : probes check_e7d352b9b692_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第二十三条（节选）　提供集中就餐式助餐服务的，应当在就餐地点显著位置告知餐饮价格、服务时间、服务须知等内容。
条件义务
-/
def check_e7d352b9b692_23 : Clause := .duty "提供集中就餐式助餐服务的" "" "在就餐地点显著位置告知餐饮价格、服务时间、服务须知等内容"
theorem rule_e7d352b9b692_23 (f : Key → Fact) :
    evaluate check_e7d352b9b692_23 f = .opposed ↔ Opposed check_e7d352b9b692_23 f :=
  opposed_iff _ _
example : probes check_e7d352b9b692_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三十条（节选）　居家养老服务机构内部设置医疗机构的，应当按照国家有关规定报卫生健康部门审批或者备案。
条件义务
-/
def check_e7d352b9b692_30 : Clause := .duty "居家养老服务机构内部设置医疗机构的" "" "按照国家有关规定报卫生健康部门审批或者备案"
theorem rule_e7d352b9b692_30 (f : Key → Fact) :
    evaluate check_e7d352b9b692_30 f = .opposed ↔ Opposed check_e7d352b9b692_30 f :=
  opposed_iff _ _
example : probes check_e7d352b9b692_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十八条（节选）　已经登记上牌的电动自行车灭失或者因质量原因退车的，电动自行车所有人应当向公安机关交通管理部门申请办理注销登记。
条件义务
-/
def check_1fa2ea23285b_18 : Clause := .duty "已经登记上牌的电动自行车灭失或者因质量原因退车的" "电动自行车所有人" "向公安机关交通管理部门申请办理注销登记"
theorem rule_1fa2ea23285b_18 (f : Key → Fact) :
    evaluate check_1fa2ea23285b_18 f = .opposed ↔ Opposed check_1fa2ea23285b_18 f :=
  opposed_iff _ _
example : probes check_1fa2ea23285b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十九条（节选）　电动自行车号牌、行驶证丢失或者损毁的，电动自行车所有人应当持本人身份证明向原登记机关申请补领或者换领。
条件义务
-/
def check_1fa2ea23285b_19 : Clause := .duty "电动自行车号牌、行驶证丢失或者损毁的" "电动自行车所有人" "持本人身份证明向原登记机关申请补领或者换领"
theorem rule_1fa2ea23285b_19 (f : Key → Fact) :
    evaluate check_1fa2ea23285b_19 f = .opposed ↔ Opposed check_1fa2ea23285b_19 f :=
  opposed_iff _ _
example : probes check_1fa2ea23285b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十条（节选）　委托开展海绵城市设施运行维护的，运行维护责任人应当在委托协议中明确受托人员或者单位的具体管理责任等事项。
条件义务
-/
def check_bf81089d071e_20 : Clause := .duty "委托开展海绵城市设施运行维护的" "运行维护责任人" "在委托协议中明确受托人员或者单位的具体管理责任等事项"
theorem rule_bf81089d071e_20 (f : Key → Fact) :
    evaluate check_bf81089d071e_20 f = .opposed ↔ Opposed check_bf81089d071e_20 f :=
  opposed_iff _ _
example : probes check_bf81089d071e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第十四条（节选）　业主撤销委托的，应当书面通知业主委员会。
条件义务
-/
def check_40bd46e35bce_14 : Clause := .duty "业主撤销委托的" "" "书面通知业主委员会"
theorem rule_40bd46e35bce_14 (f : Key → Fact) :
    evaluate check_40bd46e35bce_14 f = .opposed ↔ Opposed check_40bd46e35bce_14 f :=
  opposed_iff _ _
example : probes check_40bd46e35bce_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第二十一条（节选）　业主委员会不按期组织换届选举或者集体提出书面辞职的，街道办事处、乡（镇）人民政府应当指导业主进行换届选举。
条件义务
-/
def check_40bd46e35bce_21 : Clause := .duty "业主委员会不按期组织换届选举或者集体提出书面辞职的" "街道办事处、乡（镇）人民政府" "指导业主进行换届选举"
theorem rule_40bd46e35bce_21 (f : Key → Fact) :
    evaluate check_40bd46e35bce_21 f = .opposed ↔ Opposed check_40bd46e35bce_21 f :=
  opposed_iff _ _
example : probes check_40bd46e35bce_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第二十四条（节选）　设立业主监督委员会的，应当向县（市、区）物业主管部门备案。
条件义务
-/
def check_40bd46e35bce_24 : Clause := .duty "设立业主监督委员会的" "" "向县（市、区）物业主管部门备案"
theorem rule_40bd46e35bce_24 (f : Key → Fact) :
    evaluate check_40bd46e35bce_24 f = .opposed ↔ Opposed check_40bd46e35bce_24 f :=
  opposed_iff _ _
example : probes check_40bd46e35bce_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第三十二条（节选）　业主对公示内容有异议的，物业服务人应当予以及时答复。
条件义务
-/
def check_40bd46e35bce_32 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "予以及时答复"
theorem rule_40bd46e35bce_32 (f : Key → Fact) :
    evaluate check_40bd46e35bce_32 f = .opposed ↔ Opposed check_40bd46e35bce_32 f :=
  opposed_iff _ _
example : probes check_40bd46e35bce_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第三十八条（节选）　因未尽管理义务造成电梯、消防、监控等共用设施设备无法正常使用的，原物业服务人应当组织修复或者承担相应责任。
条件义务
-/
def check_40bd46e35bce_38 : Clause := .duty "因未尽管理义务造成电梯、消防、监控等共用设施设备无法正常使用的" "原物业服务人" "组织修复或者承担相应责任"
theorem rule_40bd46e35bce_38 (f : Key → Fact) :
    evaluate check_40bd46e35bce_38 f = .opposed ↔ Opposed check_40bd46e35bce_38 f :=
  opposed_iff _ _
example : probes check_40bd46e35bce_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四十四条（节选）　未首先满足业主停车需要的，住宅物业的建设单位不得将车库、车位出售、赠与、出租给物业管理区域外的单位和个人。
条件禁止
-/
def check_40bd46e35bce_44 : Clause := .ban "未首先满足业主停车需要的" "住宅物业的建设单位" "将车库、车位出售、赠与、出租给物业管理区域外的单位和个人"
theorem rule_40bd46e35bce_44 (f : Key → Fact) :
    evaluate check_40bd46e35bce_44 f = .opposed ↔ Opposed check_40bd46e35bce_44 f :=
  opposed_iff _ _
example : probes check_40bd46e35bce_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第十七条（节选）　住宅小区委托物业服务企业管理电梯的，建设单位或者业主委员会应当与物业服务企业约定电梯日常管理、一般修理、检验、检测、保险、事故赔付等费用的承担方式。
条件义务
-/
def check_3bfcc3faa787_17 : Clause := .duty "住宅小区委托物业服务企业管理电梯的" "建设单位或者业主委员会" "与物业服务企业约定电梯日常管理、一般修理、检验、检测、保险、事故赔付等费用的承担方式"
theorem rule_3bfcc3faa787_17 (f : Key → Fact) :
    evaluate check_3bfcc3faa787_17 f = .opposed ↔ Opposed check_3bfcc3faa787_17 f :=
  opposed_iff _ _
example : probes check_3bfcc3faa787_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第二十三条（节选）　既有住宅申请加装电梯的，应当满足规划、建筑结构和消防安全等要求。
条件义务
-/
def check_3bfcc3faa787_23 : Clause := .duty "既有住宅申请加装电梯的" "" "满足规划、建筑结构和消防安全等要求"
theorem rule_3bfcc3faa787_23 (f : Key → Fact) :
    evaluate check_3bfcc3faa787_23 f = .opposed ↔ Opposed check_3bfcc3faa787_23 f :=
  opposed_iff _ _
example : probes check_3bfcc3faa787_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第十六条（节选）　国家机关、企业事业单位在矛盾纠纷化解过程中发现当事人符合法律援助、司法救助、社会救助等条件的，应当主动告知并提供帮助。
条件义务
-/
def check_f84fb5fab109_16 : Clause := .duty "国家机关、企业事业单位在矛盾纠纷化解过程中发现当事人符合法律援助、司法救助、社会救助等条件的" "" "主动告知并提供帮助"
theorem rule_f84fb5fab109_16 (f : Key → Fact) :
    evaluate check_f84fb5fab109_16 f = .opposed ↔ Opposed check_f84fb5fab109_16 f :=
  opposed_iff _ _
example : probes check_f84fb5fab109_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十九条（节选）　本市企业在杭州衢州海创园、上海张江衢州生物医药孵化基地等科创飞地设立科创平台的，飞地管理机构应当为其保障科研用房。
条件义务
-/
def check_0cd8da420cc0_29 : Clause := .duty "本市企业在杭州衢州海创园、上海张江衢州生物医药孵化基地等科创飞地设立科创平台的" "飞地管理机构" "为其保障科研用房"
theorem rule_0cd8da420cc0_29 (f : Key → Fact) :
    evaluate check_0cd8da420cc0_29 f = .opposed ↔ Opposed check_0cd8da420cc0_29 f :=
  opposed_iff _ _
example : probes check_0cd8da420cc0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第十三条（节选）　市、县（市、区）人民政府应当对校企合作相关经费的使用情况进行绩效评价，并根据评价结果对资金预算安排进行调整。
并列义务
-/
def check_0bf9c85e0836_13 : Clause := .both "市、县（市、区）人民政府" "对校企合作相关经费的使用情况进行绩效评价" "根据评价结果对资金预算安排进行调整"
theorem rule_0bf9c85e0836_13 (f : Key → Fact) :
    evaluate check_0bf9c85e0836_13 f = .opposed ↔ Opposed check_0bf9c85e0836_13 f :=
  opposed_iff _ _
example : probes check_0bf9c85e0836_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
