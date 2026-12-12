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

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第三条（节选）　新的一届省人民政府省长、副省长依法选举产生后，应当在两个月内提请省人民代表大会常务委员会任命省人民政府秘书长、厅长、委员会主任。
阶段义务
-/
def check_6b30b4b9e108_3 : Clause := .duty "新的一届省人民政府省长、副省长依法选举产生后" "" "在两个月内提请省人民代表大会常务委员会任命省人民政府秘书长、厅长、委员会主任"
theorem rule_6b30b4b9e108_3 (f : Key → Fact) :
    evaluate check_6b30b4b9e108_3 f = .opposed ↔ Opposed check_6b30b4b9e108_3 f :=
  opposed_iff _ _
example : probes check_6b30b4b9e108_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第十五条（节选）　制定、调整关系国计民生的商品和服务的政府指导价、政府定价后，县级以上人民政府应当将作出的价格决定及其成本监审、市场供求和定价听证等有关文件资料向同级人民代表大会常务委员会备案。
阶段义务
-/
def check_44b241a4025d_15 : Clause := .duty "制定、调整关系国计民生的商品和服务的政府指导价、政府定价后" "县级以上人民政府" "将作出的价格决定及其成本监审、市场供求和定价听证等有关文件资料向同级人民代表大会常务委员会备案"
theorem rule_44b241a4025d_15 (f : Key → Fact) :
    evaluate check_44b241a4025d_15 f = .opposed ↔ Opposed check_44b241a4025d_15 f :=
  opposed_iff _ _
example : probes check_44b241a4025d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十六条（节选）　当重要的农副产品或者其他关系国计民生的商品和服务价格出现或者可能出现较大波动时，县级以上人民政府价格主管部门应当及时提请本级人民政府启动价格应急预案。
阶段义务
-/
def check_44b241a4025d_26 : Clause := .duty "当重要的农副产品或者其他关系国计民生的商品和服务价格出现或者可能出现较大波动时" "县级以上人民政府价格主管部门" "及时提请本级人民政府启动价格应急预案"
theorem rule_44b241a4025d_26 (f : Key → Fact) :
    evaluate check_44b241a4025d_26 f = .opposed ↔ Opposed check_44b241a4025d_26 f :=
  opposed_iff _ _
example : probes check_44b241a4025d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第三十一条（节选）　当市场价格出现异常波动以及实施价格干预措施、价格紧急措施时，县级以上人民政府价格主管部门应当及时开展市场巡查、查处价格违法行为。
阶段义务
-/
def check_44b241a4025d_31 : Clause := .duty "当市场价格出现异常波动以及实施价格干预措施、价格紧急措施时" "县级以上人民政府价格主管部门" "及时开展市场巡查、查处价格违法行为"
theorem rule_44b241a4025d_31 (f : Key → Fact) :
    evaluate check_44b241a4025d_31 f = .opposed ↔ Opposed check_44b241a4025d_31 f :=
  opposed_iff _ _
example : probes check_44b241a4025d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第二十条（节选）　教育部门、学校在与有关单位或者个人合作开展学生心理健康服务过程中，应当与其签订保密协议。
阶段义务
-/
def check_f33475c3527e_20 : Clause := .duty "教育部门、学校在与有关单位或者个人合作开展学生心理健康服务过程中" "" "与其签订保密协议"
theorem rule_f33475c3527e_20 (f : Key → Fact) :
    evaluate check_f33475c3527e_20 f = .opposed ↔ Opposed check_f33475c3527e_20 f :=
  opposed_iff _ _
example : probes check_f33475c3527e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十一条（节选）　有关专门委员会或者常务委员会办事机构、工作机构提出常务委员会听取和审议专项工作报告的议题建议前，应当分别征求人民政府及其有关部门、监察委员会、人民法院、人民检察院的意见。
阶段义务
-/
def check_937e2cef25da_11 : Clause := .duty "有关专门委员会或者常务委员会办事机构、工作机构提出常务委员会听取和审议专项工作报告的议题建议前" "" "分别征求人民政府及其有关部门、监察委员会、人民法院、人民检察院的意见"
theorem rule_937e2cef25da_11 (f : Key → Fact) :
    evaluate check_937e2cef25da_11 f = .opposed ↔ Opposed check_937e2cef25da_11 f :=
  opposed_iff _ _
example : probes check_937e2cef25da_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十六条（节选）　特定问题的调查委员会调查结束后，应当向人民代表大会常务委员会提出调查报告。
阶段义务
-/
def check_937e2cef25da_56 : Clause := .duty "特定问题的调查委员会调查结束后" "" "向人民代表大会常务委员会提出调查报告"
theorem rule_937e2cef25da_56 (f : Key → Fact) :
    evaluate check_937e2cef25da_56 f = .opposed ↔ Opposed check_937e2cef25da_56 f :=
  opposed_iff _ _
example : probes check_937e2cef25da_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十一条（节选）　土地开发整理项目批准立项或者上报前，县级人民政府自然资源行政部门应当报请县级人民政府组织农业农村、林业、水利、生态环境等部门和项目所在地乡镇人民政府以及有关方面的专业技术人员进行论证。
阶段义务
-/
def check_1cfac0445d67_11 : Clause := .duty "土地开发整理项目批准立项或者上报前" "县级人民政府自然资源行政部门" "报请县级人民政府组织农业农村、林业、水利、生态环境等部门和项目所在地乡镇人民政府以及有关方面的专业技术人员进行论证"
theorem rule_1cfac0445d67_11 (f : Key → Fact) :
    evaluate check_1cfac0445d67_11 f = .opposed ↔ Opposed check_1cfac0445d67_11 f :=
  opposed_iff _ _
example : probes check_1cfac0445d67_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十三条（节选）　土地权属调整后，有关乡镇人民政府、村民委员会、村民小组或者村民应当依法办理不动产登记。
阶段义务
-/
def check_1cfac0445d67_23 : Clause := .duty "土地权属调整后" "有关乡镇人民政府、村民委员会、村民小组或者村民" "依法办理不动产登记"
theorem rule_1cfac0445d67_23 (f : Key → Fact) :
    evaluate check_1cfac0445d67_23 f = .opposed ↔ Opposed check_1cfac0445d67_23 f :=
  opposed_iff _ _
example : probes check_1cfac0445d67_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第二十四条（节选）　土地违法案件依法作出处理决定前，人民政府及其土地管理部门不得为当事人办理用地批准手续和土地权属登记手续。
阶段禁止
-/
def check_5139f0d95453_24 : Clause := .ban "土地违法案件依法作出处理决定前" "人民政府及其土地管理部门" "为当事人办理用地批准手续和土地权属登记手续"
theorem rule_5139f0d95453_24 (f : Key → Fact) :
    evaluate check_5139f0d95453_24 f = .opposed ↔ Opposed check_5139f0d95453_24 f :=
  opposed_iff _ _
example : probes check_5139f0d95453_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十五条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_fc8a9b27dd84_25 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_fc8a9b27dd84_25 (f : Key → Fact) :
    evaluate check_fc8a9b27dd84_25 f = .opposed ↔ Opposed check_fc8a9b27dd84_25 f :=
  opposed_iff _ _
example : probes check_fc8a9b27dd84_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十九条（节选）　常务委员会法制工作委员会拟定立法规划和年度立法计划草案前，应当会同省人民代表大会有关专门委员会、省人民政府法制工作机构做好必要性和可行性论证工作。
阶段义务
-/
def check_fc8a9b27dd84_49 : Clause := .duty "常务委员会法制工作委员会拟定立法规划和年度立法计划草案前" "" "会同省人民代表大会有关专门委员会、省人民政府法制工作机构做好必要性和可行性论证工作"
theorem rule_fc8a9b27dd84_49 (f : Key → Fact) :
    evaluate check_fc8a9b27dd84_49 f = .opposed ↔ Opposed check_fc8a9b27dd84_49 f :=
  opposed_iff _ _
example : probes check_fc8a9b27dd84_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第三十一条（节选）　地方金融组织发生风险事件时，应当立即采取相应措施并向所在地地方金融监督管理部门报告。
阶段义务
-/
def check_3267d4dc36fb_31 : Clause := .duty "地方金融组织发生风险事件时" "" "立即采取相应措施并向所在地地方金融监督管理部门报告"
theorem rule_3267d4dc36fb_31 (f : Key → Fact) :
    evaluate check_3267d4dc36fb_31 f = .opposed ↔ Opposed check_3267d4dc36fb_31 f :=
  opposed_iff _ _
example : probes check_3267d4dc36fb_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十一条（节选）　设计单位在编制移民安置规划前，应当编制设计工作大纲。
阶段义务
-/
def check_154248f7cd84_11 : Clause := .duty "设计单位在编制移民安置规划前" "" "编制设计工作大纲"
theorem rule_154248f7cd84_11 (f : Key → Fact) :
    evaluate check_154248f7cd84_11 f = .opposed ↔ Opposed check_154248f7cd84_11 f :=
  opposed_iff _ _
example : probes check_154248f7cd84_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第十九条（节选）　生产经营单位安排从业人员进行安全培训期间，应当支付工资和必要的费用。
阶段义务
-/
def check_a33ab50857a3_19 : Clause := .duty "生产经营单位安排从业人员进行安全培训期间" "" "支付工资和必要的费用"
theorem rule_a33ab50857a3_19 (f : Key → Fact) :
    evaluate check_a33ab50857a3_19 f = .opposed ↔ Opposed check_a33ab50857a3_19 f :=
  opposed_iff _ _
example : probes check_a33ab50857a3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四十七条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即报告本单位负责人。
阶段义务
-/
def check_a33ab50857a3_47 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场有关人员" "立即报告本单位负责人"
theorem rule_a33ab50857a3_47 (f : Key → Fact) :
    evaluate check_a33ab50857a3_47 f = .opposed ↔ Opposed check_a33ab50857a3_47 f :=
  opposed_iff _ _
example : probes check_a33ab50857a3_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第七条（节选）　经批准的公路建设工程施工图设计公告后，任何单位和个人不得在公路征地红线内及建筑控制区新建、改建、扩建建筑物或者构筑物。
阶段禁止
-/
def check_34628f8b2e6d_7 : Clause := .ban "经批准的公路建设工程施工图设计公告后" "任何单位和个人" "在公路征地红线内及建筑控制区新建、改建、扩建建筑物或者构筑物"
theorem rule_34628f8b2e6d_7 (f : Key → Fact) :
    evaluate check_34628f8b2e6d_7 f = .opposed ↔ Opposed check_34628f8b2e6d_7 f :=
  opposed_iff _ _
example : probes check_34628f8b2e6d_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十五条（节选）　未经军区级以上军事机关批准，不得在陆地、水域军事禁区上空进行低空飞行活动。
批准或同意等前提
-/
def check_99c123dc9228_15 : Clause := .ban "未经军区级以上军事机关批准" "" "在陆地、水域军事禁区上空进行低空飞行活动"
theorem rule_99c123dc9228_15 (f : Key → Fact) :
    evaluate check_99c123dc9228_15 f = .opposed ↔ Opposed check_99c123dc9228_15 f :=
  opposed_iff _ _
example : probes check_99c123dc9228_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第十八条（节选）　征地工作完成后，自然资源主管部门应当将征收或者征用承包地的情况抄告县级人民政府农村土地承包及承包合同管理机构。
阶段义务
-/
def check_48c22238d545_18 : Clause := .duty "征地工作完成后" "自然资源主管部门" "将征收或者征用承包地的情况抄告县级人民政府农村土地承包及承包合同管理机构"
theorem rule_48c22238d545_18 (f : Key → Fact) :
    evaluate check_48c22238d545_18 f = .opposed ↔ Opposed check_48c22238d545_18 f :=
  opposed_iff _ _
example : probes check_48c22238d545_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二十五条（节选）　协商、调解、仲裁、诉讼期间，双方当事人不得影响对方的正常生产。
阶段禁止
-/
def check_48c22238d545_25 : Clause := .ban "协商、调解、仲裁、诉讼期间" "双方当事人" "影响对方的正常生产"
theorem rule_48c22238d545_25 (f : Key → Fact) :
    evaluate check_48c22238d545_25 f = .opposed ↔ Opposed check_48c22238d545_25 f :=
  opposed_iff _ _
example : probes check_48c22238d545_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第六条（节选）　县级以上人民政府自然资源主管部门和乡镇人民政府、街道办事处在对上述场所建设项目依法进行建设项目用地规划许可或者设施农业用地备案时，应当征求农业农村主管部门的意见。
阶段义务
-/
def check_44f9854dd5e5_6 : Clause := .duty "县级以上人民政府自然资源主管部门和乡镇人民政府、街道办事处在对上述场所建设项目依法进行建设项目用地规划许可或者设施农业用地备案时" "" "征求农业农村主管部门的意见"
theorem rule_44f9854dd5e5_6 (f : Key → Fact) :
    evaluate check_44f9854dd5e5_6 f = .opposed ↔ Opposed check_44f9854dd5e5_6 f :=
  opposed_iff _ _
example : probes check_44f9854dd5e5_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十六条（节选）　人身安全保护令作出后，应当及时送达申请人和被申请人、申请人和被申请人居住地的公安机关、村（居）民委员会以及申请人和被申请人所在单位。
阶段义务
-/
def check_953d6b5ac9f7_16 : Clause := .duty "人身安全保护令作出后" "" "及时送达申请人和被申请人、申请人和被申请人居住地的公安机关、村（居）民委员会以及申请人和被申请人所在单位"
theorem rule_953d6b5ac9f7_16 (f : Key → Fact) :
    evaluate check_953d6b5ac9f7_16 f = .opposed ↔ Opposed check_953d6b5ac9f7_16 f :=
  opposed_iff _ _
example : probes check_953d6b5ac9f7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第六条（节选）　县级以上人民政府负责侨务工作的机构受理归侨、侨眷身份认定申请后，应当按照国家规定及时审核。
阶段义务
-/
def check_b1fc0502039e_6 : Clause := .duty "县级以上人民政府负责侨务工作的机构受理归侨、侨眷身份认定申请后" "" "按照国家规定及时审核"
theorem rule_b1fc0502039e_6 (f : Key → Fact) :
    evaluate check_b1fc0502039e_6 f = .opposed ↔ Opposed check_b1fc0502039e_6 f :=
  opposed_iff _ _
example : probes check_b1fc0502039e_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国慈善法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6c636190ff9
原文节选
第五条（节选）　受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时，求助人或者相关人员应当及时发布不再接受捐赠的信息。
阶段义务
-/
def check_6cf3778b243e_5 : Clause := .duty "受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时" "求助人或者相关人员" "及时发布不再接受捐赠的信息"
theorem rule_6cf3778b243e_5 (f : Key → Fact) :
    evaluate check_6cf3778b243e_5 f = .opposed ↔ Opposed check_6cf3778b243e_5 f :=
  opposed_iff _ _
example : probes check_6cf3778b243e_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第二十一条（节选）　工程建设项目施工和监理招标时，投标人应当按照国家和省有关规定配备相应的项目负责人和其他专业技术人员。
阶段义务
-/
def check_4067b4996b07_21 : Clause := .duty "工程建设项目施工和监理招标时" "投标人" "按照国家和省有关规定配备相应的项目负责人和其他专业技术人员"
theorem rule_4067b4996b07_21 (f : Key → Fact) :
    evaluate check_4067b4996b07_21 f = .opposed ↔ Opposed check_4067b4996b07_21 f :=
  opposed_iff _ _
example : probes check_4067b4996b07_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十条（节选）　游客数量达到景区最大承载量时，应当暂停游客进入景区。
阶段义务
-/
def check_bfc04408d493_20 : Clause := .duty "游客数量达到景区最大承载量时" "" "暂停游客进入景区"
theorem rule_bfc04408d493_20 (f : Key → Fact) :
    evaluate check_bfc04408d493_20 f = .opposed ↔ Opposed check_bfc04408d493_20 f :=
  opposed_iff _ _
example : probes check_bfc04408d493_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第二十二条（节选）　婴儿出生时，接生人员应当记录出生情况。
阶段义务
-/
def check_d836c11ece02_22 : Clause := .duty "婴儿出生时" "接生人员" "记录出生情况"
theorem rule_d836c11ece02_22 (f : Key → Fact) :
    evaluate check_d836c11ece02_22 f = .opposed ↔ Opposed check_d836c11ece02_22 f :=
  opposed_iff _ _
example : probes check_d836c11ece02_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第二十八条（节选）　进行医学技术鉴定时，必须有五名以上相关专业的鉴定人员参加。
阶段义务
-/
def check_d836c11ece02_28 : Clause := .duty "进行医学技术鉴定时" "" "有五名以上相关专业的鉴定人员参加"
theorem rule_d836c11ece02_28 (f : Key → Fact) :
    evaluate check_d836c11ece02_28 f = .opposed ↔ Opposed check_d836c11ece02_28 f :=
  opposed_iff _ _
example : probes check_d836c11ece02_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十条（节选）　劳动和社会保障行政部门审批（查）民办学校后，应当抄送同级教育行政部门备案。
阶段义务
-/
def check_72f84cd5052d_10 : Clause := .duty "劳动和社会保障行政部门审批（查）民办学校后" "" "抄送同级教育行政部门备案"
theorem rule_72f84cd5052d_10 (f : Key → Fact) :
    evaluate check_72f84cd5052d_10 f = .opposed ↔ Opposed check_72f84cd5052d_10 f :=
  opposed_iff _ _
example : probes check_72f84cd5052d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第八条（节选）　经批准的规划需要修改时，必须按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_85db4955626b_8 : Clause := .duty "经批准的规划需要修改时" "" "按照规划编制程序经原批准机关批准"
theorem rule_85db4955626b_8 (f : Key → Fact) :
    evaluate check_85db4955626b_8 f = .opposed ↔ Opposed check_85db4955626b_8 f :=
  opposed_iff _ _
example : probes check_85db4955626b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第七条（节选）　律师等从事法律服务工作的人员在提供法律服务过程中，应当结合工作开展法治宣传教育。
阶段义务
-/
def check_2eaf0377d442_7 : Clause := .duty "律师等从事法律服务工作的人员在提供法律服务过程中" "" "结合工作开展法治宣传教育"
theorem rule_2eaf0377d442_7 (f : Key → Fact) :
    evaluate check_2eaf0377d442_7 f = .opposed ↔ Opposed check_2eaf0377d442_7 f :=
  opposed_iff _ _
example : probes check_2eaf0377d442_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十八条（节选）　住房和城乡建设部门、消防救援机构在对建设工程进行消防验收、抽查或者消防安全检查时，建设单位应当提供消防产品来源的证明。
阶段义务
-/
def check_043552042f00_28 : Clause := .duty "住房和城乡建设部门、消防救援机构在对建设工程进行消防验收、抽查或者消防安全检查时" "建设单位" "提供消防产品来源的证明"
theorem rule_043552042f00_28 (f : Key → Fact) :
    evaluate check_043552042f00_28 f = .opposed ↔ Opposed check_043552042f00_28 f :=
  opposed_iff _ _
example : probes check_043552042f00_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第十七条（节选）　在项目设计、施工、验收、运营过程中，有关单位应当落实环境影响评价中确定的清洁生产措施。
阶段义务
-/
def check_60933b87521f_17 : Clause := .duty "在项目设计、施工、验收、运营过程中" "有关单位" "落实环境影响评价中确定的清洁生产措施"
theorem rule_60933b87521f_17 (f : Key → Fact) :
    evaluate check_60933b87521f_17 f = .opposed ↔ Opposed check_60933b87521f_17 f :=
  opposed_iff _ _
example : probes check_60933b87521f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第十八条（节选）　县级以上人民政府规划行政主管部门审批可能影响港口规划实施的建设项目时，应当听取港口管理机构的意见。
阶段义务
-/
def check_45418695b22d_18 : Clause := .duty "县级以上人民政府规划行政主管部门审批可能影响港口规划实施的建设项目时" "" "听取港口管理机构的意见"
theorem rule_45418695b22d_18 (f : Key → Fact) :
    evaluate check_45418695b22d_18 f = .opposed ↔ Opposed check_45418695b22d_18 f :=
  opposed_iff _ _
example : probes check_45418695b22d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十三条（节选）　公民无偿献血后，血站工作人员应当告知其献血数量并发给《无偿献血证》。
阶段义务
-/
def check_47a5c4ea0190_13 : Clause := .duty "公民无偿献血后" "血站工作人员" "告知其献血数量并发给《无偿献血证》"
theorem rule_47a5c4ea0190_13 (f : Key → Fact) :
    evaluate check_47a5c4ea0190_13 f = .opposed ↔ Opposed check_47a5c4ea0190_13 f :=
  opposed_iff _ _
example : probes check_47a5c4ea0190_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十九条（节选）　未经批准，任何单位和个人不得设立血站。
批准或同意等前提
-/
def check_47a5c4ea0190_19 : Clause := .ban "未经批准" "任何单位和个人" "设立血站"
theorem rule_47a5c4ea0190_19 (f : Key → Fact) :
    evaluate check_47a5c4ea0190_19 f = .opposed ↔ Opposed check_47a5c4ea0190_19 f :=
  opposed_iff _ _
example : probes check_47a5c4ea0190_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第十七条（节选）　矿山企业安全员发现矿山企业存在严重事故隐患或者危及职工安全的紧急险情时，应当立即报告矿长或者有关负责人。
阶段义务
-/
def check_fd41d37ee818_17 : Clause := .duty "矿山企业安全员发现矿山企业存在严重事故隐患或者危及职工安全的紧急险情时" "" "立即报告矿长或者有关负责人"
theorem rule_fd41d37ee818_17 (f : Key → Fact) :
    evaluate check_fd41d37ee818_17 f = .opposed ↔ Opposed check_fd41d37ee818_17 f :=
  opposed_iff _ _
example : probes check_fd41d37ee818_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第十八条（节选）　矿山安全生产监督管理部门和矿山企业主管部门接到报告后，应当按照国家有关规定上报。
阶段义务
-/
def check_fd41d37ee818_18 : Clause := .duty "矿山安全生产监督管理部门和矿山企业主管部门接到报告后" "" "按照国家有关规定上报"
theorem rule_fd41d37ee818_18 (f : Key → Fact) :
    evaluate check_fd41d37ee818_18 f = .opposed ↔ Opposed check_fd41d37ee818_18 f :=
  opposed_iff _ _
example : probes check_fd41d37ee818_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十九条（节选）　机动车遇非机动车、行人在道路上通行时，应当避让。
阶段义务
-/
def check_bd2f37a387fe_29 : Clause := .duty "机动车遇非机动车、行人在道路上通行时" "" "避让"
theorem rule_bd2f37a387fe_29 (f : Key → Fact) :
    evaluate check_bd2f37a387fe_29 f = .opposed ↔ Opposed check_bd2f37a387fe_29 f :=
  opposed_iff _ _
example : probes check_bd2f37a387fe_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第三十条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车时，应当提前一百米至五十米开启转向灯。
阶段义务
-/
def check_bd2f37a387fe_30 : Clause := .duty "机动车转弯、变更车道、超车、掉头、靠路边停车时" "" "提前一百米至五十米开启转向灯"
theorem rule_bd2f37a387fe_30 (f : Key → Fact) :
    evaluate check_bd2f37a387fe_30 f = .opposed ↔ Opposed check_bd2f37a387fe_30 f :=
  opposed_iff _ _
example : probes check_bd2f37a387fe_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十九条（节选）　机关、群众团体、事业组织的主要负责人在任期届满或者任期内办理调任、转任、免职、辞职、退休等事项前，应当按照国家和本省的规定接受任期经济责任审计。
阶段义务
-/
def check_eea4adf1c38c_19 : Clause := .duty "机关、群众团体、事业组织的主要负责人在任期届满或者任期内办理调任、转任、免职、辞职、退休等事项前" "" "按照国家和本省的规定接受任期经济责任审计"
theorem rule_eea4adf1c38c_19 (f : Key → Fact) :
    evaluate check_eea4adf1c38c_19 f = .opposed ↔ Opposed check_eea4adf1c38c_19 f :=
  opposed_iff _ _
example : probes check_eea4adf1c38c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障等有关部门对劳动法律法规执行情况进行专项检查时，应当邀请同级总工会参加。
阶段义务
-/
def check_e849a244c811_6 : Clause := .duty "县级以上人民政府人力资源社会保障等有关部门对劳动法律法规执行情况进行专项检查时" "" "邀请同级总工会参加"
theorem rule_e849a244c811_6 (f : Key → Fact) :
    evaluate check_e849a244c811_6 f = .opposed ↔ Opposed check_e849a244c811_6 f :=
  opposed_iff _ _
example : probes check_e849a244c811_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第十四条（节选）　工会通过实地调查、网络巡查、风险排查等方式发现问题线索后，应当依法作出处理。
阶段义务
-/
def check_e849a244c811_14 : Clause := .duty "工会通过实地调查、网络巡查、风险排查等方式发现问题线索后" "" "依法作出处理"
theorem rule_e849a244c811_14 (f : Key → Fact) :
    evaluate check_e849a244c811_14 f = .opposed ↔ Opposed check_e849a244c811_14 f :=
  opposed_iff _ _
example : probes check_e849a244c811_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十六条（节选）　建设工程竣工后，工程施工单位应当按照国家和省规定的定额、标准以及双方签订的合同及时编制工程竣工决算文件。
阶段义务
-/
def check_67368b9b6757_26 : Clause := .duty "建设工程竣工后" "工程施工单位" "按照国家和省规定的定额、标准以及双方签订的合同及时编制工程竣工决算文件"
theorem rule_67368b9b6757_26 (f : Key → Fact) :
    evaluate check_67368b9b6757_26 f = .opposed ↔ Opposed check_67368b9b6757_26 f :=
  opposed_iff _ _
example : probes check_67368b9b6757_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十二条（节选）　未经原勘察设计单位同意，任何单位和个人不得套用、抄袭、复制或者盗用、盗卖。
批准或同意等前提
-/
def check_3a45e4edce13_32 : Clause := .ban "未经原勘察设计单位同意" "任何单位和个人" "套用、抄袭、复制或者盗用、盗卖"
theorem rule_3a45e4edce13_32 (f : Key → Fact) :
    evaluate check_3a45e4edce13_32 f = .opposed ↔ Opposed check_3a45e4edce13_32 f :=
  opposed_iff _ _
example : probes check_3a45e4edce13_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第十二条（节选）　建设单位在办理房屋产权登记时，应当出具房屋建筑工程竣工验收备案证明。
阶段义务
-/
def check_c7d028f60503_12 : Clause := .duty "建设单位在办理房屋产权登记时" "" "出具房屋建筑工程竣工验收备案证明"
theorem rule_c7d028f60503_12 (f : Key → Fact) :
    evaluate check_c7d028f60503_12 f = .opposed ↔ Opposed check_c7d028f60503_12 f :=
  opposed_iff _ _
example : probes check_c7d028f60503_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十三条（节选）　执法人员进入施工现场检查时，应当遵守施工现场安全管理规定。
阶段义务
-/
def check_c7d028f60503_33 : Clause := .duty "执法人员进入施工现场检查时" "" "遵守施工现场安全管理规定"
theorem rule_c7d028f60503_33 (f : Key → Fact) :
    evaluate check_c7d028f60503_33 f = .opposed ↔ Opposed check_c7d028f60503_33 f :=
  opposed_iff _ _
example : probes check_c7d028f60503_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十五条（节选）　进行体格检查工作前，卫生行政部门应当组织参加体格检查工作的医务人员进行体格检查标准等内容的培训。
阶段义务
-/
def check_aee67845f267_15 : Clause := .duty "进行体格检查工作前" "卫生行政部门" "组织参加体格检查工作的医务人员进行体格检查标准等内容的培训"
theorem rule_aee67845f267_15 (f : Key → Fact) :
    evaluate check_aee67845f267_15 f = .opposed ↔ Opposed check_aee67845f267_15 f :=
  opposed_iff _ _
example : probes check_aee67845f267_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十八条（节选）　进行政治审查工作前，公安机关应当组织参加政治审查工作的人员进行政治审查业务培训。
阶段义务
-/
def check_aee67845f267_18 : Clause := .duty "进行政治审查工作前" "公安机关" "组织参加政治审查工作的人员进行政治审查业务培训"
theorem rule_aee67845f267_18 (f : Key → Fact) :
    evaluate check_aee67845f267_18 f = .opposed ↔ Opposed check_aee67845f267_18 f :=
  opposed_iff _ _
example : probes check_aee67845f267_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十一条（节选）　征兵工作人员向有关单位或者个人了解应征公民情况时，有关单位、个人必须如实提供。
阶段义务
-/
def check_aee67845f267_21 : Clause := .duty "征兵工作人员向有关单位或者个人了解应征公民情况时" "有关单位、个人" "如实提供"
theorem rule_aee67845f267_21 (f : Key → Fact) :
    evaluate check_aee67845f267_21 f = .opposed ↔ Opposed check_aee67845f267_21 f :=
  opposed_iff _ _
example : probes check_aee67845f267_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第十条（节选）　少数民族人口较多的乡、镇在制定和实施经济社会发展规划时，应当照顾少数民族的特点和需要。
阶段义务
-/
def check_1f3a8252a692_10 : Clause := .duty "少数民族人口较多的乡、镇在制定和实施经济社会发展规划时" "" "照顾少数民族的特点和需要"
theorem rule_1f3a8252a692_10 (f : Key → Fact) :
    evaluate check_1f3a8252a692_10 f = .opposed ↔ Opposed check_1f3a8252a692_10 f :=
  opposed_iff _ _
example : probes check_1f3a8252a692_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第十四条（节选）　有关部门收到意见、建议或者接到投诉举报后，应当在规定的时限内核实处理并予以答复。
阶段义务
-/
def check_16f71831bde0_14 : Clause := .duty "有关部门收到意见、建议或者接到投诉举报后" "" "在规定的时限内核实处理并予以答复"
theorem rule_16f71831bde0_14 (f : Key → Fact) :
    evaluate check_16f71831bde0_14 f = .opposed ↔ Opposed check_16f71831bde0_14 f :=
  opposed_iff _ _
example : probes check_16f71831bde0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第十二条（节选）　价格主管部门在制定或者调整服务价格时，应当充分考虑听证会提出的合理意见。
阶段义务
-/
def check_5b96e9738f0e_12 : Clause := .duty "价格主管部门在制定或者调整服务价格时" "" "充分考虑听证会提出的合理意见"
theorem rule_5b96e9738f0e_12 (f : Key → Fact) :
    evaluate check_5b96e9738f0e_12 f = .opposed ↔ Opposed check_5b96e9738f0e_12 f :=
  opposed_iff _ _
example : probes check_5b96e9738f0e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第十八条（节选）　未经省级以上人民政府林业主管部门批准，不得在非疫区开展检疫性林业有害生物研究。
批准或同意等前提
-/
def check_0dada6e1046a_18 : Clause := .ban "未经省级以上人民政府林业主管部门批准" "" "在非疫区开展检疫性林业有害生物研究"
theorem rule_0dada6e1046a_18 (f : Key → Fact) :
    evaluate check_0dada6e1046a_18 f = .opposed ↔ Opposed check_0dada6e1046a_18 f :=
  opposed_iff _ _
example : probes check_0dada6e1046a_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十一条（节选）　发生林业有害生物疫情时，防治检疫机构应当在木材流通场所、苗木集散地、车站、港口和市场等地设立临时检疫点检疫。
阶段义务
-/
def check_0dada6e1046a_21 : Clause := .duty "发生林业有害生物疫情时" "防治检疫机构" "在木材流通场所、苗木集散地、车站、港口和市场等地设立临时检疫点检疫"
theorem rule_0dada6e1046a_21 (f : Key → Fact) :
    evaluate check_0dada6e1046a_21 f = .opposed ↔ Opposed check_0dada6e1046a_21 f :=
  opposed_iff _ _
example : probes check_0dada6e1046a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第七条（节选）　未经批准，不得擅自设立森林公园。
批准或同意等前提
-/
def check_38973eedc423_7 : Clause := .ban "未经批准" "" "擅自设立森林公园"
theorem rule_38973eedc423_7 (f : Key → Fact) :
    evaluate check_38973eedc423_7 f = .opposed ↔ Opposed check_38973eedc423_7 f :=
  opposed_iff _ _
example : probes check_38973eedc423_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第十三条（节选）　农业生产经营者采用化学防治技术时，应当使用高效、低毒、低残留农药。
阶段义务
-/
def check_3b05063f65c1_13 : Clause := .duty "农业生产经营者采用化学防治技术时" "" "使用高效、低毒、低残留农药"
theorem rule_3b05063f65c1_13 (f : Key → Fact) :
    evaluate check_3b05063f65c1_13 f = .opposed ↔ Opposed check_3b05063f65c1_13 f :=
  opposed_iff _ _
example : probes check_3b05063f65c1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第八条（节选）　经批准的水能资源开发利用规划需要调整和修改时，必须按照规划编制程序经原批准机关批准并向社会公布。
阶段义务
-/
def check_f565fc4ebdf5_8 : Clause := .duty "经批准的水能资源开发利用规划需要调整和修改时" "" "按照规划编制程序经原批准机关批准并向社会公布"
theorem rule_f565fc4ebdf5_8 (f : Key → Fact) :
    evaluate check_f565fc4ebdf5_8 f = .opposed ↔ Opposed check_f565fc4ebdf5_8 f :=
  opposed_iff _ _
example : probes check_f565fc4ebdf5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第十条（节选）　县级以上人民政府有关部门在水能资源开发利用项目立项审批或者核准前，应当征求同级人民政府水利、自然资源、生态环境、交通运输、农业农村、林业等有关部门的意见。
阶段义务
-/
def check_f565fc4ebdf5_10 : Clause := .duty "县级以上人民政府有关部门在水能资源开发利用项目立项审批或者核准前" "" "征求同级人民政府水利、自然资源、生态环境、交通运输、农业农村、林业等有关部门的意见"
theorem rule_f565fc4ebdf5_10 (f : Key → Fact) :
    evaluate check_f565fc4ebdf5_10 f = .opposed ↔ Opposed check_f565fc4ebdf5_10 f :=
  opposed_iff _ _
example : probes check_f565fc4ebdf5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第十二条（节选）　省人民政府定期向省人民代表大会或者其常务委员会报告本级人民政府长江流域生态环境保护和修复工作情况时，应当将洞庭湖保护工作情况作为重点报告内容。
阶段义务
-/
def check_d5d34d1941fb_12 : Clause := .duty "省人民政府定期向省人民代表大会或者其常务委员会报告本级人民政府长江流域生态环境保护和修复工作情况时" "" "将洞庭湖保护工作情况作为重点报告内容"
theorem rule_d5d34d1941fb_12 (f : Key → Fact) :
    evaluate check_d5d34d1941fb_12 f = .opposed ↔ Opposed check_d5d34d1941fb_12 f :=
  opposed_iff _ _
example : probes check_d5d34d1941fb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十二条（节选）　经批准的水量分配方案需修改或调整时，应当按照方案制定程序经原批准机关批准。
阶段义务
-/
def check_d5d34d1941fb_32 : Clause := .duty "经批准的水量分配方案需修改或调整时" "" "按照方案制定程序经原批准机关批准"
theorem rule_d5d34d1941fb_32 (f : Key → Fact) :
    evaluate check_d5d34d1941fb_32 f = .opposed ↔ Opposed check_d5d34d1941fb_32 f :=
  opposed_iff _ _
example : probes check_d5d34d1941fb_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十六条（节选）　经营者在消费者购买商品或者接受服务遇到危险时，应当及时采取必要的救助措施。
阶段义务
-/
def check_9719d3949c56_16 : Clause := .duty "经营者在消费者购买商品或者接受服务遇到危险时" "" "及时采取必要的救助措施"
theorem rule_9719d3949c56_16 (f : Key → Fact) :
    evaluate check_9719d3949c56_16 f = .opposed ↔ Opposed check_9719d3949c56_16 f :=
  opposed_iff _ _
example : probes check_9719d3949c56_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十一条（节选）　价格变动时，应当及时调整价签。
阶段义务
-/
def check_9719d3949c56_21 : Clause := .duty "价格变动时" "" "及时调整价签"
theorem rule_9719d3949c56_21 (f : Key → Fact) :
    evaluate check_9719d3949c56_21 f = .opposed ↔ Opposed check_9719d3949c56_21 f :=
  opposed_iff _ _
example : probes check_9719d3949c56_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第十八条（节选）　价格鉴证机构受理价格鉴证委托后，应当指定两名以上价格鉴证人员承办价格鉴证事务。
阶段义务
-/
def check_1e5077812212_18 : Clause := .duty "价格鉴证机构受理价格鉴证委托后" "" "指定两名以上价格鉴证人员承办价格鉴证事务"
theorem rule_1e5077812212_18 (f : Key → Fact) :
    evaluate check_1e5077812212_18 f = .opposed ↔ Opposed check_1e5077812212_18 f :=
  opposed_iff _ _
example : probes check_1e5077812212_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第十一条（节选）　当水位出现异常时，湿地所在地县级以上人民政府林业、水行政主管部门应当采取恢复合理水位的相应措施。
阶段义务
-/
def check_9e7caa90ef8e_11 : Clause := .duty "当水位出现异常时" "湿地所在地县级以上人民政府林业、水行政主管部门" "采取恢复合理水位的相应措施"
theorem rule_9e7caa90ef8e_11 (f : Key → Fact) :
    evaluate check_9e7caa90ef8e_11 f = .opposed ↔ Opposed check_9e7caa90ef8e_11 f :=
  opposed_iff _ _
example : probes check_9e7caa90ef8e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第九条（节选）　燃气工程竣工后，建设单位应当将其安全等设施依法报经有关部门验收。
阶段义务
-/
def check_f34796336f02_9 : Clause := .duty "燃气工程竣工后" "建设单位" "将其安全等设施依法报经有关部门验收"
theorem rule_f34796336f02_9 (f : Key → Fact) :
    evaluate check_f34796336f02_9 f = .opposed ↔ Opposed check_f34796336f02_9 f :=
  opposed_iff _ _
example : probes check_f34796336f02_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第二十六条（节选）　新建物业交付使用前，建设单位和前期物业服务企业应当进行物业承接现场查验。
阶段义务
-/
def check_f6cb45b649f8_26 : Clause := .duty "新建物业交付使用前" "建设单位和前期物业服务企业" "进行物业承接现场查验"
theorem rule_f6cb45b649f8_26 (f : Key → Fact) :
    evaluate check_f6cb45b649f8_26 f = .opposed ↔ Opposed check_f6cb45b649f8_26 f :=
  opposed_iff _ _
example : probes check_f6cb45b649f8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十三条（节选）　医疗急救机构专业人员到达救护现场后，应当向救助人了解受助人的状况和已采取的救护措施等情况。
阶段义务
-/
def check_8d908d3a1c8b_13 : Clause := .duty "医疗急救机构专业人员到达救护现场后" "" "向救助人了解受助人的状况和已采取的救护措施等情况"
theorem rule_8d908d3a1c8b_13 (f : Key → Fact) :
    evaluate check_8d908d3a1c8b_13 f = .opposed ↔ Opposed check_8d908d3a1c8b_13 f :=
  opposed_iff _ _
example : probes check_8d908d3a1c8b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第七条（节选）　县级以上人民政府自然资源主管部门在对生猪屠宰建设项目依法进行规划选址和用地规划许可时，应当征求农业农村、生态环境等有关部门的意见。
阶段义务
-/
def check_05bbd60d7081_7 : Clause := .duty "县级以上人民政府自然资源主管部门在对生猪屠宰建设项目依法进行规划选址和用地规划许可时" "" "征求农业农村、生态环境等有关部门的意见"
theorem rule_05bbd60d7081_7 (f : Key → Fact) :
    evaluate check_05bbd60d7081_7 f = .opposed ↔ Opposed check_05bbd60d7081_7 f :=
  opposed_iff _ _
example : probes check_05bbd60d7081_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第十三条（节选）　未经批准，任何单位或者个人不得将清单外事项交网格化服务管理人员办理。
批准或同意等前提
-/
def check_e4aae208fec7_13 : Clause := .ban "未经批准" "任何单位或者个人" "将清单外事项交网格化服务管理人员办理"
theorem rule_e4aae208fec7_13 (f : Key → Fact) :
    evaluate check_e4aae208fec7_13 f = .opposed ↔ Opposed check_e4aae208fec7_13 f :=
  opposed_iff _ _
example : probes check_e4aae208fec7_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第十七条（节选）　县级以上人民政府及其相关部门在组织编制国民经济和社会发展规划、国土空间规划、乡村振兴规划、文化和旅游发展规划等规划时，应当体现红色资源保护和利用的要求。
阶段义务
-/
def check_01b09441d620_17 : Clause := .duty "县级以上人民政府及其相关部门在组织编制国民经济和社会发展规划、国土空间规划、乡村振兴规划、文化和旅游发展规划等规划时" "" "体现红色资源保护和利用的要求"
theorem rule_01b09441d620_17 (f : Key → Fact) :
    evaluate check_01b09441d620_17 f = .opposed ↔ Opposed check_01b09441d620_17 f :=
  opposed_iff _ _
example : probes check_01b09441d620_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第十条（节选）　在土地出让或者划拨时，县级以上人民政府自然资源主管部门应当将绿色建筑等级、绿色建造方式纳入国有土地使用权出让合同或者建设用地预审与选址意见书。
阶段义务
-/
def check_373c4c22b665_10 : Clause := .duty "在土地出让或者划拨时" "县级以上人民政府自然资源主管部门" "将绿色建筑等级、绿色建造方式纳入国有土地使用权出让合同或者建设用地预审与选址意见书"
theorem rule_373c4c22b665_10 (f : Key → Fact) :
    evaluate check_373c4c22b665_10 f = .opposed ↔ Opposed check_373c4c22b665_10 f :=
  opposed_iff _ _
example : probes check_373c4c22b665_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第十九条（节选）　城建档案管理机构在签收档案资料时，应当对竣工验收报告中绿色建筑相关资料的完备性进行查验。
阶段义务
-/
def check_373c4c22b665_19 : Clause := .duty "城建档案管理机构在签收档案资料时" "" "对竣工验收报告中绿色建筑相关资料的完备性进行查验"
theorem rule_373c4c22b665_19 (f : Key → Fact) :
    evaluate check_373c4c22b665_19 f = .opposed ↔ Opposed check_373c4c22b665_19 f :=
  opposed_iff _ _
example : probes check_373c4c22b665_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第十八条（节选）　涉及耕地质量建设的项目立项前，项目主管单位应当组织有农业行政主管部门参加的可行性论证。
阶段义务
-/
def check_76716ab7445e_18 : Clause := .duty "涉及耕地质量建设的项目立项前" "项目主管单位" "组织有农业行政主管部门参加的可行性论证"
theorem rule_76716ab7445e_18 (f : Key → Fact) :
    evaluate check_76716ab7445e_18 f = .opposed ↔ Opposed check_76716ab7445e_18 f :=
  opposed_iff _ _
example : probes check_76716ab7445e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第二十一条（节选）　涉及耕地质量建设的项目竣工验收前，应当由农业行政主管部门出具耕地质量验收报告。
阶段义务
-/
def check_76716ab7445e_21 : Clause := .duty "涉及耕地质量建设的项目竣工验收前" "" "由农业行政主管部门出具耕地质量验收报告"
theorem rule_76716ab7445e_21 (f : Key → Fact) :
    evaluate check_76716ab7445e_21 f = .opposed ↔ Opposed check_76716ab7445e_21 f :=
  opposed_iff _ _
example : probes check_76716ab7445e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第二十条（节选）　通信业务经营者在为用户办理入网、变更、注销等手续时，应当根据国家相关要求签订通信服务协议。
阶段义务
-/
def check_7fc5fe70fe96_20 : Clause := .duty "通信业务经营者在为用户办理入网、变更、注销等手续时" "" "根据国家相关要求签订通信服务协议"
theorem rule_7fc5fe70fe96_20 (f : Key → Fact) :
    evaluate check_7fc5fe70fe96_20 f = .opposed ↔ Opposed check_7fc5fe70fe96_20 f :=
  opposed_iff _ _
example : probes check_7fc5fe70fe96_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第二十一条（节选）　通信业务经营者对固定语音、移动语音、短信息、固定宽带、移动数据等业务进行组合销售时，应当另行提供单项业务服务。
阶段义务
-/
def check_7fc5fe70fe96_21 : Clause := .duty "通信业务经营者对固定语音、移动语音、短信息、固定宽带、移动数据等业务进行组合销售时" "" "另行提供单项业务服务"
theorem rule_7fc5fe70fe96_21 (f : Key → Fact) :
    evaluate check_7fc5fe70fe96_21 f = .opposed ↔ Opposed check_7fc5fe70fe96_21 f :=
  opposed_iff _ _
example : probes check_7fc5fe70fe96_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第二十八条（节选）　省通用航空服务机构、飞行服务站收到通用航空器告警、遇险情况报告或者信号后，应当立即通报相关救援协调单位并协助相关部门开展搜救。
阶段义务
-/
def check_32d2c9be3bea_28 : Clause := .duty "省通用航空服务机构、飞行服务站收到通用航空器告警、遇险情况报告或者信号后" "" "立即通报相关救援协调单位并协助相关部门开展搜救"
theorem rule_32d2c9be3bea_28 (f : Key → Fact) :
    evaluate check_32d2c9be3bea_28 f = .opposed ↔ Opposed check_32d2c9be3bea_28 f :=
  opposed_iff _ _
example : probes check_32d2c9be3bea_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第二十八条（节选）　未经许可，任何单位和个人不得经营快递业务。
批准或同意等前提
-/
def check_02f218506635_28 : Clause := .ban "未经许可" "任何单位和个人" "经营快递业务"
theorem rule_02f218506635_28 (f : Key → Fact) :
    evaluate check_02f218506635_28 f = .opposed ↔ Opposed check_02f218506635_28 f :=
  opposed_iff _ _
example : probes check_02f218506635_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第四条（节选）　绿心规划制定或者修改后，省人民政府应当在两个月内报省人民代表大会常务委员会备案。
阶段义务
-/
def check_a82c2c0dc2e1_4 : Clause := .duty "绿心规划制定或者修改后" "省人民政府" "在两个月内报省人民代表大会常务委员会备案"
theorem rule_a82c2c0dc2e1_4 (f : Key → Fact) :
    evaluate check_a82c2c0dc2e1_4 f = .opposed ↔ Opposed check_a82c2c0dc2e1_4 f :=
  opposed_iff _ _
example : probes check_a82c2c0dc2e1_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第十七条（节选）　韶山市人民政府接到检举、控告后，应当及时组织调查、处理。
阶段义务
-/
def check_0810c7e216df_17 : Clause := .duty "韶山市人民政府接到检举、控告后" "" "及时组织调查、处理"
theorem rule_0810c7e216df_17 (f : Key → Fact) :
    evaluate check_0810c7e216df_17 f = .opposed ↔ Opposed check_0810c7e216df_17 f :=
  opposed_iff _ _
example : probes check_0810c7e216df_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第六条（节选）　县级以上人民政府在出台事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大财政政策前，应当向本级人民代表大会常务委员会报告。
阶段义务
-/
def check_7f6c61f49d03_6 : Clause := .duty "县级以上人民政府在出台事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大财政政策前" "" "向本级人民代表大会常务委员会报告"
theorem rule_7f6c61f49d03_6 (f : Key → Fact) :
    evaluate check_7f6c61f49d03_6 f = .opposed ↔ Opposed check_7f6c61f49d03_6 f :=
  opposed_iff _ _
example : probes check_7f6c61f49d03_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第三十一条（节选）　县级以上人民代表大会财政经济委员会在对政府预算草案初步方案、预算调整初步方案、决算草案进行初步审查时，应当将地方政府债务作为审查的重要内容。
阶段义务
-/
def check_7f6c61f49d03_31 : Clause := .duty "县级以上人民代表大会财政经济委员会在对政府预算草案初步方案、预算调整初步方案、决算草案进行初步审查时" "" "将地方政府债务作为审查的重要内容"
theorem rule_7f6c61f49d03_31 (f : Key → Fact) :
    evaluate check_7f6c61f49d03_31 f = .opposed ↔ Opposed check_7f6c61f49d03_31 f :=
  opposed_iff _ _
example : probes check_7f6c61f49d03_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第四十一条（节选）　县级以上人民政府审计机关在制定年度审计项目计划时，应当征求本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见。
阶段义务
-/
def check_7f6c61f49d03_41 : Clause := .duty "县级以上人民政府审计机关在制定年度审计项目计划时" "" "征求本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见"
theorem rule_7f6c61f49d03_41 (f : Key → Fact) :
    evaluate check_7f6c61f49d03_41 f = .opposed ↔ Opposed check_7f6c61f49d03_41 f :=
  opposed_iff _ _
example : probes check_7f6c61f49d03_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十五条（节选）　风景名胜区规划经批准后，应当由风景名胜区所在地县级人民政府或者风景名胜区管理机构向社会公布。
阶段义务
-/
def check_5c502569772d_15 : Clause := .duty "风景名胜区规划经批准后" "" "由风景名胜区所在地县级人民政府或者风景名胜区管理机构向社会公布"
theorem rule_5c502569772d_15 (f : Key → Fact) :
    evaluate check_5c502569772d_15 f = .opposed ↔ Opposed check_5c502569772d_15 f :=
  opposed_iff _ _
example : probes check_5c502569772d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第三十条（节选）　有关部门接到报告后，应当根据食品安全事故应急预案进行处理。
阶段义务
-/
def check_8f5076f2d086_30 : Clause := .duty "有关部门接到报告后" "" "根据食品安全事故应急预案进行处理"
theorem rule_8f5076f2d086_30 (f : Key → Fact) :
    evaluate check_8f5076f2d086_30 f = .opposed ↔ Opposed check_8f5076f2d086_30 f :=
  opposed_iff _ _
example : probes check_8f5076f2d086_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第五十四条（节选）　影响车辆正常通行的情况消除后，公安机关交通管理部门应当及时开通高速公路并向社会公告。
阶段义务
-/
def check_d85874de50f2_54 : Clause := .duty "影响车辆正常通行的情况消除后" "公安机关交通管理部门" "及时开通高速公路并向社会公告"
theorem rule_d85874de50f2_54 (f : Key → Fact) :
    evaluate check_d85874de50f2_54 f = .opposed ↔ Opposed check_d85874de50f2_54 f :=
  opposed_iff _ _
example : probes check_d85874de50f2_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
