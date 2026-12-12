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

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十一条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_7e740532c39c_31 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_7e740532c39c_31 (f : Key → Fact) :
    evaluate check_7e740532c39c_31 f = .opposed ↔ Opposed check_7e740532c39c_31 f :=
  opposed_iff _ _
example : probes check_7e740532c39c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_7e740532c39c_51 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_7e740532c39c_51 (f : Key → Fact) :
    evaluate check_7e740532c39c_51 f = .opposed ↔ Opposed check_7e740532c39c_51 f :=
  opposed_iff _ _
example : probes check_7e740532c39c_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第三十四条（节选）　从事犬只养殖、销售、诊疗、美容、训练、展览、寄养、表演等经营活动的，应当符合有关法律、法规的规定。
条件义务
-/
def check_b4919a16664c_34 : Clause := .duty "从事犬只养殖、销售、诊疗、美容、训练、展览、寄养、表演等经营活动的" "" "符合有关法律、法规的规定"
theorem rule_b4919a16664c_34 (f : Key → Fact) :
    evaluate check_b4919a16664c_34 f = .opposed ↔ Opposed check_b4919a16664c_34 f :=
  opposed_iff _ _
example : probes check_b4919a16664c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第七条（节选）　确需对规划进行修改的，应当按照规定程序报请批准。
条件义务
-/
def check_313ea1f1c963_7 : Clause := .duty "确需对规划进行修改的" "" "按照规定程序报请批准"
theorem rule_313ea1f1c963_7 (f : Key → Fact) :
    evaluate check_313ea1f1c963_7 f = .opposed ↔ Opposed check_313ea1f1c963_7 f :=
  opposed_iff _ _
example : probes check_313ea1f1c963_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十三条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其它工程建设的，建设单位或者个人应当向自然资源规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_162beafa22b5_23 : Clause := .duty "在城市、镇规划区内进行建筑物、构筑物、道路、管线和其它工程建设的" "建设单位或者个人" "向自然资源规划主管部门申请办理建设工程规划许可证"
theorem rule_162beafa22b5_23 (f : Key → Fact) :
    evaluate check_162beafa22b5_23 f = .opposed ↔ Opposed check_162beafa22b5_23 f :=
  opposed_iff _ _
example : probes check_162beafa22b5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十八条（节选）　建设项目未取得建设工程规划许可证、临时建设工程许可证或乡村建设规划许可证的，水务、电力、燃气单位不得为其提供水电气服务。
条件禁止
-/
def check_162beafa22b5_28 : Clause := .ban "建设项目未取得建设工程规划许可证、临时建设工程许可证或乡村建设规划许可证的" "水务、电力、燃气单位" "为其提供水电气服务"
theorem rule_162beafa22b5_28 (f : Key → Fact) :
    evaluate check_162beafa22b5_28 f = .opposed ↔ Opposed check_162beafa22b5_28 f :=
  opposed_iff _ _
example : probes check_162beafa22b5_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十五条（节选）　供水企业应当接收，并负责供水设施的管理、维修、养护和更新。
并列义务
-/
def check_a9b90ffd6e59_15 : Clause := .both "供水企业" "接收" "负责供水设施的管理、维修、养护和更新"
theorem rule_a9b90ffd6e59_15 (f : Key → Fact) :
    evaluate check_a9b90ffd6e59_15 f = .opposed ↔ Opposed check_a9b90ffd6e59_15 f :=
  opposed_iff _ _
example : probes check_a9b90ffd6e59_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十六条（节选）　决定移交的，房产主管部门应当组织供水企业按照国家技术标准和专业技术规范进行验收。
条件义务
-/
def check_a9b90ffd6e59_16 : Clause := .duty "决定移交的" "房产主管部门" "组织供水企业按照国家技术标准和专业技术规范进行验收"
theorem rule_a9b90ffd6e59_16 (f : Key → Fact) :
    evaluate check_a9b90ffd6e59_16 f = .opposed ↔ Opposed check_a9b90ffd6e59_16 f :=
  opposed_iff _ _
example : probes check_a9b90ffd6e59_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第二十七条（节选）　城市供水主管部门应当会同市场监管部门制定供水用水合同示范文本，并向社会公布。
并列义务
-/
def check_a9b90ffd6e59_27 : Clause := .both "城市供水主管部门" "会同市场监管部门制定供水用水合同示范文本" "向社会公布"
theorem rule_a9b90ffd6e59_27 (f : Key → Fact) :
    evaluate check_a9b90ffd6e59_27 f = .opposed ↔ Opposed check_a9b90ffd6e59_27 f :=
  opposed_iff _ _
example : probes check_a9b90ffd6e59_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第三十二条（节选）　使用城市供水的，应当到供水企业办理相关手续。
条件义务
-/
def check_a9b90ffd6e59_32 : Clause := .duty "使用城市供水的" "" "到供水企业办理相关手续"
theorem rule_a9b90ffd6e59_32 (f : Key → Fact) :
    evaluate check_a9b90ffd6e59_32 f = .opposed ↔ Opposed check_a9b90ffd6e59_32 f :=
  opposed_iff _ _
example : probes check_a9b90ffd6e59_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第三十三条（节选）　新装、改装、迁移用水计量器具以及增容、过户、销户、改变用水性质、扩大用水范围的，应当到供水企业办理相关手续后实施。
条件义务
-/
def check_a9b90ffd6e59_33 : Clause := .duty "新装、改装、迁移用水计量器具以及增容、过户、销户、改变用水性质、扩大用水范围的" "" "到供水企业办理相关手续后实施"
theorem rule_a9b90ffd6e59_33 (f : Key → Fact) :
    evaluate check_a9b90ffd6e59_33 f = .opposed ↔ Opposed check_a9b90ffd6e59_33 f :=
  opposed_iff _ _
example : probes check_a9b90ffd6e59_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第十三条（节选）　房地产开发企业应当将房地产开发项目建设过程中的主要事项记录在房地产开发项目手册中，并于每季度末送人民政府住房保障房产主管部门备案。
并列义务
-/
def check_9fb75a0608cc_13 : Clause := .both "房地产开发企业" "将房地产开发项目建设过程中的主要事项记录在房地产开发项目手册中" "于每季度末送人民政府住房保障房产主管部门备案"
theorem rule_9fb75a0608cc_13 (f : Key → Fact) :
    evaluate check_9fb75a0608cc_13 f = .opposed ↔ Opposed check_9fb75a0608cc_13 f :=
  opposed_iff _ _
example : probes check_9fb75a0608cc_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二十一条（节选）　委托房屋中介服务机构代理销售商品房的，应当签订商品房销售委托合同。
条件义务
-/
def check_9fb75a0608cc_21 : Clause := .duty "委托房屋中介服务机构代理销售商品房的" "" "签订商品房销售委托合同"
theorem rule_9fb75a0608cc_21 (f : Key → Fact) :
    evaluate check_9fb75a0608cc_21 f = .opposed ↔ Opposed check_9fb75a0608cc_21 f :=
  opposed_iff _ _
example : probes check_9fb75a0608cc_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十八条（节选）　在其他区域向大气排放恶臭等刺激性气体的，应当采取措施防止污染影响周围居民。
条件义务
-/
def check_28e72d5853b2_48 : Clause := .duty "在其他区域向大气排放恶臭等刺激性气体的" "" "采取措施防止污染影响周围居民"
theorem rule_28e72d5853b2_48 (f : Key → Fact) :
    evaluate check_28e72d5853b2_48 f = .opposed ↔ Opposed check_28e72d5853b2_48 f :=
  opposed_iff _ _
example : probes check_28e72d5853b2_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十九条（节选）　因建设等特殊需要设置实体围墙的，应当按照规定予以装饰、彩化。
条件义务
-/
def check_c1b654bc03ab_19 : Clause := .duty "因建设等特殊需要设置实体围墙的" "" "按照规定予以装饰、彩化"
theorem rule_c1b654bc03ab_19 (f : Key → Fact) :
    evaluate check_c1b654bc03ab_19 f = .opposed ↔ Opposed check_c1b654bc03ab_19 f :=
  opposed_iff _ _
example : probes check_c1b654bc03ab_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十二条（节选）　因经济社会发展需要修改市政设施专项规划的，应当按照原审批程序报送审批。
条件义务
-/
def check_972e51a6eb71_12 : Clause := .duty "因经济社会发展需要修改市政设施专项规划的" "" "按照原审批程序报送审批"
theorem rule_972e51a6eb71_12 (f : Key → Fact) :
    evaluate check_972e51a6eb71_12 f = .opposed ↔ Opposed check_972e51a6eb71_12 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十九条（节选）　验收合格的，建设单位应当按照相关规定及时与市政设施管理维护机构办理移交手续。
条件义务
-/
def check_972e51a6eb71_19 : Clause := .duty "验收合格的" "建设单位" "按照相关规定及时与市政设施管理维护机构办理移交手续"
theorem rule_972e51a6eb71_19 (f : Key → Fact) :
    evaluate check_972e51a6eb71_19 f = .opposed ↔ Opposed check_972e51a6eb71_19 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二十条（节选）　在保修范围和保修期限内有质量问题的，有关责任单位应当履行保修义务。
条件义务
-/
def check_972e51a6eb71_20 : Clause := .duty "在保修范围和保修期限内有质量问题的" "有关责任单位" "履行保修义务"
theorem rule_972e51a6eb71_20 (f : Key → Fact) :
    evaluate check_972e51a6eb71_20 f = .opposed ↔ Opposed check_972e51a6eb71_20 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十三条（节选）　发现设施缺损的，应当及时补缺、修复。
条件义务
-/
def check_972e51a6eb71_33 : Clause := .duty "发现设施缺损的" "" "及时补缺、修复"
theorem rule_972e51a6eb71_33 (f : Key → Fact) :
    evaluate check_972e51a6eb71_33 f = .opposed ↔ Opposed check_972e51a6eb71_33 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十九条（节选）　排水户向城市排水设施排放污水的，应当向市、县（区）市政设施行政主管部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_972e51a6eb71_39 : Clause := .duty "排水户向城市排水设施排放污水的" "" "向市、县（区）市政设施行政主管部门申请领取污水排入排水管网许可证"
theorem rule_972e51a6eb71_39 (f : Key → Fact) :
    evaluate check_972e51a6eb71_39 f = .opposed ↔ Opposed check_972e51a6eb71_39 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四十四条（节选）　因工程建设或者其他特殊情况需要拆除、迁改原有城市道路照明设施的，建设单位应当报市、县（区）市政设施行政主管部门同意并承担相关费用。
条件义务
-/
def check_972e51a6eb71_44 : Clause := .duty "因工程建设或者其他特殊情况需要拆除、迁改原有城市道路照明设施的" "建设单位" "报市、县（区）市政设施行政主管部门同意并承担相关费用"
theorem rule_972e51a6eb71_44 (f : Key → Fact) :
    evaluate check_972e51a6eb71_44 f = .opposed ↔ Opposed check_972e51a6eb71_44 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第六条（节选）　未经审查或者审查未通过的，不得发放施工许可证。
条件禁止
-/
def check_1d9a8cfb5862_6 : Clause := .ban "未经审查或者审查未通过的" "" "发放施工许可证"
theorem rule_1d9a8cfb5862_6 (f : Key → Fact) :
    evaluate check_1d9a8cfb5862_6 f = .opposed ↔ Opposed check_1d9a8cfb5862_6 f :=
  opposed_iff _ _
example : probes check_1d9a8cfb5862_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第二十条（节选）　志愿者参加志愿服务活动的，所在单位应当给予鼓励支持。
条件义务
-/
def check_c36ce0762149_20 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予鼓励支持"
theorem rule_c36ce0762149_20 (f : Key → Fact) :
    evaluate check_c36ce0762149_20 f = .opposed ↔ Opposed check_c36ce0762149_20 f :=
  opposed_iff _ _
example : probes check_c36ce0762149_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五十八条（节选）　不文明行为实施人对举报人、投诉人、劝阻人进行辱骂、推搡、威胁、打击报复的，相关行政执法部门应当对其依法从重处罚。
条件义务
-/
def check_c36ce0762149_58 : Clause := .duty "不文明行为实施人对举报人、投诉人、劝阻人进行辱骂、推搡、威胁、打击报复的" "相关行政执法部门" "对其依法从重处罚"
theorem rule_c36ce0762149_58 (f : Key → Fact) :
    evaluate check_c36ce0762149_58 f = .opposed ↔ Opposed check_c36ce0762149_58 f :=
  opposed_iff _ _
example : probes check_c36ce0762149_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十条（节选）　因违反规定造成河流使用功能降低、地下水超采、地面沉降、水体污染的，应当承担治理责任。
条件义务
-/
def check_87d5b40165a1_10 : Clause := .duty "因违反规定造成河流使用功能降低、地下水超采、地面沉降、水体污染的" "" "承担治理责任"
theorem rule_87d5b40165a1_10 (f : Key → Fact) :
    evaluate check_87d5b40165a1_10 f = .opposed ↔ Opposed check_87d5b40165a1_10 f :=
  opposed_iff _ _
example : probes check_87d5b40165a1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第十六条（节选）　市、县（区）人民政府对消防装备不足或者不适应实际需要的，应当优化配置或者增配。
条件义务
-/
def check_628a85878e3b_16 : Clause := .duty "市、县（区）人民政府对消防装备不足或者不适应实际需要的" "" "优化配置或者增配"
theorem rule_628a85878e3b_16 (f : Key → Fact) :
    evaluate check_628a85878e3b_16 f = .opposed ↔ Opposed check_628a85878e3b_16 f :=
  opposed_iff _ _
example : probes check_628a85878e3b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第二十三条（节选）　业主大会会议采用互联网方式表决的，应当通过物业管理行政主管部门建立的电子投票系统进行。
条件义务
-/
def check_0e50ab69a8e7_23 : Clause := .duty "业主大会会议采用互联网方式表决的" "" "通过物业管理行政主管部门建立的电子投票系统进行"
theorem rule_0e50ab69a8e7_23 (f : Key → Fact) :
    evaluate check_0e50ab69a8e7_23 f = .opposed ↔ Opposed check_0e50ab69a8e7_23 f :=
  opposed_iff _ _
example : probes check_0e50ab69a8e7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第四十九条（节选）　业主自行管理的，应当在县（区）物业管理行政主管部门指导下制定自行管理方案。
条件义务
-/
def check_0e50ab69a8e7_49 : Clause := .duty "业主自行管理的" "" "在县（区）物业管理行政主管部门指导下制定自行管理方案"
theorem rule_0e50ab69a8e7_49 (f : Key → Fact) :
    evaluate check_0e50ab69a8e7_49 f = .opposed ↔ Opposed check_0e50ab69a8e7_49 f :=
  opposed_iff _ _
example : probes check_0e50ab69a8e7_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_0e50ab69a8e7_50 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_0e50ab69a8e7_50 (f : Key → Fact) :
    evaluate check_0e50ab69a8e7_50 f = .opposed ↔ Opposed check_0e50ab69a8e7_50 f :=
  opposed_iff _ _
example : probes check_0e50ab69a8e7_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十五条（节选）　发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物存在安全隐患的，应当通知业主或者物业使用人及时处理。
条件义务
-/
def check_0e50ab69a8e7_55 : Clause := .duty "发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物存在安全隐患的" "" "通知业主或者物业使用人及时处理"
theorem rule_0e50ab69a8e7_55 (f : Key → Fact) :
    evaluate check_0e50ab69a8e7_55 f = .opposed ↔ Opposed check_0e50ab69a8e7_55 f :=
  opposed_iff _ _
example : probes check_0e50ab69a8e7_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十七条（节选）　市、县（区）人民政府市场监督管理、生态环境等主管部门应当加强对生态环境监测机构的资质、监测数据、监测结果的抽查检查，并共享有关信息。
并列义务
-/
def check_666ea80f18bf_37 : Clause := .both "市、县（区）人民政府市场监督管理、生态环境等主管部门" "加强对生态环境监测机构的资质、监测数据、监测结果的抽查检查" "共享有关信息"
theorem rule_666ea80f18bf_37 (f : Key → Fact) :
    evaluate check_666ea80f18bf_37 f = .opposed ↔ Opposed check_666ea80f18bf_37 f :=
  opposed_iff _ _
example : probes check_666ea80f18bf_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十七条（节选）　任何单位或者个人在公共绿地、旅游景区等公共场所产生生活垃圾的，应当分类投放。
条件义务
-/
def check_31c67b253720_27 : Clause := .duty "任何单位或者个人在公共绿地、旅游景区等公共场所产生生活垃圾的" "" "分类投放"
theorem rule_31c67b253720_27 (f : Key → Fact) :
    evaluate check_31c67b253720_27 f = .opposed ↔ Opposed check_31c67b253720_27 f :=
  opposed_iff _ _
example : probes check_31c67b253720_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四十七条（节选）　市、县（区）人民政府应当建立和完善生活垃圾分类工作考核制度，并纳入本级政府年度绩效考核体系。
并列义务
-/
def check_31c67b253720_47 : Clause := .both "市、县（区）人民政府" "建立和完善生活垃圾分类工作考核制度" "纳入本级政府年度绩效考核体系"
theorem rule_31c67b253720_47 (f : Key → Fact) :
    evaluate check_31c67b253720_47 f = .opposed ↔ Opposed check_31c67b253720_47 f :=
  opposed_iff _ _
example : probes check_31c67b253720_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第二十二条（节选）　因特殊原因需要停止电梯运行时间超过二十四小时的，电梯使用单位应当及时公告。
条件义务
-/
def check_fa6a11f072a8_22 : Clause := .duty "因特殊原因需要停止电梯运行时间超过二十四小时的" "电梯使用单位" "及时公告"
theorem rule_fa6a11f072a8_22 (f : Key → Fact) :
    evaluate check_fa6a11f072a8_22 f = .opposed ↔ Opposed check_fa6a11f072a8_22 f :=
  opposed_iff _ _
example : probes check_fa6a11f072a8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第二十三条（节选）　相关方对更新、改造、修理方案或者费用筹集方案等达不成一致的，所在地街道办事处或者乡（镇）人民政府应当组织使用单位、业主代表和房产部门、负责特种设备安全监督管理的部门共同商议确定。
条件义务
-/
def check_fa6a11f072a8_23 : Clause := .duty "相关方对更新、改造、修理方案或者费用筹集方案等达不成一致的" "所在地街道办事处或者乡（镇）人民政府" "组织使用单位、业主代表和房产部门、负责特种设备安全监督管理的部门共同商议确定"
theorem rule_fa6a11f072a8_23 (f : Key → Fact) :
    evaluate check_fa6a11f072a8_23 f = .opposed ↔ Opposed check_fa6a11f072a8_23 f :=
  opposed_iff _ _
example : probes check_fa6a11f072a8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第二十九条（节选）　餐厨垃圾收集、运输和处置服务许可有效期满需要继续从事餐厨垃圾收集、运输和处置活动的，应当在有效期满三十日前向市市容环境卫生主管部门申请办理延续手续。
条件义务
-/
def check_d4c7f8dc6bba_29 : Clause := .duty "餐厨垃圾收集、运输和处置服务许可有效期满需要继续从事餐厨垃圾收集、运输和处置活动的" "" "在有效期满三十日前向市市容环境卫生主管部门申请办理延续手续"
theorem rule_d4c7f8dc6bba_29 (f : Key → Fact) :
    evaluate check_d4c7f8dc6bba_29 f = .opposed ↔ Opposed check_d4c7f8dc6bba_29 f :=
  opposed_iff _ _
example : probes check_d4c7f8dc6bba_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
