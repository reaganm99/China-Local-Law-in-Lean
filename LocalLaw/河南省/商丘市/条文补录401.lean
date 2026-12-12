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

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第十七条（节选）　任何单位和个人使用归德府古城标识、标志的，应当由商丘市人民政府或者其指定机构依照有关规定授权。
条件义务
-/
def check_a385226236e7_17 : Clause := .duty "任何单位和个人使用归德府古城标识、标志的" "" "由商丘市人民政府或者其指定机构依照有关规定授权"
theorem rule_a385226236e7_17 (f : Key → Fact) :
    evaluate check_a385226236e7_17 f = .opposed ↔ Opposed check_a385226236e7_17 f :=
  opposed_iff _ _
example : probes check_a385226236e7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十条（节选）　财政部门应当按照规定将公办中小学校、幼儿园建设资金列入预算，并及时足额拨付到位。
并列义务
-/
def check_66a9bb86ca12_20 : Clause := .both "财政部门" "按照规定将公办中小学校、幼儿园建设资金列入预算" "及时足额拨付到位"
theorem rule_66a9bb86ca12_20 (f : Key → Fact) :
    evaluate check_66a9bb86ca12_20 f = .opposed ↔ Opposed check_66a9bb86ca12_20 f :=
  opposed_iff _ _
example : probes check_66a9bb86ca12_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十九条（节选）　政府组织建设的，市、县（市）、区人民政府应当统筹建设用地和建设费用。
条件义务
-/
def check_66a9bb86ca12_29 : Clause := .duty "政府组织建设的" "市、县（市）、区人民政府" "统筹建设用地和建设费用"
theorem rule_66a9bb86ca12_29 (f : Key → Fact) :
    evaluate check_66a9bb86ca12_29 f = .opposed ↔ Opposed check_66a9bb86ca12_29 f :=
  opposed_iff _ _
example : probes check_66a9bb86ca12_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第十条（节选）　因建设或者其他活动对城区河道及其配套设施造成损害或者造成河道淤积、堵塞的，建设单位或者活动组织单位应当承担修复、清淤或者赔偿责任。
条件义务
-/
def check_dc52aa856450_10 : Clause := .duty "因建设或者其他活动对城区河道及其配套设施造成损害或者造成河道淤积、堵塞的" "建设单位或者活动组织单位" "承担修复、清淤或者赔偿责任"
theorem rule_dc52aa856450_10 (f : Key → Fact) :
    evaluate check_dc52aa856450_10 f = .opposed ↔ Opposed check_dc52aa856450_10 f :=
  opposed_iff _ _
example : probes check_dc52aa856450_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第十二条（节选）　在城区河道新建、改建、扩建雨水排水口的，应当经水行政主管部门同意。
条件义务
-/
def check_dc52aa856450_12 : Clause := .duty "在城区河道新建、改建、扩建雨水排水口的" "" "经水行政主管部门同意"
theorem rule_dc52aa856450_12 (f : Key → Fact) :
    evaluate check_dc52aa856450_12 f = .opposed ↔ Opposed check_dc52aa856450_12 f :=
  opposed_iff _ _
example : probes check_dc52aa856450_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第八条（节选）　工作人员有变动的，应当及时调整、补充。
条件义务
-/
def check_b7bcab7ca50f_8 : Clause := .duty "工作人员有变动的" "" "及时调整、补充"
theorem rule_b7bcab7ca50f_8 (f : Key → Fact) :
    evaluate check_b7bcab7ca50f_8 f = .opposed ↔ Opposed check_b7bcab7ca50f_8 f :=
  opposed_iff _ _
example : probes check_b7bcab7ca50f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第十三条（节选）　已建居民住宅未达到水表出户、一户一表、计量到户要求的，市、县（市）人民政府应当组织城市供水行政主管部门、城市公共供水企业编制改造计划并实施。
条件义务
-/
def check_ec39fe8976c3_13 : Clause := .duty "已建居民住宅未达到水表出户、一户一表、计量到户要求的" "市、县（市）人民政府" "组织城市供水行政主管部门、城市公共供水企业编制改造计划并实施"
theorem rule_ec39fe8976c3_13 (f : Key → Fact) :
    evaluate check_ec39fe8976c3_13 f = .opposed ↔ Opposed check_ec39fe8976c3_13 f :=
  opposed_iff _ _
example : probes check_ec39fe8976c3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第二十三条（节选）　市、县（市）人民政府城市供水行政主管部门应当每年定期开展供水水质督察工作，并将督察结果报本级人民政府和上一级城市供水行政主管部门。
并列义务
-/
def check_ec39fe8976c3_23 : Clause := .both "市、县（市）人民政府城市供水行政主管部门" "每年定期开展供水水质督察工作" "将督察结果报本级人民政府和上一级城市供水行政主管部门"
theorem rule_ec39fe8976c3_23 (f : Key → Fact) :
    evaluate check_ec39fe8976c3_23 f = .opposed ↔ Opposed check_ec39fe8976c3_23 f :=
  opposed_iff _ _
example : probes check_ec39fe8976c3_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第三十四条（节选）　新建、改建、扩建的建筑物对水压要求超过城市公共供水管网水压标准的，应当配套建设二次供水设施。
条件义务
-/
def check_ec39fe8976c3_34 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市公共供水管网水压标准的" "" "配套建设二次供水设施"
theorem rule_ec39fe8976c3_34 (f : Key → Fact) :
    evaluate check_ec39fe8976c3_34 f = .opposed ↔ Opposed check_ec39fe8976c3_34 f :=
  opposed_iff _ _
example : probes check_ec39fe8976c3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二十八条（节选）　留有联系方式的，电信运营企业应当配合市容环境卫生行政主管部门查处。
条件义务
-/
def check_a6c9aa1e22f1_28 : Clause := .duty "留有联系方式的" "电信运营企业" "配合市容环境卫生行政主管部门查处"
theorem rule_a6c9aa1e22f1_28 (f : Key → Fact) :
    evaluate check_a6c9aa1e22f1_28 f = .opposed ↔ Opposed check_a6c9aa1e22f1_28 f :=
  opposed_iff _ _
example : probes check_a6c9aa1e22f1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第二十三条（节选）　因建筑改造、设备检修等需要临时停用共用消防设施的，应当采取有效措施确保消防安全。
条件义务
-/
def check_a8c97fc4fc55_23 : Clause := .duty "因建筑改造、设备检修等需要临时停用共用消防设施的" "" "采取有效措施确保消防安全"
theorem rule_a8c97fc4fc55_23 (f : Key → Fact) :
    evaluate check_a8c97fc4fc55_23 f = .opposed ↔ Opposed check_a8c97fc4fc55_23 f :=
  opposed_iff _ _
example : probes check_a8c97fc4fc55_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第二十五条（节选）　设计用途为餐厅、厨房、卫生间、阳台、过厅、过道、地下储藏室等其他非居住空间的，不得出租供人员居住。
条件禁止
-/
def check_a8c97fc4fc55_25 : Clause := .ban "设计用途为餐厅、厨房、卫生间、阳台、过厅、过道、地下储藏室等其他非居住空间的" "" "出租供人员居住"
theorem rule_a8c97fc4fc55_25 (f : Key → Fact) :
    evaluate check_a8c97fc4fc55_25 f = .opposed ↔ Opposed check_a8c97fc4fc55_25 f :=
  opposed_iff _ _
example : probes check_a8c97fc4fc55_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第三十二条（节选）　受理举报、投诉的部门应当依法及时处理和答复，并为举报、投诉人保密。
并列义务
-/
def check_441ce5c388cc_32 : Clause := .both "受理举报、投诉的部门" "依法及时处理和答复" "为举报、投诉人保密"
theorem rule_441ce5c388cc_32 (f : Key → Fact) :
    evaluate check_441ce5c388cc_32 f = .opposed ↔ Opposed check_441ce5c388cc_32 f :=
  opposed_iff _ _
example : probes check_441ce5c388cc_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第七条（节选）　市、县（市）、区人民政府应当按照国家规定的标准划定气象探测环境保护范围，并编制气象探测环境保护专项规划。
并列义务
-/
def check_ee5e55183f5b_7 : Clause := .both "市、县（市）、区人民政府" "按照国家规定的标准划定气象探测环境保护范围" "编制气象探测环境保护专项规划"
theorem rule_ee5e55183f5b_7 (f : Key → Fact) :
    evaluate check_ee5e55183f5b_7 f = .opposed ↔ Opposed check_ee5e55183f5b_7 f :=
  opposed_iff _ _
example : probes check_ee5e55183f5b_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十二条（节选）　雷电防护装置经检测不合格的，应当限期整改。
条件义务
-/
def check_ee5e55183f5b_12 : Clause := .duty "雷电防护装置经检测不合格的" "" "限期整改"
theorem rule_ee5e55183f5b_12 (f : Key → Fact) :
    evaluate check_ee5e55183f5b_12 f = .opposed ↔ Opposed check_ee5e55183f5b_12 f :=
  opposed_iff _ _
example : probes check_ee5e55183f5b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十四条（节选）　现有气象监测设施达不到标准的，应当限期改造。
条件义务
-/
def check_ee5e55183f5b_14 : Clause := .duty "现有气象监测设施达不到标准的" "" "限期改造"
theorem rule_ee5e55183f5b_14 (f : Key → Fact) :
    evaluate check_ee5e55183f5b_14 f = .opposed ↔ Opposed check_ee5e55183f5b_14 f :=
  opposed_iff _ _
example : probes check_ee5e55183f5b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第二十三条（节选）　因交通、水利等基础设施建设确需占用黄河故道湿地的，建设单位应当制定相应的湿地保护方案。
条件义务
-/
def check_7594c013bc0d_23 : Clause := .duty "因交通、水利等基础设施建设确需占用黄河故道湿地的" "建设单位" "制定相应的湿地保护方案"
theorem rule_7594c013bc0d_23 (f : Key → Fact) :
    evaluate check_7594c013bc0d_23 f = .opposed ↔ Opposed check_7594c013bc0d_23 f :=
  opposed_iff _ _
example : probes check_7594c013bc0d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
