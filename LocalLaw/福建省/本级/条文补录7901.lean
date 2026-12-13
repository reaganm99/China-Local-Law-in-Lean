import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三十二条（节选）　经审查，规范性文件不存在本条例第十四条所列情形，但是有下列情形之一的，人大常委会指定的工作机构可以提醒制定机关对规范性文件予以修改完善：（一）引用的法律、法规已经修改或者废止的；（二）规定的事项不明确的；（三）概念或者表述可能造成理解歧义、执行不当等问题的；（四）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_74d45ed4ac3e_32 : Rule :=
  ⟨"经审查，规范性文件不存在本条例第十四条所列情形，但是有下列情形之一的，人大常委会指定的工作机构可以提醒制定机关对规范性文件予以修改完善：", .trigger, "引用的法律、法规已经修改或者废止的", "规定的事项不明确的", ["概念或者表述可能造成理解歧义、执行不当等问题的",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_74d45ed4ac3e_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_74d45ed4ac3e_32 s xs = hit check_74d45ed4ac3e_32.mode ↔
      s = .yes ∧ xs.length = count check_74d45ed4ac3e_32 ∧ witness check_74d45ed4ac3e_32.mode ∈ xs :=
  hit_iff check_74d45ed4ac3e_32 s xs
example : tests check_74d45ed4ac3e_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十七条（节选）　申请书应载明下列事项：（一）申请人和被申请人的姓名（名称）、地址、法定代表人的姓名；（二）请求事项；（三）事实与理由；（四）权源、权属证明文件和其他有关证据；（五）其他需要载明的事项。
逐项履行和适用性核对
-/
def check_e799d3fb3980_17 : Rule :=
  ⟨"申请书应载明下列事项：", .joint, "申请人和被申请人的姓名（名称）、地址、法定代表人的姓名", "请求事项", ["事实与理由",
   "权源、权属证明文件和其他有关证据",
   "其他需要载明的事项"]⟩
theorem rule_e799d3fb3980_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e799d3fb3980_17 s xs = hit check_e799d3fb3980_17.mode ↔
      s = .yes ∧ xs.length = count check_e799d3fb3980_17 ∧ witness check_e799d3fb3980_17.mode ∈ xs :=
  hit_iff check_e799d3fb3980_17 s xs
example : tests check_e799d3fb3980_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第十七条（节选）　地方金融组织有下列事项之一的，应当向地方金融监管部门备案：（一）设立分支机构；（二）变更组织名称、住所或者主要经营场所、注册资本、控股股东或者主要股东；（三）变更法定代表人、董事、监事或者其他高级管理人员；（四）其他应当备案的事项。
择一事由和适用性核对
-/
def check_1559be5bd051_17 : Rule :=
  ⟨"地方金融组织有下列事项之一的，应当向地方金融监管部门备案：", .trigger, "设立分支机构", "变更组织名称、住所或者主要经营场所、注册资本、控股股东或者主要股东", ["变更法定代表人、董事、监事或者其他高级管理人员",
   "其他应当备案的事项"]⟩
theorem rule_1559be5bd051_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1559be5bd051_17 s xs = hit check_1559be5bd051_17.mode ↔
      s = .yes ∧ xs.length = count check_1559be5bd051_17 ∧ witness check_1559be5bd051_17.mode ∈ xs :=
  hit_iff check_1559be5bd051_17 s xs
example : tests check_1559be5bd051_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十一条（节选）　进入城市内运行的各种水陆交通工具应当保持外观整洁，并遵守下列规定：（一）客运列车和航运船只应关闭车船内卫生间，车船上废弃物交车站码头妥当处理，不得随意排放；（二）客运车辆应自设废弃物容器，不得沿街抛撒废票等废弃物；（三）运输液体、散装物体的车辆应密封、包扎、覆盖，不得沿途泄漏、遗撒。
逐项履行和适用性核对
-/
def check_a67a2579b4a4_11 : Rule :=
  ⟨"进入城市内运行的各种水陆交通工具应当保持外观整洁，并遵守下列规定：", .joint, "客运列车和航运船只应关闭车船内卫生间，车船上废弃物交车站码头妥当处理，不得随意排放", "客运车辆应自设废弃物容器，不得沿街抛撒废票等废弃物", ["运输液体、散装物体的车辆应密封、包扎、覆盖，不得沿途泄漏、遗撒"]⟩
theorem rule_a67a2579b4a4_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a67a2579b4a4_11 s xs = hit check_a67a2579b4a4_11.mode ↔
      s = .yes ∧ xs.length = count check_a67a2579b4a4_11 ∧ witness check_a67a2579b4a4_11.mode ∈ xs :=
  hit_iff check_a67a2579b4a4_11 s xs
example : tests check_a67a2579b4a4_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十二条（节选）　任何单位和个人应当爱护公共环境卫生，并遵守下列规定：（一）不得在市区随地吐痰、便溺、乱扔果皮核、烟蒂、纸屑和抛撒各种废弃物；（二）不得乱倒垃圾、粪便、污水和随意抛弃动物尸体；（三）不得随地焚烧树叶和垃圾；（四）不得在市区道路冲洗各种机动车辆；（五）清掏的下水道和河道污泥应及时运走。
逐项履行和适用性核对
-/
def check_a67a2579b4a4_12 : Rule :=
  ⟨"任何单位和个人应当爱护公共环境卫生，并遵守下列规定：", .joint, "不得在市区随地吐痰、便溺、乱扔果皮核、烟蒂、纸屑和抛撒各种废弃物", "不得乱倒垃圾、粪便、污水和随意抛弃动物尸体", ["不得随地焚烧树叶和垃圾",
   "不得在市区道路冲洗各种机动车辆",
   "清掏的下水道和河道污泥应及时运走"]⟩
theorem rule_a67a2579b4a4_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a67a2579b4a4_12 s xs = hit check_a67a2579b4a4_12.mode ↔
      s = .yes ∧ xs.length = count check_a67a2579b4a4_12 ∧ witness check_a67a2579b4a4_12.mode ∈ xs :=
  hit_iff check_a67a2579b4a4_12 s xs
example : tests check_a67a2579b4a4_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十三条（节选）　机动车借道或者变更车道应当遵守下列规定:（一）让所借车道内行驶的车辆或者行人先行；（二）不得影响相关车道内机动车的正常行驶；（三）不得一次连续变更二条以上机动车道；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_cfc84faa2a5f_33 : Rule :=
  ⟨"机动车借道或者变更车道应当遵守下列规定:", .joint, "让所借车道内行驶的车辆或者行人先行", "不得影响相关车道内机动车的正常行驶", ["不得一次连续变更二条以上机动车道",
   "法律、法规的其他规定"]⟩
theorem rule_cfc84faa2a5f_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cfc84faa2a5f_33 s xs = hit check_cfc84faa2a5f_33.mode ↔
      s = .yes ∧ xs.length = count check_cfc84faa2a5f_33 ∧ witness check_cfc84faa2a5f_33.mode ∈ xs :=
  hit_iff check_cfc84faa2a5f_33 s xs
example : tests check_cfc84faa2a5f_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十九条（节选）　驾驶非机动车上道路行驶应当遵守下列规定:（一）实行登记的非机动车按照规定安装号牌，并随车携带行驶证；（二）不得进入城市快速路或者其他封闭的机动车专用道；（三）与相邻或者前方行驶的车辆保持安全距离，在与行人混行的道路上避让行人；（四）客运三轮车按照核定的人数载人，货运三轮车不得载人；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_cfc84faa2a5f_39 : Rule :=
  ⟨"驾驶非机动车上道路行驶应当遵守下列规定:", .joint, "实行登记的非机动车按照规定安装号牌，并随车携带行驶证", "不得进入城市快速路或者其他封闭的机动车专用道", ["与相邻或者前方行驶的车辆保持安全距离，在与行人混行的道路上避让行人",
   "客运三轮车按照核定的人数载人，货运三轮车不得载人",
   "法律、法规的其他规定"]⟩
theorem rule_cfc84faa2a5f_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cfc84faa2a5f_39 s xs = hit check_cfc84faa2a5f_39.mode ↔
      s = .yes ∧ xs.length = count check_cfc84faa2a5f_39 ∧ witness check_cfc84faa2a5f_39.mode ∈ xs :=
  hit_iff check_cfc84faa2a5f_39 s xs
example : tests check_cfc84faa2a5f_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十条（节选）　行人应当遵守下列规定:（一）不得进入城市快速路或者其他封闭的机动车专用道；（二）不得在车行道内兜售、发送物品；（三）不得在车行道上等候车辆或者招呼营运车辆；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_cfc84faa2a5f_40 : Rule :=
  ⟨"行人应当遵守下列规定:", .joint, "不得进入城市快速路或者其他封闭的机动车专用道", "不得在车行道内兜售、发送物品", ["不得在车行道上等候车辆或者招呼营运车辆",
   "法律、法规的其他规定"]⟩
theorem rule_cfc84faa2a5f_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cfc84faa2a5f_40 s xs = hit check_cfc84faa2a5f_40.mode ↔
      s = .yes ∧ xs.length = count check_cfc84faa2a5f_40 ∧ witness check_cfc84faa2a5f_40.mode ∈ xs :=
  hit_iff check_cfc84faa2a5f_40 s xs
example : tests check_cfc84faa2a5f_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十七条（节选）　房屋消费者与经营者发生消费权益争议的，可以协商和解，消费者也可以通过下列途径解决：（一）请求当地的消费者委员会调解处理；（二）向工商行政管理和建设、房地产行政管理部门申诉；（三）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（四）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_63ac0f9702a5_17 : Rule :=
  ⟨"房屋消费者与经营者发生消费权益争议的，可以协商和解，消费者也可以通过下列途径解决：", .option, "请求当地的消费者委员会调解处理", "向工商行政管理和建设、房地产行政管理部门申诉", ["根据与经营者达成的仲裁协议提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_63ac0f9702a5_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_63ac0f9702a5_17 s xs = hit check_63ac0f9702a5_17.mode ↔
      s = .yes ∧ xs.length = count check_63ac0f9702a5_17 ∧ witness check_63ac0f9702a5_17.mode ∈ xs :=
  hit_iff check_63ac0f9702a5_17 s xs
example : tests check_63ac0f9702a5_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十六条（节选）　在贯彻落实上级决策部署，以及办理群众诉求、优化营商环境等方面，有下列情形之一，应当对机关及其相关负责人、工作人员给予效能问责：（一）未能认真贯彻执行决策部署及工作要求的；（二）未能依法正确履行岗位职责、完成工作目标的；（三）消极应付、懈怠懒散、推诿扯皮、推卸责任的；（四）服务质效差、社会公众意见大的；（五）其他违反机关效能建设规定应当给予效能问责的。
择一事由和适用性核对
-/
def check_711703063382_36 : Rule :=
  ⟨"在贯彻落实上级决策部署，以及办理群众诉求、优化营商环境等方面，有下列情形之一，应当对机关及其相关负责人、工作人员给予效能问责：", .trigger, "未能认真贯彻执行决策部署及工作要求的", "未能依法正确履行岗位职责、完成工作目标的", ["消极应付、懈怠懒散、推诿扯皮、推卸责任的",
   "服务质效差、社会公众意见大的",
   "其他违反机关效能建设规定应当给予效能问责的"]⟩
theorem rule_711703063382_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_711703063382_36 s xs = hit check_711703063382_36.mode ↔
      s = .yes ∧ xs.length = count check_711703063382_36 ∧ witness check_711703063382_36.mode ∈ xs :=
  hit_iff check_711703063382_36 s xs
example : tests check_711703063382_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第二十三条（节选）　禁止从事下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自在湿地范围内采砂、采矿、取土或者修筑设施；（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；（四）过度放牧或者滥采野生植物，过度捕捞或者采取灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；（五）其他破坏湿地及其生态功能的行为。
逐项禁止与行为发生核对
-/
def check_34bc449f8e32_23 : Rule :=
  ⟨"禁止从事下列破坏湿地及其生态功能的行为：", .ban, "开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自在湿地范围内采砂、采矿、取土或者修筑设施", ["排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物",
   "过度放牧或者滥采野生植物，过度捕捞或者采取灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为",
   "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_34bc449f8e32_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_34bc449f8e32_23 s xs = hit check_34bc449f8e32_23.mode ↔
      s = .yes ∧ xs.length = count check_34bc449f8e32_23 ∧ witness check_34bc449f8e32_23.mode ∈ xs :=
  hit_iff check_34bc449f8e32_23 s xs
example : tests check_34bc449f8e32_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第二十五条（节选）　电梯安全管理人员应当按照法律法规、安全技术规范以及本单位安全管理制度的规定，履行下列电梯安全管理职责：（一）进行电梯运行的日常巡查，记录电梯日常使用状况，制止不安全、不文明的乘梯行为；（二）发现电梯出现故障或者发生异常情况的，应当立即停止使用电梯，通知电梯维护保养单位，并及时报告本单位安全管理负责人；（三）妥善保管电梯钥匙，确保电梯安全注意事项和安全提示牌等警示标志齐全清晰；（四）接到故障报警后，立即赶赴现场，组织并配合实施救援，并做好故障记录；（五）监督并配合电梯维护保养单位的日常维修保养工作，签字确认维修保养记录；（六）法律法规、安全技术规范以及本单位安全管理制度规定的其他职责。
逐项履行和适用性核对
-/
def check_28cf3d04b0e9_25 : Rule :=
  ⟨"电梯安全管理人员应当按照法律法规、安全技术规范以及本单位安全管理制度的规定，履行下列电梯安全管理职责：", .joint, "进行电梯运行的日常巡查，记录电梯日常使用状况，制止不安全、不文明的乘梯行为", "发现电梯出现故障或者发生异常情况的，应当立即停止使用电梯，通知电梯维护保养单位，并及时报告本单位安全管理负责人", ["妥善保管电梯钥匙，确保电梯安全注意事项和安全提示牌等警示标志齐全清晰",
   "接到故障报警后，立即赶赴现场，组织并配合实施救援，并做好故障记录",
   "监督并配合电梯维护保养单位的日常维修保养工作，签字确认维修保养记录",
   "法律法规、安全技术规范以及本单位安全管理制度规定的其他职责"]⟩
theorem rule_28cf3d04b0e9_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_28cf3d04b0e9_25 s xs = hit check_28cf3d04b0e9_25.mode ↔
      s = .yes ∧ xs.length = count check_28cf3d04b0e9_25 ∧ witness check_28cf3d04b0e9_25.mode ∈ xs :=
  hit_iff check_28cf3d04b0e9_25 s xs
example : tests check_28cf3d04b0e9_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十七条（节选）　探矿权转让应具备下列条件：（一）取得一定的勘查成果并完成规定的最低投入；（二）在勘查许可证的有效期限内；（三）探矿权属无争议；（四）受让人具有与所勘查作业范围和勘查矿种相应的资金条件；（五）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_db10386e0afb_27 : Rule :=
  ⟨"探矿权转让应具备下列条件：", .joint, "取得一定的勘查成果并完成规定的最低投入", "在勘查许可证的有效期限内", ["探矿权属无争议",
   "受让人具有与所勘查作业范围和勘查矿种相应的资金条件",
   "法律、法规规定的其他条件"]⟩
theorem rule_db10386e0afb_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_db10386e0afb_27 s xs = hit check_db10386e0afb_27.mode ↔
      s = .yes ∧ xs.length = count check_db10386e0afb_27 ∧ witness check_db10386e0afb_27.mode ∈ xs :=
  hit_iff check_db10386e0afb_27 s xs
example : tests check_db10386e0afb_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十八条（节选）　采矿权转让应具备下列条件：（一）矿山投入开采一年以上的；（二）在采矿许可证的有效期限内；（三）采矿权属无争议；（四）受让人具有与所开采的矿种和采矿规模相应的资金、技术条件；（五）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_db10386e0afb_28 : Rule :=
  ⟨"采矿权转让应具备下列条件：", .joint, "矿山投入开采一年以上的", "在采矿许可证的有效期限内", ["采矿权属无争议",
   "受让人具有与所开采的矿种和采矿规模相应的资金、技术条件",
   "法律、法规规定的其他条件"]⟩
theorem rule_db10386e0afb_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_db10386e0afb_28 s xs = hit check_db10386e0afb_28.mode ↔
      s = .yes ∧ xs.length = count check_db10386e0afb_28 ∧ witness check_db10386e0afb_28.mode ∈ xs :=
  hit_iff check_db10386e0afb_28 s xs
example : tests check_db10386e0afb_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三十七条（节选）　矿山企业开采矿产资源，符合下列条件的，经有关部门批准，可享受以下优惠：（一）采用国际先进技术开采矿产资源的，可执行固定资产加速折旧的办法；（二）采用国际先进技术开采低品位、难选冶矿产资源的，可减缴资源补偿费；（三）在开采主要矿产的同时，综合开采回收共、伴生矿产的，可减缴综合回收的共、伴生矿产的资源补偿费。
逐项权利行使核对
-/
def check_db10386e0afb_37 : Rule :=
  ⟨"矿山企业开采矿产资源，符合下列条件的，经有关部门批准，可享受以下优惠：", .right, "采用国际先进技术开采矿产资源的，可执行固定资产加速折旧的办法", "采用国际先进技术开采低品位、难选冶矿产资源的，可减缴资源补偿费", ["在开采主要矿产的同时，综合开采回收共、伴生矿产的，可减缴综合回收的共、伴生矿产的资源补偿费"]⟩
theorem rule_db10386e0afb_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_db10386e0afb_37 s xs = hit check_db10386e0afb_37.mode ↔
      s = .yes ∧ xs.length = count check_db10386e0afb_37 ∧ witness check_db10386e0afb_37.mode ∈ xs :=
  hit_iff check_db10386e0afb_37 s xs
example : tests check_db10386e0afb_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
