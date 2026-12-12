import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第十六条（节选）　未选聘物业服务人的，应当报送街道办事处、乡镇人民政府。
分句条件义务
-/
def check_03e880ae9453_16 : Branch := ⟨.d, "未选聘物业服务人的", "", "报送街道办事处、乡镇人民政府", ""⟩
theorem rule_03e880ae9453_16 (e) :
    evaluate check_03e880ae9453_16 e = .opposed ↔ Violated check_03e880ae9453_16 e :=
  conflict_iff _ _
example : tests check_03e880ae9453_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第二十七条（节选）　业主、业主大会、业主委员会或者物业管理委员会、物业服务人、专业经营单位、建设单位之间因物业管理发生争议的，应当协商解决；
分句条件义务
-/
def check_03e880ae9453_27 : Branch := ⟨.d, "业主、业主大会、业主委员会或者物业管理委员会、物业服务人、专业经营单位、建设单位之间因物业管理发生争议的", "", "协商解决", ""⟩
theorem rule_03e880ae9453_27 (e) :
    evaluate check_03e880ae9453_27 e = .opposed ↔ Violated check_03e880ae9453_27 e :=
  conflict_iff _ _
example : tests check_03e880ae9453_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第二十四条（节选）　废弃物不能再利用或者资源化的，应当按照环境保护、市容环境卫生法律、法规的要求进行妥善处置。
分句条件义务
-/
def check_e06515dc428c_24 : Branch := ⟨.d, "废弃物不能再利用或者资源化的", "", "按照环境保护、市容环境卫生法律、法规的要求进行妥善处置", ""⟩
theorem rule_e06515dc428c_24 (e) :
    evaluate check_e06515dc428c_24 e = .opposed ↔ Violated check_e06515dc428c_24 e :=
  conflict_iff _ _
example : tests check_e06515dc428c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十六条（节选）　历史文化名城、名镇、名村获得批准后，市、县（市）、区人民政府应当根据保护工作的要求，组织编制市、县（市）、区保护规划（以下简称保护规划）。
分句条件义务
-/
def check_7677cf8e5ebb_16 : Branch := ⟨.d, "历史文化名城、名镇、名村获得批准后", "市、县（市）、区人民政府", "根据保护工作的要求，组织编制市、县（市）、区保护规划（以下简称保护规划）", ""⟩
theorem rule_7677cf8e5ebb_16 (e) :
    evaluate check_7677cf8e5ebb_16 e = .opposed ↔ Violated check_7677cf8e5ebb_16 e :=
  conflict_iff _ _
example : tests check_7677cf8e5ebb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第四十三条（节选）　可能影响历史建筑房屋安全的，应当提供房屋安全鉴定。
分句条件义务
-/
def check_7677cf8e5ebb_43 : Branch := ⟨.d, "可能影响历史建筑房屋安全的", "", "提供房屋安全鉴定", ""⟩
theorem rule_7677cf8e5ebb_43 (e) :
    evaluate check_7677cf8e5ebb_43 e = .opposed ↔ Violated check_7677cf8e5ebb_43 e :=
  conflict_iff _ _
example : tests check_7677cf8e5ebb_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十九条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划许可；
分句条件义务
-/
def check_50564963874a_29 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划许可", ""⟩
theorem rule_50564963874a_29 (e) :
    evaluate check_50564963874a_29 e = .opposed ↔ Violated check_50564963874a_29 e :=
  conflict_iff _ _
example : tests check_50564963874a_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十三条（节选）　工程竣工后，应当通知城市供水企业参加验收。
分句条件义务
-/
def check_1245f874bc44_13 : Branch := ⟨.d, "工程竣工后", "", "通知城市供水企业参加验收", ""⟩
theorem rule_1245f874bc44_13 (e) :
    evaluate check_1245f874bc44_13 e = .opposed ↔ Violated check_1245f874bc44_13 e :=
  conflict_iff _ _
example : tests check_1245f874bc44_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十九条（节选）　工程施工影响城市公共供水设施安全的，建设单位或者施工单位应当在施工前与城市供水单位商定相应的保护措施，并组织实施。
条件下的两项义务
-/
def check_1245f874bc44_19 : Branch := ⟨.dd, "工程施工影响城市公共供水设施安全的", "建设单位或者施工单位", "在施工前与城市供水单位商定相应的保护措施", "组织实施"⟩
theorem rule_1245f874bc44_19 (e) :
    evaluate check_1245f874bc44_19 e = .opposed ↔ Violated check_1245f874bc44_19 e :=
  conflict_iff _ _
example : tests check_1245f874bc44_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第八条（节选）　确需调整供热负荷的，应当提前向供热主管部门报告，并经供热主管部门同意。
条件下的两项义务
-/
def check_8f69590cdc44_8 : Branch := ⟨.dd, "确需调整供热负荷的", "", "提前向供热主管部门报告", "经供热主管部门同意"⟩
theorem rule_8f69590cdc44_8 (e) :
    evaluate check_8f69590cdc44_8 e = .opposed ↔ Violated check_8f69590cdc44_8 e :=
  conflict_iff _ _
example : tests check_8f69590cdc44_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第九条（节选）　既有建筑由水暖供热方式改变为燃气、电等清洁能源供热方式的，应当于年度供热期开始30日前经供热单位同意，并向相关行业主管部门备案。
条件下的两项义务
-/
def check_8f69590cdc44_9 : Branch := ⟨.dd, "既有建筑由水暖供热方式改变为燃气、电等清洁能源供热方式的", "", "于年度供热期开始30日前经供热单位同意", "向相关行业主管部门备案"⟩
theorem rule_8f69590cdc44_9 (e) :
    evaluate check_8f69590cdc44_9 e = .opposed ↔ Violated check_8f69590cdc44_9 e :=
  conflict_iff _ _
example : tests check_8f69590cdc44_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第二十条（节选）　损坏城市道路的，应当予以修复或者赔偿。
分句条件义务
-/
def check_a8236ae3b22d_20 : Branch := ⟨.d, "损坏城市道路的", "", "予以修复或者赔偿", ""⟩
theorem rule_a8236ae3b22d_20 (e) :
    evaluate check_a8236ae3b22d_20 e = .opposed ↔ Violated check_a8236ae3b22d_20 e :=
  conflict_iff _ _
example : tests check_a8236ae3b22d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第二十三条（节选）　已经批准占用城市道路作为集贸市场的，应当有计划地退出；
分句条件义务
-/
def check_a8236ae3b22d_23 : Branch := ⟨.d, "已经批准占用城市道路作为集贸市场的", "", "有计划地退出", ""⟩
theorem rule_a8236ae3b22d_23 (e) :
    evaluate check_a8236ae3b22d_23 e = .opposed ↔ Violated check_a8236ae3b22d_23 e :=
  conflict_iff _ _
example : tests check_a8236ae3b22d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第二十四条（节选）　建筑施工单位确需临时占用城市道路作业的，应当在占用前办理审批手续，按照规定标准围挡并设置标志。
分句条件义务
-/
def check_a8236ae3b22d_24 : Branch := ⟨.d, "建筑施工单位确需临时占用城市道路作业的", "", "在占用前办理审批手续，按照规定标准围挡并设置标志", ""⟩
theorem rule_a8236ae3b22d_24 (e) :
    evaluate check_a8236ae3b22d_24 e = .opposed ↔ Violated check_a8236ae3b22d_24 e :=
  conflict_iff _ _
example : tests check_a8236ae3b22d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第二十六条（节选）　影响道路新建、改建和扩建时，应当拆除。
分句条件义务
-/
def check_a8236ae3b22d_26 : Branch := ⟨.d, "影响道路新建、改建和扩建时", "", "拆除", ""⟩
theorem rule_a8236ae3b22d_26 (e) :
    evaluate check_a8236ae3b22d_26 e = .opposed ↔ Violated check_a8236ae3b22d_26 e :=
  conflict_iff _ _
example : tests check_a8236ae3b22d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户向公共排水设施直接或者间接排放污水的，应当配建沉砂池、油水分离器等预处理设施，并向城镇排水与污水处理行政主管部门申请领取污水排入排水管网许可证。
条件下的两项义务
-/
def check_e7ff7a4e0033_10 : Branch := ⟨.dd, "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户向公共排水设施直接或者间接排放污水的", "", "配建沉砂池、油水分离器等预处理设施", "向城镇排水与污水处理行政主管部门申请领取污水排入排水管网许可证"⟩
theorem rule_e7ff7a4e0033_10 (e) :
    evaluate check_e7ff7a4e0033_10 e = .opposed ↔ Violated check_e7ff7a4e0033_10 e :=
  conflict_iff _ _
example : tests check_e7ff7a4e0033_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十七条（节选）　既有建筑物、构筑物或者其他设施占压排水设施的，产权人或者维护管理单位应当采取防护措施确保设施安全运行，并在城市改造时退出占压。
条件下的两项义务
-/
def check_e7ff7a4e0033_17 : Branch := ⟨.dd, "既有建筑物、构筑物或者其他设施占压排水设施的", "产权人或者维护管理单位", "采取防护措施确保设施安全运行", "在城市改造时退出占压"⟩
theorem rule_e7ff7a4e0033_17 (e) :
    evaluate check_e7ff7a4e0033_17 e = .opposed ↔ Violated check_e7ff7a4e0033_17 e :=
  conflict_iff _ _
example : tests check_e7ff7a4e0033_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第十六条（节选）　燃气汽车加气经营企业不得将储气瓶（罐）拖车或者槽车等移动压力容器在划定的区域外停放，不得允许未经专业培训并考核合格的人员操作燃气设备设施。
两项禁止
-/
def check_4cbf957d3e1e_16 : Branch := ⟨.bb, "", "燃气汽车加气经营企业", "将储气瓶（罐）拖车或者槽车等移动压力容器在划定的区域外停放", "允许未经专业培训并考核合格的人员操作燃气设备设施"⟩
theorem rule_4cbf957d3e1e_16 (e) :
    evaluate check_4cbf957d3e1e_16 e = .opposed ↔ Violated check_4cbf957d3e1e_16 e :=
  conflict_iff _ _
example : tests check_4cbf957d3e1e_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十八条（节选）　零散务工人员应当进入劳务市场或者划定的区域待工，不得擅自占用城市道路以及其他公共场所影响市容环境。
义务与禁止
-/
def check_6677b34f8a8a_18 : Branch := ⟨.db, "", "零散务工人员", "进入劳务市场或者划定的区域待工", "擅自占用城市道路以及其他公共场所影响市容环境"⟩
theorem rule_6677b34f8a8a_18 (e) :
    evaluate check_6677b34f8a8a_18 e = .opposed ↔ Violated check_6677b34f8a8a_18 e :=
  conflict_iff _ _
example : tests check_6677b34f8a8a_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十九条（节选）　任何单位和个人不得阻挠环境卫生设施建设，不得将规划确定的环境卫生设施用地移作他用。
两项禁止
-/
def check_6677b34f8a8a_19 : Branch := ⟨.bb, "", "任何单位和个人", "阻挠环境卫生设施建设", "将规划确定的环境卫生设施用地移作他用"⟩
theorem rule_6677b34f8a8a_19 (e) :
    evaluate check_6677b34f8a8a_19 e = .opposed ↔ Violated check_6677b34f8a8a_19 e :=
  conflict_iff _ _
example : tests check_6677b34f8a8a_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第二十二条（节选）　擅自在旅游区（点）修建、扩建景点等设施的，旅游管理部门应当会同规划、城管等部门责令停建或者拆除。
分句条件义务
-/
def check_ce9593fa4c29_22 : Branch := ⟨.d, "擅自在旅游区（点）修建、扩建景点等设施的", "旅游管理部门", "会同规划、城管等部门责令停建或者拆除", ""⟩
theorem rule_ce9593fa4c29_22 (e) :
    evaluate check_ce9593fa4c29_22 e = .opposed ↔ Violated check_ce9593fa4c29_22 e :=
  conflict_iff _ _
example : tests check_ce9593fa4c29_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十五条（节选）　任何单位和个人不得侵占、挪用档案馆的馆舍，不得擅自改变国家档案馆馆舍的功能和用途。
两项禁止
-/
def check_a537dee8cf8f_15 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用档案馆的馆舍", "擅自改变国家档案馆馆舍的功能和用途"⟩
theorem rule_a537dee8cf8f_15 (e) :
    evaluate check_a537dee8cf8f_15 e = .opposed ↔ Violated check_a537dee8cf8f_15 e :=
  conflict_iff _ _
example : tests check_a537dee8cf8f_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十七条（节选）　确需转售的，应当经水行政主管部门批准。
分句条件义务
-/
def check_a63113e4cea6_17 : Branch := ⟨.d, "确需转售的", "", "经水行政主管部门批准", ""⟩
theorem rule_a63113e4cea6_17 (e) :
    evaluate check_a63113e4cea6_17 e = .opposed ↔ Violated check_a63113e4cea6_17 e :=
  conflict_iff _ _
example : tests check_a63113e4cea6_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
