import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十四条（节选）　符合下列条件之一的区域，可以确定为市级传统风貌区：（一）未被确定为历史文化街区，但是传统格局、历史风貌和地方特色保存较为完整且集中连片的区域；（二）传统街巷保存较为完整，且沿线彰显传统风貌特征的建筑较为集中的区域；（三）泉水分布较为密集，沿河界面、空间、驳岸和桥梁等富有特色的区域。
择一事由和适用性核对
-/
def check_bf198918c95b_14 : Rule :=
  ⟨"符合下列条件之一的区域，可以确定为市级传统风貌区：", .trigger, "未被确定为历史文化街区，但是传统格局、历史风貌和地方特色保存较为完整且集中连片的区域", "传统街巷保存较为完整，且沿线彰显传统风貌特征的建筑较为集中的区域", ["泉水分布较为密集，沿河界面、空间、驳岸和桥梁等富有特色的区域"]⟩
theorem rule_bf198918c95b_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bf198918c95b_14 s xs = hit check_bf198918c95b_14.mode ↔
      s = .yes ∧ xs.length = count check_bf198918c95b_14 ∧ witness check_bf198918c95b_14.mode ∈ xs :=
  hit_iff check_bf198918c95b_14 s xs
example : tests check_bf198918c95b_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十三条（节选）　确有下列情形之一的，可以变更地名：（一）因行政区划调整或其他原因，需要变更行政区域名称，变更自然地理实体和专业部门使用的站、台、港、场、公路等名称的；（二）因城市道路起止点、走向或指位功能发生变化，需要变更路名的；（三）因产权所有人提出申请，需要变更居民区、大型建筑物名称的；（四）因实行地名有偿冠名需要变更地名的。
择一事由和适用性核对
-/
def check_d29f06259dff_13 : Rule :=
  ⟨"确有下列情形之一的，可以变更地名：", .trigger, "因行政区划调整或其他原因，需要变更行政区域名称，变更自然地理实体和专业部门使用的站、台、港、场、公路等名称的", "因城市道路起止点、走向或指位功能发生变化，需要变更路名的", ["因产权所有人提出申请，需要变更居民区、大型建筑物名称的",
   "因实行地名有偿冠名需要变更地名的"]⟩
theorem rule_d29f06259dff_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d29f06259dff_13 s xs = hit check_d29f06259dff_13.mode ↔
      s = .yes ∧ xs.length = count check_d29f06259dff_13 ∧ witness check_d29f06259dff_13.mode ∈ xs :=
  hit_iff check_d29f06259dff_13 s xs
example : tests check_d29f06259dff_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十四条（节选）　地名体发生变化，有下列情形之一的，应当注销地名：（一）因行政区划调整或自然变化消失的，由县（市、区）民政部门报市民政部门注销；（二）因城市建设消失的，由建设单位报市、县（市）民政部门注销。
择一事由和适用性核对
-/
def check_d29f06259dff_14 : Rule :=
  ⟨"地名体发生变化，有下列情形之一的，应当注销地名：", .trigger, "因行政区划调整或自然变化消失的，由县（市、区）民政部门报市民政部门注销", "因城市建设消失的，由建设单位报市、县（市）民政部门注销", []⟩
theorem rule_d29f06259dff_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d29f06259dff_14 s xs = hit check_d29f06259dff_14.mode ↔
      s = .yes ∧ xs.length = count check_d29f06259dff_14 ∧ witness check_d29f06259dff_14.mode ∈ xs :=
  hit_iff check_d29f06259dff_14 s xs
example : tests check_d29f06259dff_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五十一条（节选）　地方性法规有下列情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定之后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_c6e29f0666d5_51 : Rule :=
  ⟨"地方性法规有下列情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定之后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_c6e29f0666d5_51 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c6e29f0666d5_51 s xs = hit check_c6e29f0666d5_51.mode ↔
      s = .yes ∧ xs.length = count check_c6e29f0666d5_51 ∧ witness check_c6e29f0666d5_51.mode ∈ xs :=
  hit_iff check_c6e29f0666d5_51 s xs
example : tests check_c6e29f0666d5_51 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第九条（节选）　本市红十字会除履行《中华人民共和国红十字会法》规定的职责外，还应当履行下列职责:（一）宣传贯彻《中华人民共和国红十字会法》和有关法规、政策；（二）依据中国红十字会章程，吸收会员，发展组织；（三）对容易发生意外伤害的单位进行初级卫生救护培训和组织群众参加现场救护工作；（四）建立公路沿途救护站和街道居民卫生救护点及符合红十字会宗旨的社会救助机构；（五）根据中国红十字会总会部署，参加国际人道主义救援工作；（六）完成同级人民政府和上级红十字会委托事宜。
逐项履行和适用性核对
-/
def check_f609506ae778_9 : Rule :=
  ⟨"本市红十字会除履行《中华人民共和国红十字会法》规定的职责外，还应当履行下列职责:", .joint, "宣传贯彻《中华人民共和国红十字会法》和有关法规、政策", "依据中国红十字会章程，吸收会员，发展组织", ["对容易发生意外伤害的单位进行初级卫生救护培训和组织群众参加现场救护工作",
   "建立公路沿途救护站和街道居民卫生救护点及符合红十字会宗旨的社会救助机构",
   "根据中国红十字会总会部署，参加国际人道主义救援工作",
   "完成同级人民政府和上级红十字会委托事宜"]⟩
theorem rule_f609506ae778_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f609506ae778_9 s xs = hit check_f609506ae778_9.mode ↔
      s = .yes ∧ xs.length = count check_f609506ae778_9 ∧ witness check_f609506ae778_9.mode ∈ xs :=
  hit_iff check_f609506ae778_9 s xs
example : tests check_f609506ae778_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三十四条（节选）　经许可临时占用城市道路的，应当遵守下列规定:（一）按照许可的位置、面积、用途、期限使用，不得转让、出租；（二）占用期满，恢复原状；（三）造成城市道路损坏的，予以修复。
逐项履行和适用性核对
-/
def check_1d68ba7b3e30_34 : Rule :=
  ⟨"经许可临时占用城市道路的，应当遵守下列规定:", .joint, "按照许可的位置、面积、用途、期限使用，不得转让、出租", "占用期满，恢复原状", ["造成城市道路损坏的，予以修复"]⟩
theorem rule_1d68ba7b3e30_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1d68ba7b3e30_34 s xs = hit check_1d68ba7b3e30_34.mode ↔
      s = .yes ∧ xs.length = count check_1d68ba7b3e30_34 ∧ witness check_1d68ba7b3e30_34.mode ∈ xs :=
  hit_iff check_1d68ba7b3e30_34 s xs
example : tests check_1d68ba7b3e30_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第二十六条（节选）　有下列情形之一的房屋，由房屋登记机构直接登记:（一）房产行政主管部门直管的；（二）依法没收归国家所有的；（三）人民法院裁判归国家所有的；（四）房屋权利人放弃房屋所有权的；（五）法律、法规规定的其他情形。
择一事由和适用性核对
-/
def check_94a182d77e32_26 : Rule :=
  ⟨"有下列情形之一的房屋，由房屋登记机构直接登记:", .trigger, "房产行政主管部门直管的", "依法没收归国家所有的", ["人民法院裁判归国家所有的",
   "房屋权利人放弃房屋所有权的",
   "法律、法规规定的其他情形"]⟩
theorem rule_94a182d77e32_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_94a182d77e32_26 s xs = hit check_94a182d77e32_26.mode ↔
      s = .yes ∧ xs.length = count check_94a182d77e32_26 ∧ witness check_94a182d77e32_26.mode ∈ xs :=
  hit_iff check_94a182d77e32_26 s xs
example : tests check_94a182d77e32_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第八条（节选）　专职督学和兼职督学是执行教育督导任务、履行教育督导职权的人员，均应具备下列条件：（一）热爱社会主义教育事业；（二）熟悉有关教育方面的法律、法规和方针、政策；（三）具有大学本科以上学历或高级专业技术职务，有较高的教育理论水平；（四）从事教学或教育管理工作七年以上，熟悉教育教学业务，有一定的教育管理、组织协调能力。
逐项履行和适用性核对
-/
def check_193bb6ef1ee3_8 : Rule :=
  ⟨"专职督学和兼职督学是执行教育督导任务、履行教育督导职权的人员，均应具备下列条件：", .joint, "热爱社会主义教育事业", "熟悉有关教育方面的法律、法规和方针、政策", ["具有大学本科以上学历或高级专业技术职务，有较高的教育理论水平",
   "从事教学或教育管理工作七年以上，熟悉教育教学业务，有一定的教育管理、组织协调能力"]⟩
theorem rule_193bb6ef1ee3_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_193bb6ef1ee3_8 s xs = hit check_193bb6ef1ee3_8.mode ↔
      s = .yes ∧ xs.length = count check_193bb6ef1ee3_8 ∧ witness check_193bb6ef1ee3_8.mode ∈ xs :=
  hit_iff check_193bb6ef1ee3_8 s xs
example : tests check_193bb6ef1ee3_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十五条（节选）　任何单位和个人不得有下列损毁道路交通安全设施或者影响其功能的行为：（一）遮挡交通安全设施；（二）在交通安全设施上设置或者张贴广告牌、指路牌、宣传标语等物品；（三）设置与交通信号灯、交通标志、交通标线相混淆的招牌、符号、图案；（四）设置干扰驾驶人视觉的红、黄、绿三色灯源或者其他容易产生眩光、反光效果的物品；（五）其他损毁或者影响其功能的行为。
逐项禁止与行为发生核对
-/
def check_4e3e1f2a03cc_25 : Rule :=
  ⟨"任何单位和个人不得有下列损毁道路交通安全设施或者影响其功能的行为：", .ban, "遮挡交通安全设施", "在交通安全设施上设置或者张贴广告牌、指路牌、宣传标语等物品", ["设置与交通信号灯、交通标志、交通标线相混淆的招牌、符号、图案",
   "设置干扰驾驶人视觉的红、黄、绿三色灯源或者其他容易产生眩光、反光效果的物品",
   "其他损毁或者影响其功能的行为"]⟩
theorem rule_4e3e1f2a03cc_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4e3e1f2a03cc_25 s xs = hit check_4e3e1f2a03cc_25.mode ↔
      s = .yes ∧ xs.length = count check_4e3e1f2a03cc_25 ∧ witness check_4e3e1f2a03cc_25.mode ∈ xs :=
  hit_iff check_4e3e1f2a03cc_25 s xs
example : tests check_4e3e1f2a03cc_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
