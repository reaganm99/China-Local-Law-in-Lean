import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_d3f3ca786257_38 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_d3f3ca786257_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d3f3ca786257_38 s xs = hit check_d3f3ca786257_38.mode ↔
      s = .yes ∧ xs.length = count check_d3f3ca786257_38 ∧ witness check_d3f3ca786257_38.mode ∈ xs :=
  hit_iff check_d3f3ca786257_38 s xs
example : tests check_d3f3ca786257_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第十六条（节选）　村民申请建设住宅，应当向村民委员会提出申请，并提供下列材料：（一）农村宅基地和建房（规划许可）申请表；（二）农村宅基地使用承诺书；（三）住宅建设工程设计方案或者政府免费提供的住宅建筑设计图；（四）申请人身份证和户口簿。
逐项履行和适用性核对
-/
def check_3b7e8ad42dc8_16 : Rule :=
  ⟨"村民申请建设住宅，应当向村民委员会提出申请，并提供下列材料：", .joint, "农村宅基地和建房（规划许可）申请表", "农村宅基地使用承诺书", ["住宅建设工程设计方案或者政府免费提供的住宅建筑设计图",
   "申请人身份证和户口簿"]⟩
theorem rule_3b7e8ad42dc8_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3b7e8ad42dc8_16 s xs = hit check_3b7e8ad42dc8_16.mode ↔
      s = .yes ∧ xs.length = count check_3b7e8ad42dc8_16 ∧ witness check_3b7e8ad42dc8_16.mode ∈ xs :=
  hit_iff check_3b7e8ad42dc8_16 s xs
example : tests check_3b7e8ad42dc8_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第十六条（节选）　生产企业应当采购符合国家标准的防静电用品，建立导静电设施定期检查、检测、维护制度，开展下列安全排查和检测工作：（一）涉药机械设备直接静电接地；（二）涉药工作台防静电材料铺设和间接静电接地；（三）涉药工器具、危险场所入口人体静电释放（指示）装置；（四）危险场所作业人员穿着防静电服装；（五）按照国家有关技术标准保持涉药作业工房、场地的湿度。
逐项履行和适用性核对
-/
def check_414fb8b19e32_16 : Rule :=
  ⟨"生产企业应当采购符合国家标准的防静电用品，建立导静电设施定期检查、检测、维护制度，开展下列安全排查和检测工作：", .joint, "涉药机械设备直接静电接地", "涉药工作台防静电材料铺设和间接静电接地", ["涉药工器具、危险场所入口人体静电释放（指示）装置",
   "危险场所作业人员穿着防静电服装",
   "按照国家有关技术标准保持涉药作业工房、场地的湿度"]⟩
theorem rule_414fb8b19e32_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_414fb8b19e32_16 s xs = hit check_414fb8b19e32_16.mode ↔
      s = .yes ∧ xs.length = count check_414fb8b19e32_16 ∧ witness check_414fb8b19e32_16.mode ∈ xs :=
  hit_iff check_414fb8b19e32_16 s xs
example : tests check_414fb8b19e32_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第十五条（节选）　燃气经营企业应当建立和完善各项安全保障制度，并遵守下列规定：（一）制定供气保障方案；（二）对承担管理责任的燃气设施进行巡查维护、检修和申报检验，并根据生产运行状况，对燃气设施进行安全评估；（三）保证维持正常运营和保障安全生产条件所需的资金投入；（四）建立相应的机制，加强对全员安全生产责任制落实情况的监督考核，落实全员安全生产责任制，按规定配备安全生产管理人员；（五）建立员工岗位培训制度，主要负责人和安全生产管理人员应当经专业培训并考核合格；（六）按照国家和省、市的有关规定向燃气主管部门报告生产运营、安全生产和用户服务等情况；（七）法律、法规关于安全保障的其他规定。
逐项履行和适用性核对
-/
def check_a17f0c8551a5_15 : Rule :=
  ⟨"燃气经营企业应当建立和完善各项安全保障制度，并遵守下列规定：", .joint, "制定供气保障方案", "对承担管理责任的燃气设施进行巡查维护、检修和申报检验，并根据生产运行状况，对燃气设施进行安全评估", ["保证维持正常运营和保障安全生产条件所需的资金投入",
   "建立相应的机制，加强对全员安全生产责任制落实情况的监督考核，落实全员安全生产责任制，按规定配备安全生产管理人员",
   "建立员工岗位培训制度，主要负责人和安全生产管理人员应当经专业培训并考核合格",
   "按照国家和省、市的有关规定向燃气主管部门报告生产运营、安全生产和用户服务等情况",
   "法律、法规关于安全保障的其他规定"]⟩
theorem rule_a17f0c8551a5_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a17f0c8551a5_15 s xs = hit check_a17f0c8551a5_15.mode ↔
      s = .yes ∧ xs.length = count check_a17f0c8551a5_15 ∧ witness check_a17f0c8551a5_15.mode ∈ xs :=
  hit_iff check_a17f0c8551a5_15 s xs
example : tests check_a17f0c8551a5_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
