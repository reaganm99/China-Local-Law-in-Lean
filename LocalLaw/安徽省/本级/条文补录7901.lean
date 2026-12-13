import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十三条（节选）　经营者收购、销售商品或者提供服务，不得有下列变相提高或者压低价格行为：（一）抬高等级销售商品或者收取费用；（二）降低服务标准，减少服务内容；（三）压低等级收购商品；（四）其他变相提高或者压低价格行为。
逐项禁止与行为发生核对
-/
def check_a3d6ad48f021_13 : Rule :=
  ⟨"经营者收购、销售商品或者提供服务，不得有下列变相提高或者压低价格行为：", .ban, "抬高等级销售商品或者收取费用", "降低服务标准，减少服务内容", ["压低等级收购商品",
   "其他变相提高或者压低价格行为"]⟩
theorem rule_a3d6ad48f021_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a3d6ad48f021_13 s xs = hit check_a3d6ad48f021_13.mode ↔
      s = .yes ∧ xs.length = count check_a3d6ad48f021_13 ∧ witness check_a3d6ad48f021_13.mode ∈ xs :=
  hit_iff check_a3d6ad48f021_13 s xs
example : tests check_a3d6ad48f021_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十四条（节选）　任何单位和个人应当保持公共环境卫生，并遵守下列规定：（一）在公共场所不得随地吐痰、便溺，不得乱扔果皮、烟头、纸屑等废弃物，不得焚烧冥纸；（二）不得违反规定倾倒污水、粪便；（三）不得随意倾倒、抛撒、堆放、焚烧生活垃圾，不得在指定的地点外分类投放生活垃圾；（四）不得沿街道鸣放鞭炮、抛撒冥纸；（五）不得占用城市道路、街巷经营机动车辆修理、清洗业务，影响环境卫生；（六）不得在街巷和居住区从事屠宰家畜家禽和加工肉类、水产品等影响公共环境卫生的经营活动。
逐项履行和适用性核对
-/
def check_1c86b9f9bc44_24 : Rule :=
  ⟨"任何单位和个人应当保持公共环境卫生，并遵守下列规定：", .joint, "在公共场所不得随地吐痰、便溺，不得乱扔果皮、烟头、纸屑等废弃物，不得焚烧冥纸", "不得违反规定倾倒污水、粪便", ["不得随意倾倒、抛撒、堆放、焚烧生活垃圾，不得在指定的地点外分类投放生活垃圾",
   "不得沿街道鸣放鞭炮、抛撒冥纸",
   "不得占用城市道路、街巷经营机动车辆修理、清洗业务，影响环境卫生",
   "不得在街巷和居住区从事屠宰家畜家禽和加工肉类、水产品等影响公共环境卫生的经营活动"]⟩
theorem rule_1c86b9f9bc44_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1c86b9f9bc44_24 s xs = hit check_1c86b9f9bc44_24.mode ↔
      s = .yes ∧ xs.length = count check_1c86b9f9bc44_24 ∧ witness check_1c86b9f9bc44_24.mode ∈ xs :=
  hit_iff check_1c86b9f9bc44_24 s xs
example : tests check_1c86b9f9bc44_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第四条（节选）　有下列情况之一的，侨眷身份自行丧失：（一）依法与华侨、归侨及其子女解除婚姻关系的；（二）华侨、归侨死亡后其原配偶与非华侨、归侨再婚的；（三）与华侨、归侨依法解除抚养关系的。
择一事由和适用性核对
-/
def check_e5efa481b26e_4 : Rule :=
  ⟨"有下列情况之一的，侨眷身份自行丧失：", .trigger, "依法与华侨、归侨及其子女解除婚姻关系的", "华侨、归侨死亡后其原配偶与非华侨、归侨再婚的", ["与华侨、归侨依法解除抚养关系的"]⟩
theorem rule_e5efa481b26e_4 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e5efa481b26e_4 s xs = hit check_e5efa481b26e_4.mode ↔
      s = .yes ∧ xs.length = count check_e5efa481b26e_4 ∧ witness check_e5efa481b26e_4.mode ∈ xs :=
  hit_iff check_e5efa481b26e_4 s xs
example : tests check_e5efa481b26e_4 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第八条（节选）　省人民政府确定的重点建设项目，有下列情形之一的，经省人民政府批准，可以进行邀请招标：（一）因项目技术复杂或者有特殊要求的；（二）对专有技术和专利权保护有特殊要求的；（三）受自然资源或者环境限制等原因不宜公开招标的。
择一事由和适用性核对
-/
def check_a387c888d0f2_8 : Rule :=
  ⟨"省人民政府确定的重点建设项目，有下列情形之一的，经省人民政府批准，可以进行邀请招标：", .trigger, "因项目技术复杂或者有特殊要求的", "对专有技术和专利权保护有特殊要求的", ["受自然资源或者环境限制等原因不宜公开招标的"]⟩
theorem rule_a387c888d0f2_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a387c888d0f2_8 s xs = hit check_a387c888d0f2_8.mode ↔
      s = .yes ∧ xs.length = count check_a387c888d0f2_8 ∧ witness check_a387c888d0f2_8.mode ∈ xs :=
  hit_iff check_a387c888d0f2_8 s xs
example : tests check_a387c888d0f2_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十条（节选）　有下列行为之一的，视为无准运证运输烟草专卖品：（一）使用过期、复印、涂改、伪造或者重复使用的准运证；（二）运输的烟草专卖品与准运证核定的品种、规格、数量、调入、调出单位和运达地点不符的；（三）无烟草专卖行政主管部门证明，邮寄或者异地携带烟叶、烟草制品超过国务院有关部门规定的限量一倍以上的；（四）无烟草专卖品准运证又无法提供在当地购买烟草专卖品的有效证明的。
择一事由和适用性核对
-/
def check_88171c16cdfe_20 : Rule :=
  ⟨"有下列行为之一的，视为无准运证运输烟草专卖品：", .trigger, "使用过期、复印、涂改、伪造或者重复使用的准运证", "运输的烟草专卖品与准运证核定的品种、规格、数量、调入、调出单位和运达地点不符的", ["无烟草专卖行政主管部门证明，邮寄或者异地携带烟叶、烟草制品超过国务院有关部门规定的限量一倍以上的",
   "无烟草专卖品准运证又无法提供在当地购买烟草专卖品的有效证明的"]⟩
theorem rule_88171c16cdfe_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_88171c16cdfe_20 s xs = hit check_88171c16cdfe_20.mode ↔
      s = .yes ∧ xs.length = count check_88171c16cdfe_20 ∧ witness check_88171c16cdfe_20.mode ∈ xs :=
  hit_iff check_88171c16cdfe_20 s xs
example : tests check_88171c16cdfe_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第三十三条（节选）　旅游者享有下列权利：（一）知悉购买的旅游产品和服务的真实情况；（二）自主选择旅游经营者和旅游产品、服务；（三）拒绝强制交易；（四）要求旅游经营者按照合同约定提供产品和服务；（五）人身、财产安全遭遇危险时，请求旅游经营者、当地人民政府及其有关部门救助和保护；（六）人身、财产受到侵害的，依法获得赔偿；（七）法律、法规规定或者旅游合同约定的其他权利。
逐项权利行使核对
-/
def check_950f5ebbbdd9_33 : Rule :=
  ⟨"旅游者享有下列权利：", .right, "知悉购买的旅游产品和服务的真实情况", "自主选择旅游经营者和旅游产品、服务", ["拒绝强制交易",
   "要求旅游经营者按照合同约定提供产品和服务",
   "人身、财产安全遭遇危险时，请求旅游经营者、当地人民政府及其有关部门救助和保护",
   "人身、财产受到侵害的，依法获得赔偿",
   "法律、法规规定或者旅游合同约定的其他权利"]⟩
theorem rule_950f5ebbbdd9_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_950f5ebbbdd9_33 s xs = hit check_950f5ebbbdd9_33.mode ↔
      s = .yes ∧ xs.length = count check_950f5ebbbdd9_33 ∧ witness check_950f5ebbbdd9_33.mode ∈ xs :=
  hit_iff check_950f5ebbbdd9_33 s xs
example : tests check_950f5ebbbdd9_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第十七条（节选）　符合下列条件之一的企业，享受国家和省规定的税收、信贷、行政事业收费等方面的优惠政策：（一）以少数民族为主要服务对象的企业；（二）少数民族职工占职工总数百分之三十以上的企业；（三）在少数民族聚居地区兴办的企业。
择一事由和适用性核对
-/
def check_0c2e78fc951c_17 : Rule :=
  ⟨"符合下列条件之一的企业，享受国家和省规定的税收、信贷、行政事业收费等方面的优惠政策：", .trigger, "以少数民族为主要服务对象的企业", "少数民族职工占职工总数百分之三十以上的企业", ["在少数民族聚居地区兴办的企业"]⟩
theorem rule_0c2e78fc951c_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c2e78fc951c_17 s xs = hit check_0c2e78fc951c_17.mode ↔
      s = .yes ∧ xs.length = count check_0c2e78fc951c_17 ∧ witness check_0c2e78fc951c_17.mode ∈ xs :=
  hit_iff check_0c2e78fc951c_17 s xs
example : tests check_0c2e78fc951c_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五十三条（节选）　消费者与经营者发生消费争议的，可以通过下列途径解决：（一）与经营者协商和解；（二）请求消费者权益保护委员会或者依法成立的其他调解组织调解；（三）向有关行政部门投诉；（四）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_eb3019d1c5c5_53 : Rule :=
  ⟨"消费者与经营者发生消费争议的，可以通过下列途径解决：", .option, "与经营者协商和解", "请求消费者权益保护委员会或者依法成立的其他调解组织调解", ["向有关行政部门投诉",
   "根据与经营者达成的仲裁协议提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_eb3019d1c5c5_53 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb3019d1c5c5_53 s xs = hit check_eb3019d1c5c5_53.mode ↔
      s = .yes ∧ xs.length = count check_eb3019d1c5c5_53 ∧ witness check_eb3019d1c5c5_53.mode ∈ xs :=
  hit_iff check_eb3019d1c5c5_53 s xs
example : tests check_eb3019d1c5c5_53 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第十一条（节选）　任何单位和个人不得实施下列影响电动自行车质量和道路交通安全的行为：（一）拼装电动自行车；（二）加装、改装或者更换电动机、蓄电池等动力装置，导致电动自行车不符合强制性国家标准；（三）拆除或者改换限速装置，导致最高时速超过强制性国家标准；（四）改变电动自行车铭牌、电动机编码、整车编码等；（五）违反规定加装车篷、雨棚、车厢等装置，影响交通安全。
逐项禁止与行为发生核对
-/
def check_8b0b2a698710_11 : Rule :=
  ⟨"任何单位和个人不得实施下列影响电动自行车质量和道路交通安全的行为：", .ban, "拼装电动自行车", "加装、改装或者更换电动机、蓄电池等动力装置，导致电动自行车不符合强制性国家标准", ["拆除或者改换限速装置，导致最高时速超过强制性国家标准",
   "改变电动自行车铭牌、电动机编码、整车编码等",
   "违反规定加装车篷、雨棚、车厢等装置，影响交通安全"]⟩
theorem rule_8b0b2a698710_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8b0b2a698710_11 s xs = hit check_8b0b2a698710_11.mode ↔
      s = .yes ∧ xs.length = count check_8b0b2a698710_11 ∧ witness check_8b0b2a698710_11.mode ∈ xs :=
  hit_iff check_8b0b2a698710_11 s xs
example : tests check_8b0b2a698710_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十条（节选）　具有下列条件之一的区域，应当建立自然保护区：（一）典型的自然地理区域、有代表性的自然生态系统区域以及已经遭受破坏但经保护能够恢复的同类自然生态系统区域；（二）珍稀、濒危野生动植物物种的天然集中分布区域；（三）具有特殊保护价值的湿地、水域、森林和草地；（四）具有重大科学文化价值的地质构造、著名溶洞、化石分布区、火山、温泉等自然遗迹；（五）经国务院或者省人民政府批准，需要予以特殊保护的其他自然区域。
择一事由和适用性核对
-/
def check_49216ee8e179_10 : Rule :=
  ⟨"具有下列条件之一的区域，应当建立自然保护区：", .trigger, "典型的自然地理区域、有代表性的自然生态系统区域以及已经遭受破坏但经保护能够恢复的同类自然生态系统区域", "珍稀、濒危野生动植物物种的天然集中分布区域", ["具有特殊保护价值的湿地、水域、森林和草地",
   "具有重大科学文化价值的地质构造、著名溶洞、化石分布区、火山、温泉等自然遗迹",
   "经国务院或者省人民政府批准，需要予以特殊保护的其他自然区域"]⟩
theorem rule_49216ee8e179_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_49216ee8e179_10 s xs = hit check_49216ee8e179_10.mode ↔
      s = .yes ∧ xs.length = count check_49216ee8e179_10 ∧ witness check_49216ee8e179_10.mode ∈ xs :=
  hit_iff check_49216ee8e179_10 s xs
example : tests check_49216ee8e179_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十五条（节选）　食品小作坊、小餐饮、食品摊贩不得有下列行为：（一）在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质；（二）生产经营超范围、超限量使用食品添加剂的食品；（三）使用餐厨废弃物或者餐厨废弃物的提炼物作为原料生产食品。
逐项禁止与行为发生核对
-/
def check_fc44524b33ec_35 : Rule :=
  ⟨"食品小作坊、小餐饮、食品摊贩不得有下列行为：", .ban, "在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质", "生产经营超范围、超限量使用食品添加剂的食品", ["使用餐厨废弃物或者餐厨废弃物的提炼物作为原料生产食品"]⟩
theorem rule_fc44524b33ec_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fc44524b33ec_35 s xs = hit check_fc44524b33ec_35.mode ↔
      s = .yes ∧ xs.length = count check_fc44524b33ec_35 ∧ witness check_fc44524b33ec_35.mode ∈ xs :=
  hit_iff check_fc44524b33ec_35 s xs
example : tests check_fc44524b33ec_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
