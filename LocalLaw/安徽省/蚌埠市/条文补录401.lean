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

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8ec3d3110e81_9 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8ec3d3110e81_9 (f : Key → Fact) :
    evaluate check_8ec3d3110e81_9 f = .opposed ↔ Opposed check_8ec3d3110e81_9 f :=
  opposed_iff _ _
example : probes check_8ec3d3110e81_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第十九条（节选）　对有关专门委员会或者工作委员会的重要审查意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_8ec3d3110e81_19 : Clause := .duty "对有关专门委员会或者工作委员会的重要审查意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_8ec3d3110e81_19 (f : Key → Fact) :
    evaluate check_8ec3d3110e81_19 f = .opposed ↔ Opposed check_8ec3d3110e81_19 f :=
  opposed_iff _ _
example : probes check_8ec3d3110e81_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十一条（节选）　因特殊原因中断服务的，应当做好事前预警和事后沟通协商。
条件义务
-/
def check_5888c4d61225_11 : Clause := .duty "因特殊原因中断服务的" "" "做好事前预警和事后沟通协商"
theorem rule_5888c4d61225_11 (f : Key → Fact) :
    evaluate check_5888c4d61225_11 f = .opposed ↔ Opposed check_5888c4d61225_11 f :=
  opposed_iff _ _
example : probes check_5888c4d61225_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第二十一条（节选）　业主委员会应当每年向业主大会述职，并向街道办事处、乡镇人民政府报送物业管理工作有关情况。
并列义务
-/
def check_95f0f617c283_21 : Clause := .both "业主委员会" "每年向业主大会述职" "向街道办事处、乡镇人民政府报送物业管理工作有关情况"
theorem rule_95f0f617c283_21 (f : Key → Fact) :
    evaluate check_95f0f617c283_21 f = .opposed ↔ Opposed check_95f0f617c283_21 f :=
  opposed_iff _ _
example : probes check_95f0f617c283_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十六条（节选）　影响交通运行的，应当及时取消。
条件义务
-/
def check_ee42c72bc1f9_16 : Clause := .duty "影响交通运行的" "" "及时取消"
theorem rule_ee42c72bc1f9_16 (f : Key → Fact) :
    evaluate check_ee42c72bc1f9_16 f = .opposed ↔ Opposed check_ee42c72bc1f9_16 f :=
  opposed_iff _ _
example : probes check_ee42c72bc1f9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第十条（节选）　公共资源交易平台运行服务机构发现公共资源交易活动中有串通投标行为的，应当保留相关证据并及时向综合监督管理部门和有关行业主管部门报告。
条件义务
-/
def check_394f4cc1c28f_10 : Clause := .duty "公共资源交易平台运行服务机构发现公共资源交易活动中有串通投标行为的" "" "保留相关证据并及时向综合监督管理部门和有关行业主管部门报告"
theorem rule_394f4cc1c28f_10 (f : Key → Fact) :
    evaluate check_394f4cc1c28f_10 f = .opposed ↔ Opposed check_394f4cc1c28f_10 f :=
  opposed_iff _ _
example : probes check_394f4cc1c28f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第十六条（节选）　在非限养区内饲养大型犬、烈性犬的，应当圈养或者拴养。
条件义务
-/
def check_43cdc5e12ee2_16 : Clause := .duty "在非限养区内饲养大型犬、烈性犬的" "" "圈养或者拴养"
theorem rule_43cdc5e12ee2_16 (f : Key → Fact) :
    evaluate check_43cdc5e12ee2_16 f = .opposed ↔ Opposed check_43cdc5e12ee2_16 f :=
  opposed_iff _ _
example : probes check_43cdc5e12ee2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第二十二条（节选）　犬只造成他人伤害或者死亡的，养犬人或者犬只经营机构应当依法承担相应的法律责任。
条件义务
-/
def check_43cdc5e12ee2_22 : Clause := .duty "犬只造成他人伤害或者死亡的" "养犬人或者犬只经营机构" "依法承担相应的法律责任"
theorem rule_43cdc5e12ee2_22 (f : Key → Fact) :
    evaluate check_43cdc5e12ee2_22 f = .opposed ↔ Opposed check_43cdc5e12ee2_22 f :=
  opposed_iff _ _
example : probes check_43cdc5e12ee2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十一条（节选）　已有的生活垃圾收集设施不符合生活垃圾分类标准的，应当予以改造。
条件义务
-/
def check_d3ef94b8b963_11 : Clause := .duty "已有的生活垃圾收集设施不符合生活垃圾分类标准的" "" "予以改造"
theorem rule_d3ef94b8b963_11 (f : Key → Fact) :
    evaluate check_d3ef94b8b963_11 f = .opposed ↔ Opposed check_d3ef94b8b963_11 f :=
  opposed_iff _ _
example : probes check_d3ef94b8b963_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第三十二条（节选）　市、县人民政府应当建立和完善生活垃圾管理综合考核制度，并纳入政府绩效考评体系。
并列义务
-/
def check_d3ef94b8b963_32 : Clause := .both "市、县人民政府" "建立和完善生活垃圾管理综合考核制度" "纳入政府绩效考评体系"
theorem rule_d3ef94b8b963_32 (f : Key → Fact) :
    evaluate check_d3ef94b8b963_32 f = .opposed ↔ Opposed check_d3ef94b8b963_32 f :=
  opposed_iff _ _
example : probes check_d3ef94b8b963_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十二条（节选）　依照法律、行政法规规定查封、扣押鲜活品或者其他不易保管物品的，应当通知当事人在二十四小时内到指定地点接受调查和处理。
条件义务
-/
def check_4f39c0c07268_12 : Clause := .duty "依照法律、行政法规规定查封、扣押鲜活品或者其他不易保管物品的" "" "通知当事人在二十四小时内到指定地点接受调查和处理"
theorem rule_4f39c0c07268_12 (f : Key → Fact) :
    evaluate check_4f39c0c07268_12 f = .opposed ↔ Opposed check_4f39c0c07268_12 f :=
  opposed_iff _ _
example : probes check_4f39c0c07268_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第六条（节选）　市、县（区）人民政府应当将城市管理经费列入本级财政预算，并与城市发展速度和规模相适应。
并列义务
-/
def check_06a49b6dc57f_6 : Clause := .both "市、县（区）人民政府" "将城市管理经费列入本级财政预算" "与城市发展速度和规模相适应"
theorem rule_06a49b6dc57f_6 (f : Key → Fact) :
    evaluate check_06a49b6dc57f_6 f = .opposed ↔ Opposed check_06a49b6dc57f_6 f :=
  opposed_iff _ _
example : probes check_06a49b6dc57f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第八条（节选）　出现缺损、移位、污秽的，应当及时修复、清理。
条件义务
-/
def check_06a49b6dc57f_8 : Clause := .duty "出现缺损、移位、污秽的" "" "及时修复、清理"
theorem rule_06a49b6dc57f_8 (f : Key → Fact) :
    evaluate check_06a49b6dc57f_8 f = .opposed ↔ Opposed check_06a49b6dc57f_8 f :=
  opposed_iff _ _
example : probes check_06a49b6dc57f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第十四条（节选）　机动车喷涂、粘贴标识或者车身广告的，不得影响安全驾驶。
条件禁止
-/
def check_06a49b6dc57f_14 : Clause := .ban "机动车喷涂、粘贴标识或者车身广告的" "" "影响安全驾驶"
theorem rule_06a49b6dc57f_14 (f : Key → Fact) :
    evaluate check_06a49b6dc57f_14 f = .opposed ↔ Opposed check_06a49b6dc57f_14 f :=
  opposed_iff _ _
example : probes check_06a49b6dc57f_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第三十四条（节选）　建筑物、构筑物安装安全防护设施的，应当设置在门窗、阳台内侧。
条件义务
-/
def check_06a49b6dc57f_34 : Clause := .duty "建筑物、构筑物安装安全防护设施的" "" "设置在门窗、阳台内侧"
theorem rule_06a49b6dc57f_34 (f : Key → Fact) :
    evaluate check_06a49b6dc57f_34 f = .opposed ↔ Opposed check_06a49b6dc57f_34 f :=
  opposed_iff _ _
example : probes check_06a49b6dc57f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二十一条（节选）　建设项目的配套绿化工程因季节原因不能与主体工程同时交付使用的，应当向城镇绿化主管部门说明情况。
条件义务
-/
def check_28538618fb8a_21 : Clause := .duty "建设项目的配套绿化工程因季节原因不能与主体工程同时交付使用的" "" "向城镇绿化主管部门说明情况"
theorem rule_28538618fb8a_21 (f : Key → Fact) :
    evaluate check_28538618fb8a_21 f = .opposed ↔ Opposed check_28538618fb8a_21 f :=
  opposed_iff _ _
example : probes check_28538618fb8a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第七条（节选）　确需变更的，应当按照原审批程序报批。
条件义务
-/
def check_6d5f6a366d15_7 : Clause := .duty "确需变更的" "" "按照原审批程序报批"
theorem rule_6d5f6a366d15_7 (f : Key → Fact) :
    evaluate check_6d5f6a366d15_7 f = .opposed ↔ Opposed check_6d5f6a366d15_7 f :=
  opposed_iff _ _
example : probes check_6d5f6a366d15_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十三条（节选）　未达到建设标准的，县（区）人民政府应当按照规定期限通过补建、购置、置换、租赁、改造等方式予以解决。
条件义务
-/
def check_6bc60f43a4a2_13 : Clause := .duty "未达到建设标准的" "县（区）人民政府" "按照规定期限通过补建、购置、置换、租赁、改造等方式予以解决"
theorem rule_6bc60f43a4a2_13 (f : Key → Fact) :
    evaluate check_6bc60f43a4a2_13 f = .opposed ↔ Opposed check_6bc60f43a4a2_13 f :=
  opposed_iff _ _
example : probes check_6bc60f43a4a2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十五条（节选）　居家老年人家庭实施适老化改造的，应当按照省、市有关规定给予补贴。
条件义务
-/
def check_6bc60f43a4a2_15 : Clause := .duty "居家老年人家庭实施适老化改造的" "" "按照省、市有关规定给予补贴"
theorem rule_6bc60f43a4a2_15 (f : Key → Fact) :
    evaluate check_6bc60f43a4a2_15 f = .opposed ↔ Opposed check_6bc60f43a4a2_15 f :=
  opposed_iff _ _
example : probes check_6bc60f43a4a2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第二十四条（节选）　市、县（区）人民政府应当按照规定将居家养老服务工作相关资金列入本级财政预算，并建立与经济社会发展相适应的财政保障机制。
并列义务
-/
def check_6bc60f43a4a2_24 : Clause := .both "市、县（区）人民政府" "按照规定将居家养老服务工作相关资金列入本级财政预算" "建立与经济社会发展相适应的财政保障机制"
theorem rule_6bc60f43a4a2_24 (f : Key → Fact) :
    evaluate check_6bc60f43a4a2_24 f = .opposed ↔ Opposed check_6bc60f43a4a2_24 f :=
  opposed_iff _ _
example : probes check_6bc60f43a4a2_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第七条（节选）　在临时通行期限内上道路行驶的，应当遵守本规定。
条件义务
-/
def check_e43c8de0c809_7 : Clause := .duty "在临时通行期限内上道路行驶的" "" "遵守本规定"
theorem rule_e43c8de0c809_7 (f : Key → Fact) :
    evaluate check_e43c8de0c809_7 f = .opposed ↔ Opposed check_e43c8de0c809_7 f :=
  opposed_iff _ _
example : probes check_e43c8de0c809_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第十五条（节选）　确有必要中断或者停止提供院前医疗急救服务的，应当至少于中断或者停止服务前两个月向卫生健康主管部门书面报告。
条件义务
-/
def check_58d3bbc0e1b1_15 : Clause := .duty "确有必要中断或者停止提供院前医疗急救服务的" "" "至少于中断或者停止服务前两个月向卫生健康主管部门书面报告"
theorem rule_58d3bbc0e1b1_15 (f : Key → Fact) :
    evaluate check_58d3bbc0e1b1_15 f = .opposed ↔ Opposed check_58d3bbc0e1b1_15 f :=
  opposed_iff _ _
example : probes check_58d3bbc0e1b1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第二十三条（节选）　急救现场为患者所在单位、居住小区或者公共场所的，其有关工作人员应当协助院前医疗急救人员做好相关工作。
条件义务
-/
def check_58d3bbc0e1b1_23 : Clause := .duty "急救现场为患者所在单位、居住小区或者公共场所的" "其有关工作人员" "协助院前医疗急救人员做好相关工作"
theorem rule_58d3bbc0e1b1_23 (f : Key → Fact) :
    evaluate check_58d3bbc0e1b1_23 f = .opposed ↔ Opposed check_58d3bbc0e1b1_23 f :=
  opposed_iff _ _
example : probes check_58d3bbc0e1b1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第八条（节选）　专项规划涉及景区的，应当征求风景名胜区管理机构的意见。
条件义务
-/
def check_71a5902281b4_8 : Clause := .duty "专项规划涉及景区的" "" "征求风景名胜区管理机构的意见"
theorem rule_71a5902281b4_8 (f : Key → Fact) :
    evaluate check_71a5902281b4_8 f = .opposed ↔ Opposed check_71a5902281b4_8 f :=
  opposed_iff _ _
example : probes check_71a5902281b4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第二十六条（节选）　对符合经营服务网点规划的，风景名胜区管理机构应当采取公开公平的竞争方式确定经营者。
条件义务
-/
def check_71a5902281b4_26 : Clause := .duty "对符合经营服务网点规划的" "风景名胜区管理机构" "采取公开公平的竞争方式确定经营者"
theorem rule_71a5902281b4_26 (f : Key → Fact) :
    evaluate check_71a5902281b4_26 f = .opposed ↔ Opposed check_71a5902281b4_26 f :=
  opposed_iff _ _
example : probes check_71a5902281b4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十七条（节选）　紧急情况下要求有关单位采取紧急处置措施的，应当随后补发特种设备安全监察指令书。
条件义务
-/
def check_ec22b26bd359_27 : Clause := .duty "紧急情况下要求有关单位采取紧急处置措施的" "" "随后补发特种设备安全监察指令书"
theorem rule_ec22b26bd359_27 (f : Key → Fact) :
    evaluate check_ec22b26bd359_27 f = .opposed ↔ Opposed check_ec22b26bd359_27 f :=
  opposed_iff _ _
example : probes check_ec22b26bd359_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
