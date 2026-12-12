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

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十三条（节选）　任何单位或个人不得擅自依傍学校围墙构筑建筑物，不得擅自在学校围墙上开门、打洞、安窗。
两项禁止
-/
def check_e1c557807f48_13 : Branch := ⟨.bb, "", "任何单位或个人", "擅自依傍学校围墙构筑建筑物", "擅自在学校围墙上开门、打洞、安窗"⟩
theorem rule_e1c557807f48_13 (e) :
    evaluate check_e1c557807f48_13 e = .opposed ↔ Violated check_e1c557807f48_13 e :=
  conflict_iff _ _
example : tests check_e1c557807f48_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第九条（节选）　任何单位和个人不得侵占中小学校、幼儿园用地，不得擅自改变中小学校、幼儿园用地用途。
两项禁止
-/
def check_1ac784f9fbd1_9 : Branch := ⟨.bb, "", "任何单位和个人", "侵占中小学校、幼儿园用地", "擅自改变中小学校、幼儿园用地用途"⟩
theorem rule_1ac784f9fbd1_9 (e) :
    evaluate check_1ac784f9fbd1_9 e = .opposed ↔ Violated check_1ac784f9fbd1_9 e :=
  conflict_iff _ _
example : tests check_1ac784f9fbd1_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十条（节选）　常务委员会分组审议法规案时，应当全文宣读法规草案或者法规草案修改文本；
分句条件义务
-/
def check_d12bfe2853d5_30 : Branch := ⟨.d, "常务委员会分组审议法规案时", "", "全文宣读法规草案或者法规草案修改文本", ""⟩
theorem rule_d12bfe2853d5_30 (e) :
    evaluate check_d12bfe2853d5_30 e = .opposed ↔ Violated check_d12bfe2853d5_30 e :=
  conflict_iff _ _
example : tests check_d12bfe2853d5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十条（节选）　行政审批机关应当免费向申请人提供行政审批办事指南、申请书的格式文本及填写说明，不得要求申请人提交行政审批标准规定以外的资料。
义务与禁止
-/
def check_0e9bc235eedd_10 : Branch := ⟨.db, "", "行政审批机关", "免费向申请人提供行政审批办事指南、申请书的格式文本及填写说明", "要求申请人提交行政审批标准规定以外的资料"⟩
theorem rule_0e9bc235eedd_10 (e) :
    evaluate check_0e9bc235eedd_10 e = .opposed ↔ Violated check_0e9bc235eedd_10 e :=
  conflict_iff _ _
example : tests check_0e9bc235eedd_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十七条（节选）　不能当场作出行政审批决定的，应当在法定期限内作出决定。
分句条件义务
-/
def check_0e9bc235eedd_17 : Branch := ⟨.d, "不能当场作出行政审批决定的", "", "在法定期限内作出决定", ""⟩
theorem rule_0e9bc235eedd_17 (e) :
    evaluate check_0e9bc235eedd_17 e = .opposed ↔ Violated check_0e9bc235eedd_17 e :=
  conflict_iff _ _
example : tests check_0e9bc235eedd_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十条（节选）　实行政府指导价的，市发展改革部门应当依照法定程序每三年对物业服务收费标准进行评估，并向社会公布。
条件下的两项义务
-/
def check_07db8bafcc31_30 : Branch := ⟨.dd, "实行政府指导价的", "市发展改革部门", "依照法定程序每三年对物业服务收费标准进行评估", "向社会公布"⟩
theorem rule_07db8bafcc31_30 (e) :
    evaluate check_07db8bafcc31_30 e = .opposed ↔ Violated check_07db8bafcc31_30 e :=
  conflict_iff _ _
example : tests check_07db8bafcc31_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十二条（节选）　医疗机构对见义勇为负伤人员应当迅速组织抢救和治疗，不得以任何理由拒绝或者拖延。
义务与禁止
-/
def check_9043f43d9c55_12 : Branch := ⟨.db, "", "医疗机构对见义勇为负伤人员", "迅速组织抢救和治疗", "以任何理由拒绝或者拖延"⟩
theorem rule_9043f43d9c55_12 (e) :
    evaluate check_9043f43d9c55_12 e = .opposed ↔ Violated check_9043f43d9c55_12 e :=
  conflict_iff _ _
example : tests check_9043f43d9c55_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十七条（节选）　完全丧失劳动能力的，其工作单位应当按照工伤管理有关规定妥善安置；
分句条件义务
-/
def check_9043f43d9c55_17 : Branch := ⟨.d, "完全丧失劳动能力的", "其工作单位", "按照工伤管理有关规定妥善安置", ""⟩
theorem rule_9043f43d9c55_17 (e) :
    evaluate check_9043f43d9c55_17 e = .opposed ↔ Violated check_9043f43d9c55_17 e :=
  conflict_iff _ _
example : tests check_9043f43d9c55_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第八条（节选）　确需变更的，应当通过论证、听证等方式听取专家和公众的意见，并报原审批机关批准。
条件下的两项义务
-/
def check_418d09fd4e43_8 : Branch := ⟨.dd, "确需变更的", "", "通过论证、听证等方式听取专家和公众的意见", "报原审批机关批准"⟩
theorem rule_418d09fd4e43_8 (e) :
    evaluate check_418d09fd4e43_8 e = .opposed ↔ Violated check_418d09fd4e43_8 e :=
  conflict_iff _ _
example : tests check_418d09fd4e43_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第十三条（节选）　养犬人继续饲养犬只的，应当在登记有效期届满前三十日内，凭狂犬病免疫证明申请办理延续手续。
分句条件义务
-/
def check_78121957ff9c_13 : Branch := ⟨.d, "养犬人继续饲养犬只的", "", "在登记有效期届满前三十日内，凭狂犬病免疫证明申请办理延续手续", ""⟩
theorem rule_78121957ff9c_13 (e) :
    evaluate check_78121957ff9c_13 e = .opposed ↔ Violated check_78121957ff9c_13 e :=
  conflict_iff _ _
example : tests check_78121957ff9c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十六条（节选）　情节严重的，应当停止提供信息服务。
分句条件义务
-/
def check_6d7eafdbf981_16 : Branch := ⟨.d, "情节严重的", "", "停止提供信息服务", ""⟩
theorem rule_6d7eafdbf981_16 (e) :
    evaluate check_6d7eafdbf981_16 e = .opposed ↔ Violated check_6d7eafdbf981_16 e :=
  conflict_iff _ _
example : tests check_6d7eafdbf981_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十六条（节选）　出现损毁的，应当及时修复、更新。
分句条件义务
-/
def check_d817c29c4d9b_26 : Branch := ⟨.d, "出现损毁的", "", "及时修复、更新", ""⟩
theorem rule_d817c29c4d9b_26 (e) :
    evaluate check_d817c29c4d9b_26 e = .opposed ↔ Violated check_d817c29c4d9b_26 e :=
  conflict_iff _ _
example : tests check_d817c29c4d9b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第十八条（节选）　采取日照分析方法确定建筑间距时，编制日照分析报告的单位应当具备城乡规划编制资质，并采用国家技术认定的日照分析软件。
条件下的两项义务
-/
def check_52f23aa4c87d_18 : Branch := ⟨.dd, "采取日照分析方法确定建筑间距时", "编制日照分析报告的单位", "具备城乡规划编制资质", "采用国家技术认定的日照分析软件"⟩
theorem rule_52f23aa4c87d_18 (e) :
    evaluate check_52f23aa4c87d_18 e = .opposed ↔ Violated check_52f23aa4c87d_18 e :=
  conflict_iff _ _
example : tests check_52f23aa4c87d_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第二十二条（节选）　确需变更的，建设单位必须向市、县城乡规划主管部门提出申请，并按照有关规定办理。
条件下的两项义务
-/
def check_52f23aa4c87d_22 : Branch := ⟨.dd, "确需变更的", "建设单位", "向市、县城乡规划主管部门提出申请", "按照有关规定办理"⟩
theorem rule_52f23aa4c87d_22 (e) :
    evaluate check_52f23aa4c87d_22 e = .opposed ↔ Violated check_52f23aa4c87d_22 e :=
  conflict_iff _ _
example : tests check_52f23aa4c87d_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第十三条（节选）　不能对水质进行常规检测的，应当委托法定检测机构检测。
分句条件义务
-/
def check_62594e7cd1ca_13 : Branch := ⟨.d, "不能对水质进行常规检测的", "", "委托法定检测机构检测", ""⟩
theorem rule_62594e7cd1ca_13 (e) :
    evaluate check_62594e7cd1ca_13 e = .opposed ↔ Violated check_62594e7cd1ca_13 e :=
  conflict_iff _ _
example : tests check_62594e7cd1ca_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第二十八条（节选）　任何单位和个人不得侵占城市公共绿地和损坏花草、树木以及绿化设施，不得向绿地、花坛（池）泼洒污水、倾倒垃圾等废物。
两项禁止
-/
def check_8c9f6a70c9f2_28 : Branch := ⟨.bb, "", "任何单位和个人", "侵占城市公共绿地和损坏花草、树木以及绿化设施", "向绿地、花坛（池）泼洒污水、倾倒垃圾等废物"⟩
theorem rule_8c9f6a70c9f2_28 (e) :
    evaluate check_8c9f6a70c9f2_28 e = .opposed ↔ Violated check_8c9f6a70c9f2_28 e :=
  conflict_iff _ _
example : tests check_8c9f6a70c9f2_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第四十七条（节选）　不符合城市环境卫生标准的，不得开工；
分句条件禁止
-/
def check_8c9f6a70c9f2_47 : Branch := ⟨.b, "不符合城市环境卫生标准的", "", "开工", ""⟩
theorem rule_8c9f6a70c9f2_47 (e) :
    evaluate check_8c9f6a70c9f2_47 e = .opposed ↔ Violated check_8c9f6a70c9f2_47 e :=
  conflict_iff _ _
example : tests check_8c9f6a70c9f2_47 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十四条（节选）　确需变更的，应当依照法定程序报请批准。
分句条件义务
-/
def check_46977e581c83_14 : Branch := ⟨.d, "确需变更的", "", "依照法定程序报请批准", ""⟩
theorem rule_46977e581c83_14 (e) :
    evaluate check_46977e581c83_14 e = .opposed ↔ Violated check_46977e581c83_14 e :=
  conflict_iff _ _
example : tests check_46977e581c83_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十二条（节选）　不能及时清运的，应当在施工场地内实施覆盖或者采取其他有效防范措施。
分句条件义务
-/
def check_46977e581c83_22 : Branch := ⟨.d, "不能及时清运的", "", "在施工场地内实施覆盖或者采取其他有效防范措施", ""⟩
theorem rule_46977e581c83_22 (e) :
    evaluate check_46977e581c83_22 e = .opposed ↔ Violated check_46977e581c83_22 e :=
  conflict_iff _ _
example : tests check_46977e581c83_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第四十三条（节选）　不属于其管辖的，应当在二个工作日内将案件材料移送有管辖权的机关处理；
分句条件义务
-/
def check_46977e581c83_43 : Branch := ⟨.d, "不属于其管辖的", "", "在二个工作日内将案件材料移送有管辖权的机关处理", ""⟩
theorem rule_46977e581c83_43 (e) :
    evaluate check_46977e581c83_43 e = .opposed ↔ Violated check_46977e581c83_43 e :=
  conflict_iff _ _
example : tests check_46977e581c83_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第七条（节选）　城市管理行政执法部门与其他行政管理部门因职责权限或者其他事项发生争议的，应当协商解决；
分句条件义务
-/
def check_d5683fd7101c_7 : Branch := ⟨.d, "城市管理行政执法部门与其他行政管理部门因职责权限或者其他事项发生争议的", "", "协商解决", ""⟩
theorem rule_d5683fd7101c_7 (e) :
    evaluate check_d5683fd7101c_7 e = .opposed ↔ Violated check_d5683fd7101c_7 e :=
  conflict_iff _ _
example : tests check_d5683fd7101c_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第十八条（节选）　当事人不在现场的，应当邀请有关基层组织、所在单位的代表、无利害关系的见证人签名或者盖章。
分句条件义务
-/
def check_d5683fd7101c_18 : Branch := ⟨.d, "当事人不在现场的", "", "邀请有关基层组织、所在单位的代表、无利害关系的见证人签名或者盖章", ""⟩
theorem rule_d5683fd7101c_18 (e) :
    evaluate check_d5683fd7101c_18 e = .opposed ↔ Violated check_d5683fd7101c_18 e :=
  conflict_iff _ _
example : tests check_d5683fd7101c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十三条（节选）　逾期未处理的，应当及时作出解除查封、扣押决定。
分句条件义务
-/
def check_d5683fd7101c_23 : Branch := ⟨.d, "逾期未处理的", "", "及时作出解除查封、扣押决定", ""⟩
theorem rule_d5683fd7101c_23 (e) :
    evaluate check_d5683fd7101c_23 e = .opposed ↔ Violated check_d5683fd7101c_23 e :=
  conflict_iff _ _
example : tests check_d5683fd7101c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十四条（节选）　违法施工行为纠正后，应当在二十四小时内通知供电、供水企业恢复供电、供水。
分句条件义务
-/
def check_d5683fd7101c_24 : Branch := ⟨.d, "违法施工行为纠正后", "", "在二十四小时内通知供电、供水企业恢复供电、供水", ""⟩
theorem rule_d5683fd7101c_24 (e) :
    evaluate check_d5683fd7101c_24 e = .opposed ↔ Violated check_d5683fd7101c_24 e :=
  conflict_iff _ _
example : tests check_d5683fd7101c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第九条（节选）　因规划调整、城市重大基础设施建设等公共利益需要调整的，应当按照法定程序报批，并及时向社会公布。
条件下的两项义务
-/
def check_108a9d5d5014_9 : Branch := ⟨.dd, "因规划调整、城市重大基础设施建设等公共利益需要调整的", "", "按照法定程序报批", "及时向社会公布"⟩
theorem rule_108a9d5d5014_9 (e) :
    evaluate check_108a9d5d5014_9 e = .opposed ↔ Violated check_108a9d5d5014_9 e :=
  conflict_iff _ _
example : tests check_108a9d5d5014_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十五条（节选）　具备开放式绿化条件的，应当实施开放式绿化。
分句条件义务
-/
def check_108a9d5d5014_15 : Branch := ⟨.d, "具备开放式绿化条件的", "", "实施开放式绿化", ""⟩
theorem rule_108a9d5d5014_15 (e) :
    evaluate check_108a9d5d5014_15 e = .opposed ↔ Violated check_108a9d5d5014_15 e :=
  conflict_iff _ _
example : tests check_108a9d5d5014_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十七条（节选）　设计方案确需改变时，应当经原审查机关审查；
分句条件义务
-/
def check_108a9d5d5014_17 : Branch := ⟨.d, "设计方案确需改变时", "", "经原审查机关审查", ""⟩
theorem rule_108a9d5d5014_17 (e) :
    evaluate check_108a9d5d5014_17 e = .opposed ↔ Violated check_108a9d5d5014_17 e :=
  conflict_iff _ _
example : tests check_108a9d5d5014_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第二十三条（节选）　因特殊需要移植古树名木的，应当按照古树名木保护级别经相应的林业部门审查同意，报相应的人民政府批准。
分句条件义务
-/
def check_108a9d5d5014_23 : Branch := ⟨.d, "因特殊需要移植古树名木的", "", "按照古树名木保护级别经相应的林业部门审查同意，报相应的人民政府批准", ""⟩
theorem rule_108a9d5d5014_23 (e) :
    evaluate check_108a9d5d5014_23 e = .opposed ↔ Violated check_108a9d5d5014_23 e :=
  conflict_iff _ _
example : tests check_108a9d5d5014_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第二十四条（节选）　树木需要修剪的，应当兼顾安全和树木正常生长，不得过度修剪。
条件下的义务与禁止
-/
def check_108a9d5d5014_24 : Branch := ⟨.db, "树木需要修剪的", "", "兼顾安全和树木正常生长", "过度修剪"⟩
theorem rule_108a9d5d5014_24 (e) :
    evaluate check_108a9d5d5014_24 e = .opposed ↔ Violated check_108a9d5d5014_24 e :=
  conflict_iff _ _
example : tests check_108a9d5d5014_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第八条（节选）　确需改变用途的，应当报原审批机关批准。
分句条件义务
-/
def check_3915041743a0_8 : Branch := ⟨.d, "确需改变用途的", "", "报原审批机关批准", ""⟩
theorem rule_3915041743a0_8 (e) :
    evaluate check_3915041743a0_8 e = .opposed ↔ Violated check_3915041743a0_8 e :=
  conflict_iff _ _
example : tests check_3915041743a0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十四条（节选）　新建、改建、扩建城市桥涵时，应当按照有关设计规范，同步设置限载、限高、限宽等警示标志、交通通航标志。
分句条件义务
-/
def check_060a05c4725d_14 : Branch := ⟨.d, "新建、改建、扩建城市桥涵时", "", "按照有关设计规范，同步设置限载、限高、限宽等警示标志、交通通航标志", ""⟩
theorem rule_060a05c4725d_14 (e) :
    evaluate check_060a05c4725d_14 e = .opposed ↔ Violated check_060a05c4725d_14 e :=
  conflict_iff _ _
example : tests check_060a05c4725d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十五条（节选）　单位或者个人确需对城市道路进行改建的，应当经市城乡建设行政主管部门同意，并按照批准的方案实施。
条件下的两项义务
-/
def check_060a05c4725d_15 : Branch := ⟨.dd, "单位或者个人确需对城市道路进行改建的", "", "经市城乡建设行政主管部门同意", "按照批准的方案实施"⟩
theorem rule_060a05c4725d_15 (e) :
    evaluate check_060a05c4725d_15 e = .opposed ↔ Violated check_060a05c4725d_15 e :=
  conflict_iff _ _
example : tests check_060a05c4725d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十二条（节选）　在城市桥梁、道路、路灯上敷设各类管线、杆线、广告牌、宣传牌和其他悬挂物的，应当经市城乡建设行政主管部门批准；
分句条件义务
-/
def check_060a05c4725d_32 : Branch := ⟨.d, "在城市桥梁、道路、路灯上敷设各类管线、杆线、广告牌、宣传牌和其他悬挂物的", "", "经市城乡建设行政主管部门批准", ""⟩
theorem rule_060a05c4725d_32 (e) :
    evaluate check_060a05c4725d_32 e = .opposed ↔ Violated check_060a05c4725d_32 e :=
  conflict_iff _ _
example : tests check_060a05c4725d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十三条（节选）　监理单位对未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并及时报告工程建设单位以及相关部门。
条件下的两项义务
-/
def check_a2f3a4273e43_13 : Branch := ⟨.dd, "监理单位对未按扬尘污染防治实施方案施工的", "", "要求施工单位立即改正", "及时报告工程建设单位以及相关部门"⟩
theorem rule_a2f3a4273e43_13 (e) :
    evaluate check_a2f3a4273e43_13 e = .opposed ↔ Violated check_a2f3a4273e43_13 e :=
  conflict_iff _ _
example : tests check_a2f3a4273e43_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十条（节选）　不能密闭的，应当设置高于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染；
条件下的两项义务
-/
def check_a2f3a4273e43_20 : Branch := ⟨.dd, "不能密闭的", "", "设置高于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_a2f3a4273e43_20 (e) :
    evaluate check_a2f3a4273e43_20 e = .opposed ↔ Violated check_a2f3a4273e43_20 e :=
  conflict_iff _ _
example : tests check_a2f3a4273e43_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第十条（节选）　按照国家有关规定由地方财政补贴的，应当及时补足。
分句条件义务
-/
def check_1733519e77a0_10 : Branch := ⟨.d, "按照国家有关规定由地方财政补贴的", "", "及时补足", ""⟩
theorem rule_1733519e77a0_10 (e) :
    evaluate check_1733519e77a0_10 e = .opposed ↔ Violated check_1733519e77a0_10 e :=
  conflict_iff _ _
example : tests check_1733519e77a0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第十八条（节选）　企业单位发生破产、兼并、转让、改制或者经营困难等情况时，应当对残疾军人、烈士遗属作出安排，妥善安置现役军人配偶。
分句条件义务
-/
def check_1733519e77a0_18 : Branch := ⟨.d, "企业单位发生破产、兼并、转让、改制或者经营困难等情况时", "", "对残疾军人、烈士遗属作出安排，妥善安置现役军人配偶", ""⟩
theorem rule_1733519e77a0_18 (e) :
    evaluate check_1733519e77a0_18 e = .opposed ↔ Violated check_1733519e77a0_18 e :=
  conflict_iff _ _
example : tests check_1733519e77a0_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十条（节选）　通过路口或者横过道路时，应当避让行人，不得违反规定载人载物；
条件下的义务与禁止
-/
def check_8331c10064b1_10 : Branch := ⟨.db, "通过路口或者横过道路时", "", "避让行人", "违反规定载人载物"⟩
theorem rule_8331c10064b1_10 (e) :
    evaluate check_8331c10064b1_10 e = .opposed ↔ Violated check_8331c10064b1_10 e :=
  conflict_iff _ _
example : tests check_8331c10064b1_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十一条（节选）　监督抽测结果不符合排放标准的，机动车所有人或者使用人应当在生态环境行政主管部门规定的期限内进行维修治理，并按照要求进行环保检验。
条件下的两项义务
-/
def check_f7d4b1485ddf_11 : Branch := ⟨.dd, "监督抽测结果不符合排放标准的", "机动车所有人或者使用人", "在生态环境行政主管部门规定的期限内进行维修治理", "按照要求进行环保检验"⟩
theorem rule_f7d4b1485ddf_11 (e) :
    evaluate check_f7d4b1485ddf_11 e = .opposed ↔ Violated check_f7d4b1485ddf_11 e :=
  conflict_iff _ _
example : tests check_f7d4b1485ddf_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十九条（节选）　公安机关交通管理部门办理机动车注册和转入登记、核发安全技术检验合格标志时，应当对机动车污染物排放标准、环保检验等情况进行审核，并配合生态环境行政主管部门对机动车污染物排放状况进行监督抽测。
条件下的两项义务
-/
def check_f7d4b1485ddf_19 : Branch := ⟨.dd, "公安机关交通管理部门办理机动车注册和转入登记、核发安全技术检验合格标志时", "", "对机动车污染物排放标准、环保检验等情况进行审核", "配合生态环境行政主管部门对机动车污染物排放状况进行监督抽测"⟩
theorem rule_f7d4b1485ddf_19 (e) :
    evaluate check_f7d4b1485ddf_19 e = .opposed ↔ Violated check_f7d4b1485ddf_19 e :=
  conflict_iff _ _
example : tests check_f7d4b1485ddf_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第十八条（节选）　兴建工程或者进行其他活动时，不得污染和破坏水资源，不得损坏各种水工程和供水、取水设施；
条件下的两项禁止
-/
def check_7faa80535d7c_18 : Branch := ⟨.bb, "兴建工程或者进行其他活动时", "", "污染和破坏水资源", "损坏各种水工程和供水、取水设施"⟩
theorem rule_7faa80535d7c_18 (e) :
    evaluate check_7faa80535d7c_18 e = .opposed ↔ Violated check_7faa80535d7c_18 e :=
  conflict_iff _ _
example : tests check_7faa80535d7c_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第二十四条（节选）　水行政执法人员执行公务时，应当出示行政执法证，并接受监督。
条件下的两项义务
-/
def check_7faa80535d7c_24 : Branch := ⟨.dd, "水行政执法人员执行公务时", "", "出示行政执法证", "接受监督"⟩
theorem rule_7faa80535d7c_24 (e) :
    evaluate check_7faa80535d7c_24 e = .opposed ↔ Violated check_7faa80535d7c_24 e :=
  conflict_iff _ _
example : tests check_7faa80535d7c_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十七条（节选）　任何组织和个人不得擅自使用、伪造、变造淮南牛肉汤集体商标，不得实施欺骗性营销等违法行为。
两项禁止
-/
def check_ee3e9f77467a_27 : Branch := ⟨.bb, "", "任何组织和个人", "擅自使用、伪造、变造淮南牛肉汤集体商标", "实施欺骗性营销等违法行为"⟩
theorem rule_ee3e9f77467a_27 (e) :
    evaluate check_ee3e9f77467a_27 e = .opposed ↔ Violated check_ee3e9f77467a_27 e :=
  conflict_iff _ _
example : tests check_ee3e9f77467a_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十三条（节选）　确需建设的，应当按照有关规定办理规划建设审批手续。
分句条件义务
-/
def check_3b54be59c4c1_13 : Branch := ⟨.d, "确需建设的", "", "按照有关规定办理规划建设审批手续", ""⟩
theorem rule_3b54be59c4c1_13 (e) :
    evaluate check_3b54be59c4c1_13 e = .opposed ↔ Violated check_3b54be59c4c1_13 e :=
  conflict_iff _ _
example : tests check_3b54be59c4c1_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第二十三条（节选）　依法由有关行政机关处理的，应当告知有关行政机关依法处理。
分句条件义务
-/
def check_3b54be59c4c1_23 : Branch := ⟨.d, "依法由有关行政机关处理的", "", "告知有关行政机关依法处理", ""⟩
theorem rule_3b54be59c4c1_23 (e) :
    evaluate check_3b54be59c4c1_23 e = .opposed ↔ Violated check_3b54be59c4c1_23 e :=
  conflict_iff _ _
example : tests check_3b54be59c4c1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第十九条（节选）　在市区道路对机动车采取一年以上限制通行措施的，应当事先公开听取社会意见，并明确限制通行期限。
条件下的两项义务
-/
def check_1310f342a142_19 : Branch := ⟨.dd, "在市区道路对机动车采取一年以上限制通行措施的", "", "事先公开听取社会意见", "明确限制通行期限"⟩
theorem rule_1310f342a142_19 (e) :
    evaluate check_1310f342a142_19 e = .opposed ↔ Violated check_1310f342a142_19 e :=
  conflict_iff _ _
example : tests check_1310f342a142_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第二十二条（节选）　确需设置、移动、拆除道路交通安全设施的，应当征得公安机关交通管理部门同意。
分句条件义务
-/
def check_1310f342a142_22 : Branch := ⟨.d, "确需设置、移动、拆除道路交通安全设施的", "", "征得公安机关交通管理部门同意", ""⟩
theorem rule_1310f342a142_22 (e) :
    evaluate check_1310f342a142_22 e = .opposed ↔ Violated check_1310f342a142_22 e :=
  conflict_iff _ _
example : tests check_1310f342a142_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第二十五条（节选）　无法消除影响的，应当对建设项目选址、建设规模、使用性质等进行调整。
分句条件义务
-/
def check_1310f342a142_25 : Branch := ⟨.d, "无法消除影响的", "", "对建设项目选址、建设规模、使用性质等进行调整", ""⟩
theorem rule_1310f342a142_25 (e) :
    evaluate check_1310f342a142_25 e = .opposed ↔ Violated check_1310f342a142_25 e :=
  conflict_iff _ _
example : tests check_1310f342a142_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第二十六条（节选）　公安机关交通管理部门发现已经投入使用的道路存在交通事故频发路段或者停车场、道路配套设施存在严重交通安全隐患的，应当及时向当地人民政府报告，并提出防范交通事故、消除隐患的建议；
条件下的两项义务
-/
def check_1310f342a142_26 : Branch := ⟨.dd, "公安机关交通管理部门发现已经投入使用的道路存在交通事故频发路段或者停车场、道路配套设施存在严重交通安全隐患的", "", "及时向当地人民政府报告", "提出防范交通事故、消除隐患的建议"⟩
theorem rule_1310f342a142_26 (e) :
    evaluate check_1310f342a142_26 e = .opposed ↔ Violated check_1310f342a142_26 e :=
  conflict_iff _ _
example : tests check_1310f342a142_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第三十二条（节选）　遇有停车信号时，应当停车等候，不得从路口外绕行；
条件下的义务与禁止
-/
def check_1310f342a142_32 : Branch := ⟨.db, "遇有停车信号时", "", "停车等候", "从路口外绕行"⟩
theorem rule_1310f342a142_32 (e) :
    evaluate check_1310f342a142_32 e = .opposed ↔ Violated check_1310f342a142_32 e :=
  conflict_iff _ _
example : tests check_1310f342a142_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第三十四条（节选）　确需变更的，应当按照原批准程序报经批准。
分句条件义务
-/
def check_1310f342a142_34 : Branch := ⟨.d, "确需变更的", "", "按照原批准程序报经批准", ""⟩
theorem rule_1310f342a142_34 (e) :
    evaluate check_1310f342a142_34 e = .opposed ↔ Violated check_1310f342a142_34 e :=
  conflict_iff _ _
example : tests check_1310f342a142_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第三十六条（节选）　确需改变的，应当按原批准程序报经批准。
分句条件义务
-/
def check_1310f342a142_36 : Branch := ⟨.d, "确需改变的", "", "按原批准程序报经批准", ""⟩
theorem rule_1310f342a142_36 (e) :
    evaluate check_1310f342a142_36 e = .opposed ↔ Violated check_1310f342a142_36 e :=
  conflict_iff _ _
example : tests check_1310f342a142_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四十五条（节选）　医疗机构应当在接诊后及时救治道路交通事故受伤人员，不得因未及时支付费用而拖延救治。
义务与禁止
-/
def check_1310f342a142_45 : Branch := ⟨.db, "", "医疗机构", "在接诊后及时救治道路交通事故受伤人员", "因未及时支付费用而拖延救治"⟩
theorem rule_1310f342a142_45 (e) :
    evaluate check_1310f342a142_45 e = .opposed ↔ Violated check_1310f342a142_45 e :=
  conflict_iff _ _
example : tests check_1310f342a142_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
