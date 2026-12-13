import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第三十一条（节选）　用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：（一）擅自在室内供热设施上安装放水阀、排气阀或者换热装置；（二）擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式；（三）擅自排放供热系统的热水；（四）其他妨碍供热设施正常运行的行为。
逐项禁止与行为发生核对
-/
def check_a01acc47c94e_31 : Rule :=
  ⟨"用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：", .ban, "擅自在室内供热设施上安装放水阀、排气阀或者换热装置", "擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式", ["擅自排放供热系统的热水",
   "其他妨碍供热设施正常运行的行为"]⟩
theorem rule_a01acc47c94e_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a01acc47c94e_31 s xs = hit check_a01acc47c94e_31.mode ↔
      s = .yes ∧ xs.length = count check_a01acc47c94e_31 ∧ witness check_a01acc47c94e_31.mode ∈ xs :=
  hit_iff check_a01acc47c94e_31 s xs
example : tests check_a01acc47c94e_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十八条（节选）　台湾同胞投资者认为其合法权益受到侵害的，可以通过下列途径解决：（一）协商和解或者调解；（二）向县级以上人民政府台湾事务办事机构或者其他有关部门投诉；（三）申请仲裁；（四）申请行政裁决；（五）申请行政复议；（六）向人民法院提起诉讼；（七）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_78a160f67446_28 : Rule :=
  ⟨"台湾同胞投资者认为其合法权益受到侵害的，可以通过下列途径解决：", .option, "协商和解或者调解", "向县级以上人民政府台湾事务办事机构或者其他有关部门投诉", ["申请仲裁",
   "申请行政裁决",
   "申请行政复议",
   "向人民法院提起诉讼",
   "法律、法规规定的其他途径"]⟩
theorem rule_78a160f67446_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_78a160f67446_28 s xs = hit check_78a160f67446_28.mode ↔
      s = .yes ∧ xs.length = count check_78a160f67446_28 ∧ witness check_78a160f67446_28.mode ∈ xs :=
  hit_iff check_78a160f67446_28 s xs
example : tests check_78a160f67446_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十七条（节选）　地方性法规有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_0a3ad8d73c99_67 : Rule :=
  ⟨"地方性法规有下列情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_0a3ad8d73c99_67 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0a3ad8d73c99_67 s xs = hit check_0a3ad8d73c99_67.mode ↔
      s = .yes ∧ xs.length = count check_0a3ad8d73c99_67 ∧ witness check_0a3ad8d73c99_67.mode ∈ xs :=
  hit_iff check_0a3ad8d73c99_67 s xs
example : tests check_0a3ad8d73c99_67 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十五条（节选）　矿山开采有下列情况之一的，必须单独编制安全技术措施并报管理矿山企业的主管部门批准：（一）有煤（岩）、瓦斯突出危险的；（二）有冲击地压的；（三）在建筑物、构筑物、铁路、水体下面开采的；（四）在地温异常、热水涌出区域开采的；（五）其他特殊情况。
择一事由和适用性核对
-/
def check_79f283f17670_15 : Rule :=
  ⟨"矿山开采有下列情况之一的，必须单独编制安全技术措施并报管理矿山企业的主管部门批准：", .trigger, "有煤（岩）、瓦斯突出危险的", "有冲击地压的", ["在建筑物、构筑物、铁路、水体下面开采的",
   "在地温异常、热水涌出区域开采的",
   "其他特殊情况"]⟩
theorem rule_79f283f17670_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_79f283f17670_15 s xs = hit check_79f283f17670_15.mode ↔
      s = .yes ∧ xs.length = count check_79f283f17670_15 ∧ witness check_79f283f17670_15.mode ∈ xs :=
  hit_iff check_79f283f17670_15 s xs
example : tests check_79f283f17670_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十六条（节选）　机动车借道通行或者变更车道应当提前开启转向灯，按照顺序依次行驶，并遵守下列规定：（一）让所借道路内行驶的车辆、行人先行；（二）不得妨碍其他车辆、行人正常通行；（三）不得频繁变更车道；（四）不得一次连续变更二条以上机动车道；（五）左右两侧车道的机动车向同一车道变更时，左侧车道的机动车让右侧车道的机动车先行；（六）在车道减少的路口、路段，遇有前方机动车停车排队等候或者缓慢行驶等情形，交替通行。
逐项履行和适用性核对
-/
def check_f8d99323e4e3_46 : Rule :=
  ⟨"机动车借道通行或者变更车道应当提前开启转向灯，按照顺序依次行驶，并遵守下列规定：", .joint, "让所借道路内行驶的车辆、行人先行", "不得妨碍其他车辆、行人正常通行", ["不得频繁变更车道",
   "不得一次连续变更二条以上机动车道",
   "左右两侧车道的机动车向同一车道变更时，左侧车道的机动车让右侧车道的机动车先行",
   "在车道减少的路口、路段，遇有前方机动车停车排队等候或者缓慢行驶等情形，交替通行"]⟩
theorem rule_f8d99323e4e3_46 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f8d99323e4e3_46 s xs = hit check_f8d99323e4e3_46.mode ↔
      s = .yes ∧ xs.length = count check_f8d99323e4e3_46 ∧ witness check_f8d99323e4e3_46.mode ∈ xs :=
  hit_iff check_f8d99323e4e3_46 s xs
example : tests check_f8d99323e4e3_46 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十七条（节选）　机动车在道路上停放或者临时停车时，应当沿顺行方向靠边停放，并遵守下列规定：（一）在划有停车泊位的路段，应当在停车泊位内停放；（二）在路面宽度不足九米的道路上，不得并列双向停车；（三）不得在禁止停车或者妨碍交通的地点停车。
逐项履行和适用性核对
-/
def check_f8d99323e4e3_47 : Rule :=
  ⟨"机动车在道路上停放或者临时停车时，应当沿顺行方向靠边停放，并遵守下列规定：", .joint, "在划有停车泊位的路段，应当在停车泊位内停放", "在路面宽度不足九米的道路上，不得并列双向停车", ["不得在禁止停车或者妨碍交通的地点停车"]⟩
theorem rule_f8d99323e4e3_47 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f8d99323e4e3_47 s xs = hit check_f8d99323e4e3_47.mode ↔
      s = .yes ∧ xs.length = count check_f8d99323e4e3_47 ∧ witness check_f8d99323e4e3_47.mode ∈ xs :=
  hit_iff check_f8d99323e4e3_47 s xs
example : tests check_f8d99323e4e3_47 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第八条（节选）　申请书应载明下列事项：（一）集会、游行、示威的目的、方式；（二）集会、游行、示威开始和结束的时间，集合地点、解散地点及途经路线；（三）参加集会、游行、示威的人数，其中包括负责维持秩序的人数及其佩带的标志；（四）集会、游行、示威使用的标语、口号及其他宣传品的内容；（五）集会、游行、示威使用的车辆、音响设备及其他器材设备的名称、种类和数量；（六）负责人的姓名、职业、住址和有效身份证件名称及其通信地址；（七）集会、游行、示威的负责人认为需说明的其他事项。
逐项履行和适用性核对
-/
def check_97c81e100efc_8 : Rule :=
  ⟨"申请书应载明下列事项：", .joint, "集会、游行、示威的目的、方式", "集会、游行、示威开始和结束的时间，集合地点、解散地点及途经路线", ["参加集会、游行、示威的人数，其中包括负责维持秩序的人数及其佩带的标志",
   "集会、游行、示威使用的标语、口号及其他宣传品的内容",
   "集会、游行、示威使用的车辆、音响设备及其他器材设备的名称、种类和数量",
   "负责人的姓名、职业、住址和有效身份证件名称及其通信地址",
   "集会、游行、示威的负责人认为需说明的其他事项"]⟩
theorem rule_97c81e100efc_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_97c81e100efc_8 s xs = hit check_97c81e100efc_8.mode ↔
      s = .yes ∧ xs.length = count check_97c81e100efc_8 ∧ witness check_97c81e100efc_8.mode ∈ xs :=
  hit_iff check_97c81e100efc_8 s xs
example : tests check_97c81e100efc_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十五条（节选）　志愿服务组织应当按照章程依法开展志愿服务活动，并做好下列工作：（一）建立健全志愿服务工作制度；（二）组织开展志愿者招募、注册、评价、激励等工作；（三）对志愿者进行志愿服务相关知识、技能培训和安全教育；（四）为志愿者参与志愿服务活动提供必要的条件和保障，维护志愿者合法权益；（五）根据志愿者需要，及时、无偿、如实出具志愿服务记录证明；（六）依法筹集、管理和使用志愿服务资金、物资等；（七）组织开展志愿服务宣传、合作与交流等活动。
逐项履行和适用性核对
-/
def check_bc1e5508ad48_15 : Rule :=
  ⟨"志愿服务组织应当按照章程依法开展志愿服务活动，并做好下列工作：", .joint, "建立健全志愿服务工作制度", "组织开展志愿者招募、注册、评价、激励等工作", ["对志愿者进行志愿服务相关知识、技能培训和安全教育",
   "为志愿者参与志愿服务活动提供必要的条件和保障，维护志愿者合法权益",
   "根据志愿者需要，及时、无偿、如实出具志愿服务记录证明",
   "依法筹集、管理和使用志愿服务资金、物资等",
   "组织开展志愿服务宣传、合作与交流等活动"]⟩
theorem rule_bc1e5508ad48_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc1e5508ad48_15 s xs = hit check_bc1e5508ad48_15.mode ↔
      s = .yes ∧ xs.length = count check_bc1e5508ad48_15 ∧ witness check_bc1e5508ad48_15.mode ∈ xs :=
  hit_iff check_bc1e5508ad48_15 s xs
example : tests check_bc1e5508ad48_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第四十九条（节选）　水政监督检查人员依法履行监督检查职责时，有权采取下列措施：（一）要求被检查单位或者个人提供有关文件、证照、资料；（二）要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明；（三）进入现场进行调查、取证。
逐项可选行为核对
-/
def check_30cb59a90895_49 : Rule :=
  ⟨"水政监督检查人员依法履行监督检查职责时，有权采取下列措施：", .option, "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明", ["进入现场进行调查、取证"]⟩
theorem rule_30cb59a90895_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_30cb59a90895_49 s xs = hit check_30cb59a90895_49.mode ↔
      s = .yes ∧ xs.length = count check_30cb59a90895_49 ∧ witness check_30cb59a90895_49.mode ∈ xs :=
  hit_iff check_30cb59a90895_49 s xs
example : tests check_30cb59a90895_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六十五条（节选）　县级以上人民政府有关部门在依法履行保护消费者合法权益职责时，可以行使下列职权：（一）对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查；（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况；（三）要求涉嫌违法当事人限期提供有关证明资料；（四）查阅、复制当事人有关的合同、票据、账簿以及其他有关资料；（五）法律、法规规定的其他职权。
逐项可选行为核对
-/
def check_4ff885f9e29d_65 : Rule :=
  ⟨"县级以上人民政府有关部门在依法履行保护消费者合法权益职责时，可以行使下列职权：", .option, "对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况", ["要求涉嫌违法当事人限期提供有关证明资料",
   "查阅、复制当事人有关的合同、票据、账簿以及其他有关资料",
   "法律、法规规定的其他职权"]⟩
theorem rule_4ff885f9e29d_65 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4ff885f9e29d_65 s xs = hit check_4ff885f9e29d_65.mode ↔
      s = .yes ∧ xs.length = count check_4ff885f9e29d_65 ∧ witness check_4ff885f9e29d_65.mode ∈ xs :=
  hit_iff check_4ff885f9e29d_65 s xs
example : tests check_4ff885f9e29d_65 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第二十一条（节选）　有下列情形之一的，价格认定机构应当中止价格认定：（一）价格认定提出机关书面提出中止价格认定的；（二）价格认定提出机关不能按规定时间提供相关材料的；（三）其他原因导致价格认定工作暂时无法正常开展的。
择一事由和适用性核对
-/
def check_34e1f9b0d3fe_21 : Rule :=
  ⟨"有下列情形之一的，价格认定机构应当中止价格认定：", .trigger, "价格认定提出机关书面提出中止价格认定的", "价格认定提出机关不能按规定时间提供相关材料的", ["其他原因导致价格认定工作暂时无法正常开展的"]⟩
theorem rule_34e1f9b0d3fe_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_34e1f9b0d3fe_21 s xs = hit check_34e1f9b0d3fe_21.mode ↔
      s = .yes ∧ xs.length = count check_34e1f9b0d3fe_21 ∧ witness check_34e1f9b0d3fe_21.mode ∈ xs :=
  hit_iff check_34e1f9b0d3fe_21 s xs
example : tests check_34e1f9b0d3fe_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第二十条（节选）　符合下列条件之一的，应当召开首次业主大会会议：（一）已交付的业主专有部分面积的比例达到百分之五十以上；（二）已交付的业主人数的比例达到百分之五十以上；（三）向首位业主交付满两年且已交付的业主人数的比例达到百分之二十五以上。
择一事由和适用性核对
-/
def check_4a45af942e52_20 : Rule :=
  ⟨"符合下列条件之一的，应当召开首次业主大会会议：", .trigger, "已交付的业主专有部分面积的比例达到百分之五十以上", "已交付的业主人数的比例达到百分之五十以上", ["向首位业主交付满两年且已交付的业主人数的比例达到百分之二十五以上"]⟩
theorem rule_4a45af942e52_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4a45af942e52_20 s xs = hit check_4a45af942e52_20.mode ↔
      s = .yes ∧ xs.length = count check_4a45af942e52_20 ∧ witness check_4a45af942e52_20.mode ∈ xs :=
  hit_iff check_4a45af942e52_20 s xs
example : tests check_4a45af942e52_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第四十三条（节选）　电力管理部门依法履行职责时，可以行使下列职权：（一）进入电力设施遭受破坏现场进行调查；（二）进入供电企业或者用户的供用电现场进行检查；（三）查阅、调取和复制有关资料；（四）调查、询问当事人或者证人；（五）采用录音、录相、拍照、笔录、检测等方式收集证据；（六）对涉嫌窃电人使用的工具、装置和有关资料先行登记保存。
逐项可选行为核对
-/
def check_eb386d22c9e8_43 : Rule :=
  ⟨"电力管理部门依法履行职责时，可以行使下列职权：", .option, "进入电力设施遭受破坏现场进行调查", "进入供电企业或者用户的供用电现场进行检查", ["查阅、调取和复制有关资料",
   "调查、询问当事人或者证人",
   "采用录音、录相、拍照、笔录、检测等方式收集证据",
   "对涉嫌窃电人使用的工具、装置和有关资料先行登记保存"]⟩
theorem rule_eb386d22c9e8_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb386d22c9e8_43 s xs = hit check_eb386d22c9e8_43.mode ↔
      s = .yes ∧ xs.length = count check_eb386d22c9e8_43 ∧ witness check_eb386d22c9e8_43.mode ∈ xs :=
  hit_iff check_eb386d22c9e8_43 s xs
example : tests check_eb386d22c9e8_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第十一条（节选）　制造的计量器具其标识应当真实，并符合下列要求：（一）有产品合格印、证；（二）有产品型号、规格、量限和准确度等级；（三）有中文标明的计量器具名称、生产厂厂名和厂址；（四）有产品标准号、生产日期和出厂编号；（五）对因使用不当容易造成计量器具损坏或者可能危及人身和财产安全的，应当有警示标志或者中文警示说明。
逐项履行和适用性核对
-/
def check_aa7b921a7565_11 : Rule :=
  ⟨"制造的计量器具其标识应当真实，并符合下列要求：", .joint, "有产品合格印、证", "有产品型号、规格、量限和准确度等级", ["有中文标明的计量器具名称、生产厂厂名和厂址",
   "有产品标准号、生产日期和出厂编号",
   "对因使用不当容易造成计量器具损坏或者可能危及人身和财产安全的，应当有警示标志或者中文警示说明"]⟩
theorem rule_aa7b921a7565_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_aa7b921a7565_11 s xs = hit check_aa7b921a7565_11.mode ↔
      s = .yes ∧ xs.length = count check_aa7b921a7565_11 ∧ witness check_aa7b921a7565_11.mode ∈ xs :=
  hit_iff check_aa7b921a7565_11 s xs
example : tests check_aa7b921a7565_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十一条（节选）　捐献人办理遗体捐献登记手续，可以采取下列方式：（一）到登记机构登记；（二）要求登记机构上门登记；（三）便于登记的其他方式。
逐项可选行为核对
-/
def check_f5adfa62d31a_11 : Rule :=
  ⟨"捐献人办理遗体捐献登记手续，可以采取下列方式：", .option, "到登记机构登记", "要求登记机构上门登记", ["便于登记的其他方式"]⟩
theorem rule_f5adfa62d31a_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f5adfa62d31a_11 s xs = hit check_f5adfa62d31a_11.mode ↔
      s = .yes ∧ xs.length = count check_f5adfa62d31a_11 ∧ witness check_f5adfa62d31a_11.mode ∈ xs :=
  hit_iff check_f5adfa62d31a_11 s xs
example : tests check_f5adfa62d31a_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
