import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第二十六条（节选）　职工有下列情形之一的，可以提取职工住房公积金帐户内的存储余额：（一）购买、建造、翻建、大修自住住房的；（二）离休、退休的；（三）完全丧失劳动能力，并与单位终止劳动关系的；（四）出境定居的；（五）偿还购房贷款本息的；（六）房租超出家庭工资收入的规定比例的；（七）与所在单位终止或者解除劳动关系，住房公积金封存满3年仍未重新就业的；（八）职工享受城镇最低生活保障的；（九）家庭生活严重困难的。
择一事由和适用性核对
-/
def check_9910a0d76cfa_26 : Rule :=
  ⟨"职工有下列情形之一的，可以提取职工住房公积金帐户内的存储余额：", .trigger, "购买、建造、翻建、大修自住住房的", "离休、退休的", ["完全丧失劳动能力，并与单位终止劳动关系的",
   "出境定居的",
   "偿还购房贷款本息的",
   "房租超出家庭工资收入的规定比例的",
   "与所在单位终止或者解除劳动关系，住房公积金封存满3年仍未重新就业的",
   "职工享受城镇最低生活保障的",
   "家庭生活严重困难的"]⟩
theorem rule_9910a0d76cfa_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9910a0d76cfa_26 s xs = hit check_9910a0d76cfa_26.mode ↔
      s = .yes ∧ xs.length = count check_9910a0d76cfa_26 ∧ witness check_9910a0d76cfa_26.mode ∈ xs :=
  hit_iff check_9910a0d76cfa_26 s xs
example : tests check_9910a0d76cfa_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第十五条（节选）　村民申请使用宅基地应当符合下列条件之一：（一）因结婚等原因确需分户，且当前户内人均宅基地面积小于五十平方米的；（二）符合政策规定迁入村级组织，落户成为正式成员且在原籍没有宅基地的；（三）现住房影响乡村建设相关规划，需要搬迁重建的；（四）因自然灾害损毁或者避让地质灾害搬迁的；（五）原有宅基地被依法征收，或者因公共设施和公益事业建设被占用的；（六）法律法规规定的其他条件。
择一事由和适用性核对
-/
def check_76cfd516c917_15 : Rule :=
  ⟨"村民申请使用宅基地应当符合下列条件之一：", .trigger, "因结婚等原因确需分户，且当前户内人均宅基地面积小于五十平方米的", "符合政策规定迁入村级组织，落户成为正式成员且在原籍没有宅基地的", ["现住房影响乡村建设相关规划，需要搬迁重建的",
   "因自然灾害损毁或者避让地质灾害搬迁的",
   "原有宅基地被依法征收，或者因公共设施和公益事业建设被占用的",
   "法律法规规定的其他条件"]⟩
theorem rule_76cfd516c917_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_76cfd516c917_15 s xs = hit check_76cfd516c917_15.mode ↔
      s = .yes ∧ xs.length = count check_76cfd516c917_15 ∧ witness check_76cfd516c917_15.mode ∈ xs :=
  hit_iff check_76cfd516c917_15 s xs
example : tests check_76cfd516c917_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十八条（节选）　城市道路与地下管线同步建设的，道路建设单位应当统筹管理道路工程和管线工程，合理安排地下管线建设工期，并遵守下列规定：（一）组织各地下管线产权单位或者管理单位向道路设计单位提供地下管线现状资料；（二）通知地下管线产权单位或者管理单位做好施工过程中地下管线的监护工作；（三）督促和检查地下管线建设单位在管线覆土前完成跟踪测量工作；（四）督促各地下管线产权单位做好地下管线工程竣工档案资料的收集和归档等工作。
逐项履行和适用性核对
-/
def check_95e8e9156565_18 : Rule :=
  ⟨"城市道路与地下管线同步建设的，道路建设单位应当统筹管理道路工程和管线工程，合理安排地下管线建设工期，并遵守下列规定：", .joint, "组织各地下管线产权单位或者管理单位向道路设计单位提供地下管线现状资料", "通知地下管线产权单位或者管理单位做好施工过程中地下管线的监护工作", ["督促和检查地下管线建设单位在管线覆土前完成跟踪测量工作",
   "督促各地下管线产权单位做好地下管线工程竣工档案资料的收集和归档等工作"]⟩
theorem rule_95e8e9156565_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_95e8e9156565_18 s xs = hit check_95e8e9156565_18.mode ↔
      s = .yes ∧ xs.length = count check_95e8e9156565_18 ∧ witness check_95e8e9156565_18.mode ∈ xs :=
  hit_iff check_95e8e9156565_18 s xs
example : tests check_95e8e9156565_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第四十一条（节选）　市城市排水主管部门履行监督检查职责时，有权采取下列措施：（一）进入现场检查；（二）要求被检查单位出示相关证书；（三）查阅、复制有关文件和材料；（四）要求被检查的单位就有关问题作出说明。
逐项可选行为核对
-/
def check_67c417e9b154_41 : Rule :=
  ⟨"市城市排水主管部门履行监督检查职责时，有权采取下列措施：", .option, "进入现场检查", "要求被检查单位出示相关证书", ["查阅、复制有关文件和材料",
   "要求被检查的单位就有关问题作出说明"]⟩
theorem rule_67c417e9b154_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_67c417e9b154_41 s xs = hit check_67c417e9b154_41.mode ↔
      s = .yes ∧ xs.length = count check_67c417e9b154_41 ∧ witness check_67c417e9b154_41.mode ∈ xs :=
  hit_iff check_67c417e9b154_41 s xs
example : tests check_67c417e9b154_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第三十四条（节选）　住房和城乡建设部门履行海绵城市建设监督检查职责时，有权采取下列措施：（一）要求被检查的单位提供有关海绵城市建设工程质量的文件和资料；（二）进入被检查单位施工现场进行检查；（三）发现有影响海绵城市建设工程质量的问题时，责令改正。
逐项可选行为核对
-/
def check_1364724a2e98_34 : Rule :=
  ⟨"住房和城乡建设部门履行海绵城市建设监督检查职责时，有权采取下列措施：", .option, "要求被检查的单位提供有关海绵城市建设工程质量的文件和资料", "进入被检查单位施工现场进行检查", ["发现有影响海绵城市建设工程质量的问题时，责令改正"]⟩
theorem rule_1364724a2e98_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1364724a2e98_34 s xs = hit check_1364724a2e98_34.mode ↔
      s = .yes ∧ xs.length = count check_1364724a2e98_34 ∧ witness check_1364724a2e98_34.mode ∈ xs :=
  hit_iff check_1364724a2e98_34 s xs
example : tests check_1364724a2e98_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第十三条（节选）　电梯制造单位应当保证其制造的电梯符合安全技术规范和相关标准，对电梯安全性能负责，并遵守下列规定：（一）对电梯的安全运行情况进行跟踪调查和了解，并如实记录；（二）对维护保养和安全运行方面存在的问题提出改进建议，并提供必要的技术帮助；（三）保证所制造的电梯的配件供应，确保电梯及其主要部件和安全保护装置可追溯；（四）明示电梯主要部件的价格、质量保证期限和维修价格；（五）配合市场监督管理部门调取电梯运行参数和故障记录等信息；（六）法律、法规以及安全技术规范和相关标准等其他规定。
逐项履行和适用性核对
-/
def check_efcbc5125ba5_13 : Rule :=
  ⟨"电梯制造单位应当保证其制造的电梯符合安全技术规范和相关标准，对电梯安全性能负责，并遵守下列规定：", .joint, "对电梯的安全运行情况进行跟踪调查和了解，并如实记录", "对维护保养和安全运行方面存在的问题提出改进建议，并提供必要的技术帮助", ["保证所制造的电梯的配件供应，确保电梯及其主要部件和安全保护装置可追溯",
   "明示电梯主要部件的价格、质量保证期限和维修价格",
   "配合市场监督管理部门调取电梯运行参数和故障记录等信息",
   "法律、法规以及安全技术规范和相关标准等其他规定"]⟩
theorem rule_efcbc5125ba5_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_efcbc5125ba5_13 s xs = hit check_efcbc5125ba5_13.mode ↔
      s = .yes ∧ xs.length = count check_efcbc5125ba5_13 ∧ witness check_efcbc5125ba5_13.mode ∈ xs :=
  hit_iff check_efcbc5125ba5_13 s xs
example : tests check_efcbc5125ba5_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第五十二条（节选）　法规有以下情况之一的，由常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_ed9f88aacf0d_52 : Rule :=
  ⟨"法规有以下情况之一的，由常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_ed9f88aacf0d_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ed9f88aacf0d_52 s xs = hit check_ed9f88aacf0d_52.mode ↔
      s = .yes ∧ xs.length = count check_ed9f88aacf0d_52 ∧ witness check_ed9f88aacf0d_52.mode ∈ xs :=
  hit_iff check_ed9f88aacf0d_52 s xs
example : tests check_ed9f88aacf0d_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十五条（节选）　任何单位和个人不得有下列影响道路通行或者损毁道路交通安全设施的行为:（一）在道路及道路交通安全设施上搁置物品；（二）在道路上设置与交通安全设施相混淆的招牌、符号、图案和影响指引交通行为的设施；（三）在道路上擅自设置、占用、涂改、损毁、移动、拆除道路交通安全设施；（四）在道路上设置干扰驾驶人视觉的灯源或者其他容易产生眩光、反光效果的物品；（五）在道路上擅自设置地桩、地锁、石墩或者其他障碍物；（六）其他影响道路通行或者损毁道路交通安全设施的行为。
逐项禁止与行为发生核对
-/
def check_58a46af76686_25 : Rule :=
  ⟨"任何单位和个人不得有下列影响道路通行或者损毁道路交通安全设施的行为:", .ban, "在道路及道路交通安全设施上搁置物品", "在道路上设置与交通安全设施相混淆的招牌、符号、图案和影响指引交通行为的设施", ["在道路上擅自设置、占用、涂改、损毁、移动、拆除道路交通安全设施",
   "在道路上设置干扰驾驶人视觉的灯源或者其他容易产生眩光、反光效果的物品",
   "在道路上擅自设置地桩、地锁、石墩或者其他障碍物",
   "其他影响道路通行或者损毁道路交通安全设施的行为"]⟩
theorem rule_58a46af76686_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_58a46af76686_25 s xs = hit check_58a46af76686_25.mode ↔
      s = .yes ∧ xs.length = count check_58a46af76686_25 ∧ witness check_58a46af76686_25.mode ∈ xs :=
  hit_iff check_58a46af76686_25 s xs
example : tests check_58a46af76686_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十三条（节选）　非机动车驾驶人应当遵守下列规定：（一）有非机动车道的在非机动车道内行驶，无非机动车道的靠道路右侧行驶；（二）在夜间或者遇有雾、雨、雪、冰雹、沙尘等低能见度情况下，驾驶电动自行车、残疾人机动轮椅车应当开启照明灯光；（三）进入环形路口时，应当按照交通信号指示方向行驶，并让已在环形路内的车辆先行；（四）不得驾驶残疾人机动轮椅车从事营运；（五）非下肢残疾的人不得驾驶残疾人机动轮椅车；（六）驾驶残疾人机动轮椅车应当随身携带本人残疾人证，不得另载他人或者违反规定载物；（七）不得超过国家规定的行驶速度；（八）不得擅自拆除限速装置;（九）推拉式人力车不得在城市主干路上行驶；（十）驾驶中不得以手持方式接打电话、牵引动物；（十一）法律法规规定的其他情形。
逐项履行和适用性核对
-/
def check_58a46af76686_33 : Rule :=
  ⟨"非机动车驾驶人应当遵守下列规定：", .joint, "有非机动车道的在非机动车道内行驶，无非机动车道的靠道路右侧行驶", "在夜间或者遇有雾、雨、雪、冰雹、沙尘等低能见度情况下，驾驶电动自行车、残疾人机动轮椅车应当开启照明灯光", ["进入环形路口时，应当按照交通信号指示方向行驶，并让已在环形路内的车辆先行",
   "不得驾驶残疾人机动轮椅车从事营运",
   "非下肢残疾的人不得驾驶残疾人机动轮椅车",
   "驾驶残疾人机动轮椅车应当随身携带本人残疾人证，不得另载他人或者违反规定载物",
   "不得超过国家规定的行驶速度",
   "不得擅自拆除限速装置",
   "推拉式人力车不得在城市主干路上行驶",
   "驾驶中不得以手持方式接打电话、牵引动物",
   "法律法规规定的其他情形"]⟩
theorem rule_58a46af76686_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_58a46af76686_33 s xs = hit check_58a46af76686_33.mode ↔
      s = .yes ∧ xs.length = count check_58a46af76686_33 ∧ witness check_58a46af76686_33.mode ∈ xs :=
  hit_iff check_58a46af76686_33 s xs
example : tests check_58a46af76686_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十四条（节选）　机动车驾驶培训教练员应当遵守下列规定:（一）在教学期间不得搭乘与教学无关的人员；（二）饮酒后不得教练学员驾驶机动车。
逐项履行和适用性核对
-/
def check_58a46af76686_34 : Rule :=
  ⟨"机动车驾驶培训教练员应当遵守下列规定:", .joint, "在教学期间不得搭乘与教学无关的人员", "饮酒后不得教练学员驾驶机动车", []⟩
theorem rule_58a46af76686_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_58a46af76686_34 s xs = hit check_58a46af76686_34.mode ↔
      s = .yes ∧ xs.length = count check_58a46af76686_34 ∧ witness check_58a46af76686_34.mode ∈ xs :=
  hit_iff check_58a46af76686_34 s xs
example : tests check_58a46af76686_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
