import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十四条（节选）　经营者不得有下列变相提高或者压低价格的行为：（一）抬高商品或者服务等级，按高等级价格结算的；（二）降低商品质量、规格，降低服务标准或者减少服务内容，未予标示仍按原价结算的；（三）压低粮食、棉花、烟叶、蚕茧等农副产品和其他商品等级收购商品，按低价结算的；（四）其他违法违规变相提高或者压低价格的行为。
逐项禁止与行为发生核对
-/
def check_1a4f310e09fc_14 : Rule :=
  ⟨"经营者不得有下列变相提高或者压低价格的行为：", .ban, "抬高商品或者服务等级，按高等级价格结算的", "降低商品质量、规格，降低服务标准或者减少服务内容，未予标示仍按原价结算的", ["压低粮食、棉花、烟叶、蚕茧等农副产品和其他商品等级收购商品，按低价结算的",
   "其他违法违规变相提高或者压低价格的行为"]⟩
theorem rule_1a4f310e09fc_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1a4f310e09fc_14 s xs = hit check_1a4f310e09fc_14.mode ↔
      s = .yes ∧ xs.length = count check_1a4f310e09fc_14 ∧ witness check_1a4f310e09fc_14.mode ∈ xs :=
  hit_iff check_1a4f310e09fc_14 s xs
example : tests check_1a4f310e09fc_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第四十二条（节选）　价格主管部门进行价格监督检查时，可以行使下列职权：（一）询问当事人或者有关人员，要求其提供证明材料以及与价格违法行为有关的其他资料；（二）查询、复制与价格违法行为有关的账簿、单据、凭证、电子数据、文件及其他资料，核对与价格违法行为有关的银行资料，可以通过录音、录像、拍照等方式收集有关证据材料；（三）检查与价格违法行为有关的财物，可以责令当事人暂停相关经营行为；（四）在证据可能灭失或者以后难以获取的情况下，可以依法先行登记保存。
逐项可选行为核对
-/
def check_1a4f310e09fc_42 : Rule :=
  ⟨"价格主管部门进行价格监督检查时，可以行使下列职权：", .option, "询问当事人或者有关人员，要求其提供证明材料以及与价格违法行为有关的其他资料", "查询、复制与价格违法行为有关的账簿、单据、凭证、电子数据、文件及其他资料，核对与价格违法行为有关的银行资料，可以通过录音、录像、拍照等方式收集有关证据材料", ["检查与价格违法行为有关的财物，可以责令当事人暂停相关经营行为",
   "在证据可能灭失或者以后难以获取的情况下，可以依法先行登记保存"]⟩
theorem rule_1a4f310e09fc_42 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1a4f310e09fc_42 s xs = hit check_1a4f310e09fc_42.mode ↔
      s = .yes ∧ xs.length = count check_1a4f310e09fc_42 ∧ witness check_1a4f310e09fc_42.mode ∈ xs :=
  hit_iff check_1a4f310e09fc_42 s xs
example : tests check_1a4f310e09fc_42 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十一条（节选）　〔代表权利〕职工代表享有下列权利：（一）选举权、被选举权和表决权；（二）参加职工代表大会及其工作机构组织的民主管理活动；（三）对企业执行职工代表大会决议情况进行监督、检查。
逐项权利行使核对
-/
def check_e69b71c6de7d_21 : Rule :=
  ⟨"〔代表权利〕职工代表享有下列权利：", .right, "选举权、被选举权和表决权", "参加职工代表大会及其工作机构组织的民主管理活动", ["对企业执行职工代表大会决议情况进行监督、检查"]⟩
theorem rule_e69b71c6de7d_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e69b71c6de7d_21 s xs = hit check_e69b71c6de7d_21.mode ↔
      s = .yes ∧ xs.length = count check_e69b71c6de7d_21 ∧ witness check_e69b71c6de7d_21.mode ∈ xs :=
  hit_iff check_e69b71c6de7d_21 s xs
example : tests check_e69b71c6de7d_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第四十条（节选）　政府部门及其工作人员应当按照有利于市场主体的原则办理政务服务事项，并遵守下列规定：（一）按照办事指南的规定办理政务服务事项，不得对市场主体提出规定以外的要求；（二）能够通过政府部门之间信息共享获取的材料，不得要求市场主体提供；（三）需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延；（四）同一政务服务事项在同等情况下，应当同标准受理、同标准办理，不得差别对待；（五）遵守工作纪律，不得与市场主体有任何影响依法履职的交往。
逐项履行和适用性核对
-/
def check_7d5f79c19065_40 : Rule :=
  ⟨"政府部门及其工作人员应当按照有利于市场主体的原则办理政务服务事项，并遵守下列规定：", .joint, "按照办事指南的规定办理政务服务事项，不得对市场主体提出规定以外的要求", "能够通过政府部门之间信息共享获取的材料，不得要求市场主体提供", ["需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延",
   "同一政务服务事项在同等情况下，应当同标准受理、同标准办理，不得差别对待",
   "遵守工作纪律，不得与市场主体有任何影响依法履职的交往"]⟩
theorem rule_7d5f79c19065_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7d5f79c19065_40 s xs = hit check_7d5f79c19065_40.mode ↔
      s = .yes ∧ xs.length = count check_7d5f79c19065_40 ∧ witness check_7d5f79c19065_40.mode ∈ xs :=
  hit_iff check_7d5f79c19065_40 s xs
example : tests check_7d5f79c19065_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十二条（节选）　省地方性法规有以下情况之一的，由省人民代表大会常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_83bf6fcfef56_42 : Rule :=
  ⟨"省地方性法规有以下情况之一的，由省人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_83bf6fcfef56_42 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_83bf6fcfef56_42 s xs = hit check_83bf6fcfef56_42.mode ↔
      s = .yes ∧ xs.length = count check_83bf6fcfef56_42 ∧ witness check_83bf6fcfef56_42.mode ∈ xs :=
  hit_iff check_83bf6fcfef56_42 s xs
example : tests check_83bf6fcfef56_42 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十条（节选）　参加房地产开发项目投标的企业应具备下列条件：（一）持有工商行政管理部门核发的营业执照；（二）具有占投标项目总投资25%以上的自有资金；（三）具有同投标项目相适应的房地产开发企业资质。
逐项履行和适用性核对
-/
def check_08a127f5685d_10 : Rule :=
  ⟨"参加房地产开发项目投标的企业应具备下列条件：", .joint, "持有工商行政管理部门核发的营业执照", "具有占投标项目总投资25%以上的自有资金", ["具有同投标项目相适应的房地产开发企业资质"]⟩
theorem rule_08a127f5685d_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_08a127f5685d_10 s xs = hit check_08a127f5685d_10.mode ↔
      s = .yes ∧ xs.length = count check_08a127f5685d_10 ∧ witness check_08a127f5685d_10.mode ∈ xs :=
  hit_iff check_08a127f5685d_10 s xs
example : tests check_08a127f5685d_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第十七条（节选）　慈善组织开展公开募捐，应当依法向其登记的民政部门申请取得公开募捐资格，并遵守下列规定：（一）按照章程载明的宗旨和业务范围，确定募捐目的和募得款物使用计划；（二）履行必要的决策程序；（三）使用本组织账户；（四）建立公开募捐信息档案，妥善保管、方便查阅；（五）法律、法规的其他相关规定。
逐项履行和适用性核对
-/
def check_ede803ddb212_17 : Rule :=
  ⟨"慈善组织开展公开募捐，应当依法向其登记的民政部门申请取得公开募捐资格，并遵守下列规定：", .joint, "按照章程载明的宗旨和业务范围，确定募捐目的和募得款物使用计划", "履行必要的决策程序", ["使用本组织账户",
   "建立公开募捐信息档案，妥善保管、方便查阅",
   "法律、法规的其他相关规定"]⟩
theorem rule_ede803ddb212_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ede803ddb212_17 s xs = hit check_ede803ddb212_17.mode ↔
      s = .yes ∧ xs.length = count check_ede803ddb212_17 ∧ witness check_ede803ddb212_17.mode ∈ xs :=
  hit_iff check_ede803ddb212_17 s xs
example : tests check_ede803ddb212_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十条（节选）　村民会议行使下列职权：（一）讨论决定涉及全体村民利益的事项;（二）审议村民委员会的年度工作报告、财务收支情况；（三）制定和修改本村村民自治章程、村规民约、村民委员会选举办法等；（四）评议村民委员会成员和村民监督委员会成员的工作；（五）撤销或者变更村民委员会不适当的决定；（六）撤销或者变更村民代表会议不适当的决定；（七）法律、法规规定的其他职权。
逐项权利行使核对
-/
def check_30bb1f1dd100_20 : Rule :=
  ⟨"村民会议行使下列职权：", .right, "讨论决定涉及全体村民利益的事项", "审议村民委员会的年度工作报告、财务收支情况", ["制定和修改本村村民自治章程、村规民约、村民委员会选举办法等",
   "评议村民委员会成员和村民监督委员会成员的工作",
   "撤销或者变更村民委员会不适当的决定",
   "撤销或者变更村民代表会议不适当的决定",
   "法律、法规规定的其他职权"]⟩
theorem rule_30bb1f1dd100_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_30bb1f1dd100_20 s xs = hit check_30bb1f1dd100_20.mode ↔
      s = .yes ∧ xs.length = count check_30bb1f1dd100_20 ∧ witness check_30bb1f1dd100_20.mode ∈ xs :=
  hit_iff check_30bb1f1dd100_20 s xs
example : tests check_30bb1f1dd100_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第六条（节选）　县级以上渔业行政主管部门及其所属的渔政监督管理机构的渔政检查人员履行监督检查职责时，有权采取下列措施：（一）要求被检查者提供有关文件、证照、资料；（二）要求被检查者就有关问题做出说明；（三）进入被检查者的生产场所进行检查。
逐项可选行为核对
-/
def check_94e5dbdee1f6_6 : Rule :=
  ⟨"县级以上渔业行政主管部门及其所属的渔政监督管理机构的渔政检查人员履行监督检查职责时，有权采取下列措施：", .option, "要求被检查者提供有关文件、证照、资料", "要求被检查者就有关问题做出说明", ["进入被检查者的生产场所进行检查"]⟩
theorem rule_94e5dbdee1f6_6 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_94e5dbdee1f6_6 s xs = hit check_94e5dbdee1f6_6.mode ↔
      s = .yes ∧ xs.length = count check_94e5dbdee1f6_6 ∧ witness check_94e5dbdee1f6_6.mode ∈ xs :=
  hit_iff check_94e5dbdee1f6_6 s xs
example : tests check_94e5dbdee1f6_6 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十八条（节选）　建设工程质量安全监督机构履行监督检查职责时，可以采取下列措施：（一）进入施工现场进行检查；（二）要求被检查单位提供建设工程质量和安全生产的文件和资料；（三）纠正违反建设工程质量和安全生产要求的行为，并依法予以处理；（四）责令被检查单位立即排除建设工程质量和安全生产事故隐患，重大安全事故隐患排除前或者排除过程中无法保证安全的，责令从危险区域内撤出作业人员或者暂时停止施工；（五）法律、法规授权可以采取的其他措施。
逐项可选行为核对
-/
def check_942a65b11222_58 : Rule :=
  ⟨"建设工程质量安全监督机构履行监督检查职责时，可以采取下列措施：", .option, "进入施工现场进行检查", "要求被检查单位提供建设工程质量和安全生产的文件和资料", ["纠正违反建设工程质量和安全生产要求的行为，并依法予以处理",
   "责令被检查单位立即排除建设工程质量和安全生产事故隐患，重大安全事故隐患排除前或者排除过程中无法保证安全的，责令从危险区域内撤出作业人员或者暂时停止施工",
   "法律、法规授权可以采取的其他措施"]⟩
theorem rule_942a65b11222_58 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_942a65b11222_58 s xs = hit check_942a65b11222_58.mode ↔
      s = .yes ∧ xs.length = count check_942a65b11222_58 ∧ witness check_942a65b11222_58.mode ∈ xs :=
  hit_iff check_942a65b11222_58 s xs
example : tests check_942a65b11222_58 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十六条（节选）　水政监督检查人员履行监督检查职责时，有权采取下列措施：（一）要求被检查单位或者个人提供有关文件、证照、资料；（二）要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明；（三）进入现场进行调查、取证。
逐项可选行为核对
-/
def check_882d21ad74e2_46 : Rule :=
  ⟨"水政监督检查人员履行监督检查职责时，有权采取下列措施：", .option, "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明", ["进入现场进行调查、取证"]⟩
theorem rule_882d21ad74e2_46 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_882d21ad74e2_46 s xs = hit check_882d21ad74e2_46.mode ↔
      s = .yes ∧ xs.length = count check_882d21ad74e2_46 ∧ witness check_882d21ad74e2_46.mode ∈ xs :=
  hit_iff check_882d21ad74e2_46 s xs
example : tests check_882d21ad74e2_46 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十二条（节选）　船舶航行应当具备以下条件：（一）经船舶检验机构依法检验并持有合格的船舶检验证书；（二）经交通运输主管部门依法登记并持有登记证书；（三）按规定配备有合格职务证书的相应船员；（四）按照国家规定应当投保船舶险的船舶应当持有保险文书或者证明文件；（五）配备必要的航行资料，并符合其他适航规定。
逐项履行和适用性核对
-/
def check_6a6d80b280cc_32 : Rule :=
  ⟨"船舶航行应当具备以下条件：", .joint, "经船舶检验机构依法检验并持有合格的船舶检验证书", "经交通运输主管部门依法登记并持有登记证书", ["按规定配备有合格职务证书的相应船员",
   "按照国家规定应当投保船舶险的船舶应当持有保险文书或者证明文件",
   "配备必要的航行资料，并符合其他适航规定"]⟩
theorem rule_6a6d80b280cc_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6a6d80b280cc_32 s xs = hit check_6a6d80b280cc_32.mode ↔
      s = .yes ∧ xs.length = count check_6a6d80b280cc_32 ∧ witness check_6a6d80b280cc_32.mode ∈ xs :=
  hit_iff check_6a6d80b280cc_32 s xs
example : tests check_6a6d80b280cc_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十五条（节选）　消费者因商品或者服务出现故障或者质量问题要求修理、更换、重作、退货、退还货款或者服务费用、赔偿损失，或者因数量不足要求补足数量的，经营者应当按照法律、法规规定或者与消费者的约定及时履行义务，不得有下列故意拖延或者无理拒绝的行为：（一）对消费者提出履行义务的要求五日内未作出具体处理答复的；（二）经营者未按照法律、法规规定或者与消费者约定期限履行义务的；（三）对有关行政主管部门、消费者权益保护委员会提出履行义务的要求五日内未作出具体处理答复的。
逐项禁止与行为发生核对
-/
def check_79513a30ca8f_25 : Rule :=
  ⟨"消费者因商品或者服务出现故障或者质量问题要求修理、更换、重作、退货、退还货款或者服务费用、赔偿损失，或者因数量不足要求补足数量的，经营者应当按照法律、法规规定或者与消费者的约定及时履行义务，不得有下列故意拖延或者无理拒绝的行为：", .ban, "对消费者提出履行义务的要求五日内未作出具体处理答复的", "经营者未按照法律、法规规定或者与消费者约定期限履行义务的", ["对有关行政主管部门、消费者权益保护委员会提出履行义务的要求五日内未作出具体处理答复的"]⟩
theorem rule_79513a30ca8f_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_79513a30ca8f_25 s xs = hit check_79513a30ca8f_25.mode ↔
      s = .yes ∧ xs.length = count check_79513a30ca8f_25 ∧ witness check_79513a30ca8f_25.mode ∈ xs :=
  hit_iff check_79513a30ca8f_25 s xs
example : tests check_79513a30ca8f_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六十二条（节选）　消费者和经营者发生消费者权益争议的，可以通过下列途径解决：（一）与经营者协商和解；（二）请求消费者权益保护委员会或者依法成立的其他调解组织调解；（三）向有关行政部门投诉；（四）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_79513a30ca8f_62 : Rule :=
  ⟨"消费者和经营者发生消费者权益争议的，可以通过下列途径解决：", .option, "与经营者协商和解", "请求消费者权益保护委员会或者依法成立的其他调解组织调解", ["向有关行政部门投诉",
   "根据与经营者达成的仲裁协议提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_79513a30ca8f_62 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_79513a30ca8f_62 s xs = hit check_79513a30ca8f_62.mode ↔
      s = .yes ∧ xs.length = count check_79513a30ca8f_62 ∧ witness check_79513a30ca8f_62.mode ∈ xs :=
  hit_iff check_79513a30ca8f_62 s xs
example : tests check_79513a30ca8f_62 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第二十八条（节选）　禁止下列收费行为：（一）将国家机关职责范围内的公务活动变无偿为有偿收取费用的；（二）将国家机关的职能转移、分解到下属事业单位或者经济实体，进行有偿服务收取费用的；（三）利用管理职权和行业垄断地位强行服务从中谋利和搭车收费的；（四）利用管理职权和行业垄断地位，以保证金、抵押金、储蓄金和集资、赞助等形式变相收费的；（五）擅自将行政事业性收费转为经营性服务收费的；（六）自定收费标准或者采取分解收费项目、重复收费、扩大收费范围等方式变相提高收费标准收费的；（七）对取消的收费项目继续收费的；（八）不按照规定提供服务而收费的；（九）提前或者推迟执行收费标准收费的；（十）其他违反法律、法规规定收费的。
逐项禁止与行为发生核对
-/
def check_3a6329e2eed0_28 : Rule :=
  ⟨"禁止下列收费行为：", .ban, "将国家机关职责范围内的公务活动变无偿为有偿收取费用的", "将国家机关的职能转移、分解到下属事业单位或者经济实体，进行有偿服务收取费用的", ["利用管理职权和行业垄断地位强行服务从中谋利和搭车收费的",
   "利用管理职权和行业垄断地位，以保证金、抵押金、储蓄金和集资、赞助等形式变相收费的",
   "擅自将行政事业性收费转为经营性服务收费的",
   "自定收费标准或者采取分解收费项目、重复收费、扩大收费范围等方式变相提高收费标准收费的",
   "对取消的收费项目继续收费的",
   "不按照规定提供服务而收费的",
   "提前或者推迟执行收费标准收费的",
   "其他违反法律、法规规定收费的"]⟩
theorem rule_3a6329e2eed0_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3a6329e2eed0_28 s xs = hit check_3a6329e2eed0_28.mode ↔
      s = .yes ∧ xs.length = count check_3a6329e2eed0_28 ∧ witness check_3a6329e2eed0_28.mode ∈ xs :=
  hit_iff check_3a6329e2eed0_28 s xs
example : tests check_3a6329e2eed0_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三十八条（节选）　县（市、区）市场监督管理部门对食品小作坊、小餐饮和食品摊贩履行食品安全监督管理职责时，有权采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料；（四）查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的工具、设备；（五）查封违法从事食品生产经营活动的场所。
逐项可选行为核对
-/
def check_24bcf4fbd2f5_38 : Rule :=
  ⟨"县（市、区）市场监督管理部门对食品小作坊、小餐饮和食品摊贩履行食品安全监督管理职责时，有权采取下列措施：", .option, "进入生产经营场所实施现场检查", "对生产经营的食品进行抽样检验", ["查阅、复制有关合同、票据、账簿以及其他有关资料",
   "查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的工具、设备",
   "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_24bcf4fbd2f5_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_24bcf4fbd2f5_38 s xs = hit check_24bcf4fbd2f5_38.mode ↔
      s = .yes ∧ xs.length = count check_24bcf4fbd2f5_38 ∧ witness check_24bcf4fbd2f5_38.mode ∈ xs :=
  hit_iff check_24bcf4fbd2f5_38 s xs
example : tests check_24bcf4fbd2f5_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
