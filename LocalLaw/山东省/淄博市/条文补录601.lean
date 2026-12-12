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

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十四条（节选）　企业事业单位应当鼓励、支持员工进行发明创造，不得阻挠员工将其非职务发明创造申请专利。
义务与禁止
-/
def check_c70014a067ec_14 : Branch := ⟨.db, "", "企业事业单位", "鼓励、支持员工进行发明创造", "阻挠员工将其非职务发明创造申请专利"⟩
theorem rule_c70014a067ec_14 (e) :
    evaluate check_c70014a067ec_14 e = .opposed ↔ Violated check_c70014a067ec_14 e :=
  conflict_iff _ _
example : tests check_c70014a067ec_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第二十五条（节选）　认定侵权行为不成立或者请求人提供的证据不充分的，市专利管理部门应当驳回请求人的请求。
分句条件义务
-/
def check_c70014a067ec_25 : Branch := ⟨.d, "认定侵权行为不成立或者请求人提供的证据不充分的", "市专利管理部门", "驳回请求人的请求", ""⟩
theorem rule_c70014a067ec_25 (e) :
    evaluate check_c70014a067ec_25 e = .opposed ↔ Violated check_c70014a067ec_25 e :=
  conflict_iff _ _
example : tests check_c70014a067ec_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第三十条（节选）　人防工程确需改造或者报废的，应当经市人民防空主管部门审核，并报原批准机关批准。
条件下的两项义务
-/
def check_be37a6e5850b_30 : Branch := ⟨.dd, "人防工程确需改造或者报废的", "", "经市人民防空主管部门审核", "报原批准机关批准"⟩
theorem rule_be37a6e5850b_30 (e) :
    evaluate check_be37a6e5850b_30 e = .opposed ↔ Violated check_be37a6e5850b_30 e :=
  conflict_iff _ _
example : tests check_be37a6e5850b_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十六条（节选）　未获通过的，双方代表应当重新协商。
分句条件义务
-/
def check_450c1c9ee4cc_46 : Branch := ⟨.d, "未获通过的", "双方代表", "重新协商", ""⟩
theorem rule_450c1c9ee4cc_46 (e) :
    evaluate check_450c1c9ee4cc_46 e = .opposed ↔ Violated check_450c1c9ee4cc_46 e :=
  conflict_iff _ _
example : tests check_450c1c9ee4cc_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十四条（节选）　全域公园城市建设项目策划立项时，应当统筹安排建设资金和管理资金，并落实资金保障措施。
条件下的两项义务
-/
def check_4e77e667146b_44 : Branch := ⟨.dd, "全域公园城市建设项目策划立项时", "", "统筹安排建设资金和管理资金", "落实资金保障措施"⟩
theorem rule_4e77e667146b_44 (e) :
    evaluate check_4e77e667146b_44 e = .opposed ↔ Violated check_4e77e667146b_44 e :=
  conflict_iff _ _
example : tests check_4e77e667146b_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第二十八条（节选）　重点管理区内个人饲养犬只的，应当在其住所内饲养；
分句条件义务
-/
def check_6b7c0005acd7_28 : Branch := ⟨.d, "重点管理区内个人饲养犬只的", "", "在其住所内饲养", ""⟩
theorem rule_6b7c0005acd7_28 (e) :
    evaluate check_6b7c0005acd7_28 e = .opposed ↔ Violated check_6b7c0005acd7_28 e :=
  conflict_iff _ _
example : tests check_6b7c0005acd7_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第三十三条（节选）　养犬人、犬只经营者、动物诊疗机构发现犬只疑似患有狂犬病的，应当立即采取隔离、控制等措施，并向区县农业农村部门报告。
条件下的两项义务
-/
def check_6b7c0005acd7_33 : Branch := ⟨.dd, "养犬人、犬只经营者、动物诊疗机构发现犬只疑似患有狂犬病的", "", "立即采取隔离、控制等措施", "向区县农业农村部门报告"⟩
theorem rule_6b7c0005acd7_33 (e) :
    evaluate check_6b7c0005acd7_33 e = .opposed ↔ Violated check_6b7c0005acd7_33 e :=
  conflict_iff _ _
example : tests check_6b7c0005acd7_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第三十二条（节选）　对按照国土绿化规划退耕还林的，市、区县人民政府应当予以补贴,补贴办法由市人民政府制定。
分句条件义务
-/
def check_4eb250060ce2_32 : Branch := ⟨.d, "对按照国土绿化规划退耕还林的", "市、区县人民政府", "予以补贴,补贴办法由市人民政府制定", ""⟩
theorem rule_4eb250060ce2_32 (e) :
    evaluate check_4eb250060ce2_32 e = .opposed ↔ Violated check_4eb250060ce2_32 e :=
  conflict_iff _ _
example : tests check_4eb250060ce2_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第三十一条（节选）　废弃的地下管线拆除或者安全处置后，管线权属单位应当将拆除、安全处置的有关资料向相关行业管理部门备案，并报告城建档案和地下管线管理机构。
条件下的两项义务
-/
def check_c7fd25d443ef_31 : Branch := ⟨.dd, "废弃的地下管线拆除或者安全处置后", "管线权属单位", "将拆除、安全处置的有关资料向相关行业管理部门备案", "报告城建档案和地下管线管理机构"⟩
theorem rule_c7fd25d443ef_31 (e) :
    evaluate check_c7fd25d443ef_31 e = .opposed ↔ Violated check_c7fd25d443ef_31 e :=
  conflict_iff _ _
example : tests check_c7fd25d443ef_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第十一条（节选）　修建性详细规划自审定之日起三年内未实施完毕的，应当重新审定；
分句条件义务
-/
def check_06f1855bafa6_11 : Branch := ⟨.d, "修建性详细规划自审定之日起三年内未实施完毕的", "", "重新审定", ""⟩
theorem rule_06f1855bafa6_11 (e) :
    evaluate check_06f1855bafa6_11 e = .opposed ↔ Violated check_06f1855bafa6_11 e :=
  conflict_iff _ _
example : tests check_06f1855bafa6_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第二十五条（节选）　任何单位和个人不得擅自改变城市绿化规划用地的性质，不得破坏和改变绿化规划用地的地形、地貌、水体和植被。
两项禁止
-/
def check_367c357a3d58_25 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变城市绿化规划用地的性质", "破坏和改变绿化规划用地的地形、地貌、水体和植被"⟩
theorem rule_367c357a3d58_25 (e) :
    evaluate check_367c357a3d58_25 e = .opposed ↔ Violated check_367c357a3d58_25 e :=
  conflict_iff _ _
example : tests check_367c357a3d58_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三十条（节选）　敷设管线、建设公用设施可能损害城市绿化的，建设单位应当在施工前会同城市园林绿化管理机构确定保护措施；
分句条件义务
-/
def check_367c357a3d58_30 : Branch := ⟨.d, "敷设管线、建设公用设施可能损害城市绿化的", "建设单位", "在施工前会同城市园林绿化管理机构确定保护措施", ""⟩
theorem rule_367c357a3d58_30 (e) :
    evaluate check_367c357a3d58_30 e = .opposed ↔ Violated check_367c357a3d58_30 e :=
  conflict_iff _ _
example : tests check_367c357a3d58_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第六条（节选）　市、区（县）、乡镇人民政府在编制土地利用总体规划时，应当将基本农田保护作为规划的一项内容，明确基本农田保护的布局安排、数量指标和质量要求。
分句条件义务
-/
def check_ec16154cc421_6 : Branch := ⟨.d, "市、区（县）、乡镇人民政府在编制土地利用总体规划时", "", "将基本农田保护作为规划的一项内容，明确基本农田保护的布局安排、数量指标和质量要求", ""⟩
theorem rule_ec16154cc421_6 (e) :
    evaluate check_ec16154cc421_6 e = .opposed ↔ Violated check_ec16154cc421_6 e :=
  conflict_iff _ _
example : tests check_ec16154cc421_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十六条（节选）　经国务院批准占用基本农田进行非农业建设的，应当按照占多少、垦多少的原则，负责开垦与所占基本农田的数量和质量相当的耕地；
分句条件义务
-/
def check_ec16154cc421_16 : Branch := ⟨.d, "经国务院批准占用基本农田进行非农业建设的", "", "按照占多少、垦多少的原则，负责开垦与所占基本农田的数量和质量相当的耕地", ""⟩
theorem rule_ec16154cc421_16 (e) :
    evaluate check_ec16154cc421_16 e = .opposed ↔ Violated check_ec16154cc421_16 e :=
  conflict_iff _ _
example : tests check_ec16154cc421_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十条（节选）　城市道路两侧建筑物需要进行外部装修或者改建临街门窗的，应当符合城市容貌标准，并依法办理相关手续。
条件下的两项义务
-/
def check_a8d377d02356_10 : Branch := ⟨.dd, "城市道路两侧建筑物需要进行外部装修或者改建临街门窗的", "", "符合城市容貌标准", "依法办理相关手续"⟩
theorem rule_a8d377d02356_10 (e) :
    evaluate check_a8d377d02356_10 e = .opposed ↔ Violated check_a8d377d02356_10 e :=
  conflict_iff _ _
example : tests check_a8d377d02356_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十四条（节选）　竣工后，应当及时清理和平整场地。
分句条件义务
-/
def check_a8d377d02356_14 : Branch := ⟨.d, "竣工后", "", "及时清理和平整场地", ""⟩
theorem rule_a8d377d02356_14 (e) :
    evaluate check_a8d377d02356_14 e = .opposed ↔ Violated check_a8d377d02356_14 e :=
  conflict_iff _ _
example : tests check_a8d377d02356_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三十条（节选）　建成后，不得改变设施的用途。
分句条件禁止
-/
def check_a8d377d02356_30 : Branch := ⟨.b, "建成后", "", "改变设施的用途", ""⟩
theorem rule_a8d377d02356_30 (e) :
    evaluate check_a8d377d02356_30 e = .opposed ↔ Violated check_a8d377d02356_30 e :=
  conflict_iff _ _
example : tests check_a8d377d02356_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十三条（节选）　新建、改建、扩建城市道路时，应当按照国家规定设置缘石坡道、盲道等无障碍设施，并与周边的无障碍设施有效衔接、实现贯通。
条件下的两项义务
-/
def check_a706f4520460_13 : Branch := ⟨.dd, "新建、改建、扩建城市道路时", "", "按照国家规定设置缘石坡道、盲道等无障碍设施", "与周边的无障碍设施有效衔接、实现贯通"⟩
theorem rule_a706f4520460_13 (e) :
    evaluate check_a706f4520460_13 e = .opposed ↔ Violated check_a706f4520460_13 e :=
  conflict_iff _ _
example : tests check_a706f4520460_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十二条（节选）　临时拆除、迁移城市道路照明设施的，应当设置临时照明设施，并在工程竣工后立即恢复；
条件下的两项义务
-/
def check_a706f4520460_32 : Branch := ⟨.dd, "临时拆除、迁移城市道路照明设施的", "", "设置临时照明设施", "在工程竣工后立即恢复"⟩
theorem rule_a706f4520460_32 (e) :
    evaluate check_a706f4520460_32 e = .opposed ↔ Violated check_a706f4520460_32 e :=
  conflict_iff _ _
example : tests check_a706f4520460_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十九条（节选）　影响公共安全或者市政基础设施运行的，应当立即采取防护措施。
分句条件义务
-/
def check_a706f4520460_39 : Branch := ⟨.d, "影响公共安全或者市政基础设施运行的", "", "立即采取防护措施", ""⟩
theorem rule_a706f4520460_39 (e) :
    evaluate check_a706f4520460_39 e = .opposed ↔ Violated check_a706f4520460_39 e :=
  conflict_iff _ _
example : tests check_a706f4520460_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十八条（节选）　任何组织和个人不得强行指派志愿服务组织提供服务，不得强迫他人从事志愿服务。
两项禁止
-/
def check_f9c9473f78d8_18 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿服务组织提供服务", "强迫他人从事志愿服务"⟩
theorem rule_f9c9473f78d8_18 (e) :
    evaluate check_f9c9473f78d8_18 e = .opposed ↔ Violated check_f9c9473f78d8_18 e :=
  conflict_iff _ _
example : tests check_f9c9473f78d8_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十二条（节选）　单位和个人在经营场所设置牌匾的，应当按照牌匾设置规范设置，并向区县城市管理主管部门备案。
条件下的两项义务
-/
def check_1c37f3c31ecf_22 : Branch := ⟨.dd, "单位和个人在经营场所设置牌匾的", "", "按照牌匾设置规范设置", "向区县城市管理主管部门备案"⟩
theorem rule_1c37f3c31ecf_22 (e) :
    evaluate check_1c37f3c31ecf_22 e = .opposed ↔ Violated check_1c37f3c31ecf_22 e :=
  conflict_iff _ _
example : tests check_1c37f3c31ecf_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第三十一条（节选）　清洁时，不得对周边环境造成污染。
分句条件禁止
-/
def check_1c37f3c31ecf_31 : Branch := ⟨.b, "清洁时", "", "对周边环境造成污染", ""⟩
theorem rule_1c37f3c31ecf_31 (e) :
    evaluate check_1c37f3c31ecf_31 e = .opposed ↔ Violated check_1c37f3c31ecf_31 e :=
  conflict_iff _ _
example : tests check_1c37f3c31ecf_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二十条（节选）　房地产开发企业在编制建设工程设计方案时，应当与供水、供电、供气、供暖、通信、有线电视等专业经营单位进行对接；
分句条件义务
-/
def check_a18af50f8859_20 : Branch := ⟨.d, "房地产开发企业在编制建设工程设计方案时", "", "与供水、供电、供气、供暖、通信、有线电视等专业经营单位进行对接", ""⟩
theorem rule_a18af50f8859_20 (e) :
    evaluate check_a18af50f8859_20 e = .opposed ↔ Violated check_a18af50f8859_20 e :=
  conflict_iff _ _
example : tests check_a18af50f8859_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二十二条（节选）　项目开发建设方案调整的，应当重新报送；
分句条件义务
-/
def check_a18af50f8859_22 : Branch := ⟨.d, "项目开发建设方案调整的", "", "重新报送", ""⟩
theorem rule_a18af50f8859_22 (e) :
    evaluate check_a18af50f8859_22 e = .opposed ↔ Violated check_a18af50f8859_22 e :=
  conflict_iff _ _
example : tests check_a18af50f8859_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十三条（节选）　未取得预售许可证的，房地产开发企业和商品房承销机构不得预售商品房，不得以定金、预付款等任何形式向买受人收取预售房款。
条件下的两项禁止
-/
def check_a18af50f8859_33 : Branch := ⟨.bb, "未取得预售许可证的", "房地产开发企业和商品房承销机构", "预售商品房", "以定金、预付款等任何形式向买受人收取预售房款"⟩
theorem rule_a18af50f8859_33 (e) :
    evaluate check_a18af50f8859_33 e = .opposed ↔ Violated check_a18af50f8859_33 e :=
  conflict_iff _ _
example : tests check_a18af50f8859_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十四条（节选）　房地产开发企业申请商品房预售许可前，应当选择监管银行名录内的商业银行开立商品房预售资金监管专用账户，并与监管银行、住房城乡建设主管部门签订预售资金监管协议。
条件下的两项义务
-/
def check_a18af50f8859_34 : Branch := ⟨.dd, "房地产开发企业申请商品房预售许可前", "", "选择监管银行名录内的商业银行开立商品房预售资金监管专用账户", "与监管银行、住房城乡建设主管部门签订预售资金监管协议"⟩
theorem rule_a18af50f8859_34 (e) :
    evaluate check_a18af50f8859_34 e = .opposed ↔ Violated check_a18af50f8859_34 e :=
  conflict_iff _ _
example : tests check_a18af50f8859_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第五条（节选）　市公共资源交易机构及其工作人员不得行使或者代行行政审批、备案等行政监督职能，不得从事招标代理等影响招标投标公平、公正的活动。
两项禁止
-/
def check_c4f65ec0abb4_5 : Branch := ⟨.bb, "", "市公共资源交易机构及其工作人员", "行使或者代行行政审批、备案等行政监督职能", "从事招标代理等影响招标投标公平、公正的活动"⟩
theorem rule_c4f65ec0abb4_5 (e) :
    evaluate check_c4f65ec0abb4_5 e = .opposed ↔ Violated check_c4f65ec0abb4_5 e :=
  conflict_iff _ _
example : tests check_c4f65ec0abb4_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十条（节选）　任何单位和个人不得强制建设单位进行招标，不得将项目招标作为行政审批的前置条件。
两项禁止
-/
def check_c4f65ec0abb4_10 : Branch := ⟨.bb, "", "任何单位和个人", "强制建设单位进行招标", "将项目招标作为行政审批的前置条件"⟩
theorem rule_c4f65ec0abb4_10 (e) :
    evaluate check_c4f65ec0abb4_10 e = .opposed ↔ Violated check_c4f65ec0abb4_10 e :=
  conflict_iff _ _
example : tests check_c4f65ec0abb4_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十五条（节选）　招标人收到投标文件后，应当签收保存，不得开启。
条件下的义务与禁止
-/
def check_c4f65ec0abb4_25 : Branch := ⟨.db, "招标人收到投标文件后", "", "签收保存", "开启"⟩
theorem rule_c4f65ec0abb4_25 (e) :
    evaluate check_c4f65ec0abb4_25 e = .opposed ↔ Violated check_c4f65ec0abb4_25 e :=
  conflict_iff _ _
example : tests check_c4f65ec0abb4_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十四条（节选）　需要迁移的，应当依法报请国务院审批。
分句条件义务
-/
def check_da961abc1585_14 : Branch := ⟨.d, "需要迁移的", "", "依法报请国务院审批", ""⟩
theorem rule_da961abc1585_14 (e) :
    evaluate check_da961abc1585_14 e = .opposed ↔ Violated check_da961abc1585_14 e :=
  conflict_iff _ _
example : tests check_da961abc1585_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第十二条（节选）　未经认定的，不得作为建筑节能技术与产品宣传推广。
分句条件禁止
-/
def check_9dc7230bb69a_12 : Branch := ⟨.b, "未经认定的", "", "作为建筑节能技术与产品宣传推广", ""⟩
theorem rule_9dc7230bb69a_12 (e) :
    evaluate check_9dc7230bb69a_12 e = .opposed ↔ Violated check_9dc7230bb69a_12 e :=
  conflict_iff _ _
example : tests check_9dc7230bb69a_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第十九条（节选）　民用建筑节能各分项工程完工后，建设单位应当及时组织建筑节能专项验收；
分句条件义务
-/
def check_9dc7230bb69a_19 : Branch := ⟨.d, "民用建筑节能各分项工程完工后", "建设单位", "及时组织建筑节能专项验收", ""⟩
theorem rule_9dc7230bb69a_19 (e) :
    evaluate check_9dc7230bb69a_19 e = .opposed ↔ Violated check_9dc7230bb69a_19 e :=
  conflict_iff _ _
example : tests check_9dc7230bb69a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十一条（节选）　围护结构保温工程在保修范围和保修期内发生质量问题的，施工单位应当履行保修义务，并对造成的损失依法承担赔偿责任。
条件下的两项义务
-/
def check_9dc7230bb69a_21 : Branch := ⟨.dd, "围护结构保温工程在保修范围和保修期内发生质量问题的", "施工单位", "履行保修义务", "对造成的损失依法承担赔偿责任"⟩
theorem rule_9dc7230bb69a_21 (e) :
    evaluate check_9dc7230bb69a_21 e = .opposed ↔ Violated check_9dc7230bb69a_21 e :=
  conflict_iff _ _
example : tests check_9dc7230bb69a_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第五条（节选）　城镇建设、村庄改造、道路修建、河流治理时，建设、交通、水利、林业等有关行政主管部门应当规划出相应的绿化用地，并组织植树造林。
条件下的两项义务
-/
def check_bba5986f57b5_5 : Branch := ⟨.dd, "城镇建设、村庄改造、道路修建、河流治理时", "建设、交通、水利、林业等有关行政主管部门", "规划出相应的绿化用地", "组织植树造林"⟩
theorem rule_bba5986f57b5_5 (e) :
    evaluate check_bba5986f57b5_5 e = .opposed ↔ Violated check_bba5986f57b5_5 e :=
  conflict_iff _ _
example : tests check_bba5986f57b5_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第十二条（节选）　确因国家发展战略和国计民生需要建设的，应当进行科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_24f50eb6686a_12 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "进行科学论证", "依法办理审批手续"⟩
theorem rule_24f50eb6686a_12 (e) :
    evaluate check_24f50eb6686a_12 e = .opposed ↔ Violated check_24f50eb6686a_12 e :=
  conflict_iff _ _
example : tests check_24f50eb6686a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第十九条（节选）　生产建设项目停建、缓建或者停工、停产的，生产建设单位应当对可能造成水土流失的裸露面、废渣采取覆盖、拦挡、坡面防护、防洪排导等水土保持措施，消除水土流失隐患。
分句条件义务
-/
def check_24f50eb6686a_19 : Branch := ⟨.d, "生产建设项目停建、缓建或者停工、停产的", "生产建设单位", "对可能造成水土流失的裸露面、废渣采取覆盖、拦挡、坡面防护、防洪排导等水土保持措施，消除水土流失隐患", ""⟩
theorem rule_24f50eb6686a_19 (e) :
    evaluate check_24f50eb6686a_19 e = .opposed ↔ Violated check_24f50eb6686a_19 e :=
  conflict_iff _ _
example : tests check_24f50eb6686a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二十五条（节选）　被监理单位拒不整改或者不停止施工的，监理单位应当及时向水行政主管部门报告。
分句条件义务
-/
def check_24f50eb6686a_25 : Branch := ⟨.d, "被监理单位拒不整改或者不停止施工的", "监理单位", "及时向水行政主管部门报告", ""⟩
theorem rule_24f50eb6686a_25 (e) :
    evaluate check_24f50eb6686a_25 e = .opposed ↔ Violated check_24f50eb6686a_25 e :=
  conflict_iff _ _
example : tests check_24f50eb6686a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十二条（节选）　从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_dc53312064fc_22 : Branch := ⟨.d, "从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_dc53312064fc_22 (e) :
    evaluate check_dc53312064fc_22 e = .opposed ↔ Violated check_dc53312064fc_22 e :=
  conflict_iff _ _
example : tests check_dc53312064fc_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十九条（节选）　在火灾多发季节、重大节日、重大活动前或者期间，应当组织监督抽查。
分句条件义务
-/
def check_7e20130375a1_49 : Branch := ⟨.d, "在火灾多发季节、重大节日、重大活动前或者期间", "", "组织监督抽查", ""⟩
theorem rule_7e20130375a1_49 (e) :
    evaluate check_7e20130375a1_49 e = .opposed ↔ Violated check_7e20130375a1_49 e :=
  conflict_iff _ _
example : tests check_7e20130375a1_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第三十六条（节选）　燃气管道达到设计使用年限、遭遇重大自然灾害、腐蚀损坏严重或者发生较大以上事故的，管道燃气经营企业应当组织安全评价，并根据评价结果采取维护、更新和报废等措施。
条件下的两项义务
-/
def check_01e3bef050d1_36 : Branch := ⟨.dd, "燃气管道达到设计使用年限、遭遇重大自然灾害、腐蚀损坏严重或者发生较大以上事故的", "管道燃气经营企业", "组织安全评价", "根据评价结果采取维护、更新和报废等措施"⟩
theorem rule_01e3bef050d1_36 (e) :
    evaluate check_01e3bef050d1_36 e = .opposed ↔ Violated check_01e3bef050d1_36 e :=
  conflict_iff _ _
example : tests check_01e3bef050d1_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第二十二条（节选）　达到召开首次业主大会会议条件的，建设单位或者前期物业服务企业应当在物业服务区域内公示，并向街道办事处、镇人民政府和区县城市管理部门书面报告物业服务区域内物业总建筑面积、总户数、物业交付时间以及交付业主人数、交付面积等情况。
条件下的两项义务
-/
def check_a19fcb1ab656_22 : Branch := ⟨.dd, "达到召开首次业主大会会议条件的", "建设单位或者前期物业服务企业", "在物业服务区域内公示", "向街道办事处、镇人民政府和区县城市管理部门书面报告物业服务区域内物业总建筑面积、总户数、物业交付时间以及交付业主人数、交付面积等情况"⟩
theorem rule_a19fcb1ab656_22 (e) :
    evaluate check_a19fcb1ab656_22 e = .opposed ↔ Violated check_a19fcb1ab656_22 e :=
  conflict_iff _ _
example : tests check_a19fcb1ab656_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第五十条（节选）　原物业服务人不得以业主欠交物业服务费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。
两项禁止
-/
def check_a19fcb1ab656_50 : Branch := ⟨.bb, "", "原物业服务人", "以业主欠交物业服务费、对业主共同决定有异议等为由拒绝办理交接", "以任何理由阻挠新物业服务人进场服务"⟩
theorem rule_a19fcb1ab656_50 (e) :
    evaluate check_a19fcb1ab656_50 e = .opposed ↔ Violated check_a19fcb1ab656_50 e :=
  conflict_iff _ _
example : tests check_a19fcb1ab656_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第五十四条（节选）　物业服务人不得擅自调整约定的物业服务收费标准，不得强制要求业主预付物业服务费。
两项禁止
-/
def check_a19fcb1ab656_54 : Branch := ⟨.bb, "", "物业服务人", "擅自调整约定的物业服务收费标准", "强制要求业主预付物业服务费"⟩
theorem rule_a19fcb1ab656_54 (e) :
    evaluate check_a19fcb1ab656_54 e = .opposed ↔ Violated check_a19fcb1ab656_54 e :=
  conflict_iff _ _
example : tests check_a19fcb1ab656_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第六十三条（节选）　物业服务人对住宅装饰装修活动进行巡查时，业主、物业使用人应当予以配合，不得拒绝和阻碍。
条件下的义务与禁止
-/
def check_a19fcb1ab656_63 : Branch := ⟨.db, "物业服务人对住宅装饰装修活动进行巡查时", "业主、物业使用人", "予以配合", "拒绝和阻碍"⟩
theorem rule_a19fcb1ab656_63 (e) :
    evaluate check_a19fcb1ab656_63 e = .opposed ↔ Violated check_a19fcb1ab656_63 e :=
  conflict_iff _ _
example : tests check_a19fcb1ab656_63 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第十七条（节选）　购买时，应当索取、查验涉水产品卫生许可批准文件和消毒产品生产企业卫生许可证、产品卫生安全评价报告，并记录产品名称、购入渠道、数量等有关信息。
条件下的两项义务
-/
def check_7b057df54041_17 : Branch := ⟨.dd, "购买时", "", "索取、查验涉水产品卫生许可批准文件和消毒产品生产企业卫生许可证、产品卫生安全评价报告", "记录产品名称、购入渠道、数量等有关信息"⟩
theorem rule_7b057df54041_17 (e) :
    evaluate check_7b057df54041_17 e = .opposed ↔ Violated check_7b057df54041_17 e :=
  conflict_iff _ _
example : tests check_7b057df54041_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第二十九条（节选）　有关部门接到投诉举报后，应当及时对投诉举报的内容调查核实、依法处理，并按照规定时限回复投诉举报人。
条件下的两项义务
-/
def check_7b057df54041_29 : Branch := ⟨.dd, "有关部门接到投诉举报后", "", "及时对投诉举报的内容调查核实、依法处理", "按照规定时限回复投诉举报人"⟩
theorem rule_7b057df54041_29 (e) :
    evaluate check_7b057df54041_29 e = .opposed ↔ Violated check_7b057df54041_29 e :=
  conflict_iff _ _
example : tests check_7b057df54041_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第十二条（节选）　任何单位和个人不得将医疗废物随意丢弃、堆放、填埋，不得与生活垃圾混放。
两项禁止
-/
def check_4acb9d271eeb_12 : Branch := ⟨.bb, "", "任何单位和个人", "将医疗废物随意丢弃、堆放、填埋", "与生活垃圾混放"⟩
theorem rule_4acb9d271eeb_12 (e) :
    evaluate check_4acb9d271eeb_12 e = .opposed ↔ Violated check_4acb9d271eeb_12 e :=
  conflict_iff _ _
example : tests check_4acb9d271eeb_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第十三条（节选）　发生危险、有害化学物品泄漏事故时，驾驶人员、押运人员应当立即采取措施，并依法及时报告有关部门。
条件下的两项义务
-/
def check_4acb9d271eeb_13 : Branch := ⟨.dd, "发生危险、有害化学物品泄漏事故时", "驾驶人员、押运人员", "立即采取措施", "依法及时报告有关部门"⟩
theorem rule_4acb9d271eeb_13 (e) :
    evaluate check_4acb9d271eeb_13 e = .opposed ↔ Violated check_4acb9d271eeb_13 e :=
  conflict_iff _ _
example : tests check_4acb9d271eeb_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第二十二条（节选）　造成损失的，应当予以赔偿。
分句条件义务
-/
def check_4acb9d271eeb_22 : Branch := ⟨.d, "造成损失的", "", "予以赔偿", ""⟩
theorem rule_4acb9d271eeb_22 (e) :
    evaluate check_4acb9d271eeb_22 e = .opposed ↔ Violated check_4acb9d271eeb_22 e :=
  conflict_iff _ _
example : tests check_4acb9d271eeb_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第二十八条（节选）　相关信息发生变更的，应当及时重新录入，并对信息的真实性、完整性负责。
条件下的两项义务
-/
def check_67190466cbb5_28 : Branch := ⟨.dd, "相关信息发生变更的", "", "及时重新录入", "对信息的真实性、完整性负责"⟩
theorem rule_67190466cbb5_28 (e) :
    evaluate check_67190466cbb5_28 e = .opposed ↔ Violated check_67190466cbb5_28 e :=
  conflict_iff _ _
example : tests check_67190466cbb5_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第三十五条（节选）　特种设备检验机构接到监督检验、定期检验要求后，应当按照约定的时间及时实施现场检验，并在规定时限内出具检验报告。
条件下的两项义务
-/
def check_67190466cbb5_35 : Branch := ⟨.dd, "特种设备检验机构接到监督检验、定期检验要求后", "", "按照约定的时间及时实施现场检验", "在规定时限内出具检验报告"⟩
theorem rule_67190466cbb5_35 (e) :
    evaluate check_67190466cbb5_35 e = .opposed ↔ Violated check_67190466cbb5_35 e :=
  conflict_iff _ _
example : tests check_67190466cbb5_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十四条（节选）　当事人不愿调解或者调解不成的，应当及时作出裁决。
分句条件义务
-/
def check_20d9fd2edc59_34 : Branch := ⟨.d, "当事人不愿调解或者调解不成的", "", "及时作出裁决", ""⟩
theorem rule_20d9fd2edc59_34 (e) :
    evaluate check_20d9fd2edc59_34 e = .opposed ↔ Violated check_20d9fd2edc59_34 e :=
  conflict_iff _ _
example : tests check_20d9fd2edc59_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第十一条（节选）　举行重大庆典活动、拍摄影视作品等确需举办焰火晚会以及其他大型燃放活动的，应当经公安机关依照有关规定批准，并按批准的时间、地点、种类、规格、数量燃放。
条件下的两项义务
-/
def check_61b347cb2aa0_11 : Branch := ⟨.dd, "举行重大庆典活动、拍摄影视作品等确需举办焰火晚会以及其他大型燃放活动的", "", "经公安机关依照有关规定批准", "按批准的时间、地点、种类、规格、数量燃放"⟩
theorem rule_61b347cb2aa0_11 (e) :
    evaluate check_61b347cb2aa0_11 e = .opposed ↔ Violated check_61b347cb2aa0_11 e :=
  conflict_iff _ _
example : tests check_61b347cb2aa0_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第二十六条（节选）　公共机构应当优先采购列入国家和省节能产品、设备政府采购名录中的产品、设备，不得采购和使用国家、省明令淘汰的用能产品、设备。
义务与禁止
-/
def check_95c5e029e881_26 : Branch := ⟨.db, "", "公共机构", "优先采购列入国家和省节能产品、设备政府采购名录中的产品、设备", "采购和使用国家、省明令淘汰的用能产品、设备"⟩
theorem rule_95c5e029e881_26 (e) :
    evaluate check_95c5e029e881_26 e = .opposed ↔ Violated check_95c5e029e881_26 e :=
  conflict_iff _ _
example : tests check_95c5e029e881_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第二十五条（节选）　造成损失的，应当予以赔偿。
分句条件义务
-/
def check_8036a5a74981_25 : Branch := ⟨.d, "造成损失的", "", "予以赔偿", ""⟩
theorem rule_8036a5a74981_25 (e) :
    evaluate check_8036a5a74981_25 e = .opposed ↔ Violated check_8036a5a74981_25 e :=
  conflict_iff _ _
example : tests check_8036a5a74981_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三十四条（节选）　考核不合格的，应当责令限期整改。
分句条件义务
-/
def check_a3808cc90842_34 : Branch := ⟨.d, "考核不合格的", "", "责令限期整改", ""⟩
theorem rule_a3808cc90842_34 (e) :
    evaluate check_a3808cc90842_34 e = .opposed ↔ Violated check_a3808cc90842_34 e :=
  conflict_iff _ _
example : tests check_a3808cc90842_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第四十一条（节选）　发生突发事件时，应当设置临时专用通道；
分句条件义务
-/
def check_a3808cc90842_41 : Branch := ⟨.d, "发生突发事件时", "", "设置临时专用通道", ""⟩
theorem rule_a3808cc90842_41 (e) :
    evaluate check_a3808cc90842_41 e = .opposed ↔ Violated check_a3808cc90842_41 e :=
  conflict_iff _ _
example : tests check_a3808cc90842_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第九条（节选）　超过用水定额的，应当采取节水措施。
分句条件义务
-/
def check_1dbdd09f77f2_9 : Branch := ⟨.d, "超过用水定额的", "", "采取节水措施", ""⟩
theorem rule_1dbdd09f77f2_9 (e) :
    evaluate check_1dbdd09f77f2_9 e = .opposed ↔ Violated check_1dbdd09f77f2_9 e :=
  conflict_iff _ _
example : tests check_1dbdd09f77f2_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
