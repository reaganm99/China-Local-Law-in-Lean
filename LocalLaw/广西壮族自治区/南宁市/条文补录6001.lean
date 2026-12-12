import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第十八条（节选）　住宅建设项目配套建设的中小学校、幼儿园竣工验收备案之日起三个月内，建设单位应当按照土地出让合同或者划拨决定书的要求将学校、幼儿园和有关建设资料全部移交给教育行政部门，并协助办理不动产登记。
同案两步履行核对
-/
def check_b0480dd66ff8_18 : Rule :=
  ⟨"住宅建设项目配套建设的中小学校、幼儿园竣工验收备案之日起三个月内，建设单位应当", "按照土地出让合同或者划拨决定书的要求将学校、幼儿园和有关建设资料全部移交给教育行政部门", "并", "协助办理不动产登记", .must⟩
theorem rule_b0480dd66ff8_18 (e : Evidence) :
    review check_b0480dd66ff8_18 e = .met ↔ complete check_b0480dd66ff8_18 e :=
  met_iff check_b0480dd66ff8_18 e
example : tests check_b0480dd66ff8_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第十三条（节选）　在五象岭核心保护区内举办活动应当在五象岭保护管理机构指定的区域内进行，不得破坏自然资源和生态环境。
同案履行及禁止核对
-/
def check_ae646ead47a4_13 : Rule :=
  ⟨"在五象岭核心保护区内举办活动应当", "在五象岭保护管理机构指定的区域内进行", "不得", "破坏自然资源和生态环境", .mustNot⟩
theorem rule_ae646ead47a4_13 (e : Evidence) :
    review check_ae646ead47a4_13 e = .met ↔ complete check_ae646ead47a4_13 e :=
  met_iff check_ae646ead47a4_13 e
example : tests check_ae646ead47a4_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第十五条（节选）　大明山内村庄的规划和设计，应当体现地方风情和壮乡特色，并与生态环境相协调。
同案两步履行核对
-/
def check_594d0714b7a3_15 : Rule :=
  ⟨"大明山内村庄的规划和设计，应当", "体现地方风情和壮乡特色", "并", "与生态环境相协调", .must⟩
theorem rule_594d0714b7a3_15 (e : Evidence) :
    review check_594d0714b7a3_15 e = .met ↔ complete check_594d0714b7a3_15 e :=
  met_iff check_594d0714b7a3_15 e
example : tests check_594d0714b7a3_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十七条（节选）　大明山内旅游景区（点）或者乡村旅游经营地，应当加强旅游公共厕所、生活垃圾和污水处理等设施的建设和改造，加快推进生活垃圾和污水的统一处置。
并列行动分别核对
-/
def check_594d0714b7a3_27 : Rule :=
  ⟨"大明山内旅游景区（点）或者乡村旅游经营地，应当", "加强旅游公共厕所、生活垃圾和污水处理等设施的建设和改造", "", "加快推进生活垃圾和污水的统一处置", .must⟩
theorem rule_594d0714b7a3_27 (e : Evidence) :
    review check_594d0714b7a3_27 e = .met ↔ complete check_594d0714b7a3_27 e :=
  met_iff check_594d0714b7a3_27 e
example : tests check_594d0714b7a3_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三十四条（节选）　在自然保护区和自然保护小区、旅游景区（点）和市人民政府划定的其他区域内，车辆运输垃圾、渣土、砂石等散装、流体物料的，应当采取密闭或者覆盖等措施，不得洒漏。
同案履行及禁止核对
-/
def check_594d0714b7a3_34 : Rule :=
  ⟨"在自然保护区和自然保护小区、旅游景区（点）和市人民政府划定的其他区域内，车辆运输垃圾、渣土、砂石等散装、流体物料的，应当", "采取密闭或者覆盖等措施", "不得", "洒漏", .mustNot⟩
theorem rule_594d0714b7a3_34 (e : Evidence) :
    review check_594d0714b7a3_34 e = .met ↔ complete check_594d0714b7a3_34 e :=
  met_iff check_594d0714b7a3_34 e
example : tests check_594d0714b7a3_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第五条（节选）　任何单位和个人都应当尊重回族、维吾尔族等少数民族的饮食习惯，不得歧视和干涉。
同案履行及禁止核对
-/
def check_5663b490f8fb_5 : Rule :=
  ⟨"任何单位和个人都应当", "尊重回族、维吾尔族等少数民族的饮食习惯", "不得", "歧视和干涉", .mustNot⟩
theorem rule_5663b490f8fb_5 (e : Evidence) :
    review check_5663b490f8fb_5 e = .met ↔ complete check_5663b490f8fb_5 e :=
  met_iff check_5663b490f8fb_5 e
example : tests check_5663b490f8fb_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十九条（节选）　在湿地公园内举办活动应当在管理机构指定的区域内进行，不得破坏自然资源和生态环境。
同案履行及禁止核对
-/
def check_c5f3aacb4d97_29 : Rule :=
  ⟨"在湿地公园内举办活动应当", "在管理机构指定的区域内进行", "不得", "破坏自然资源和生态环境", .mustNot⟩
theorem rule_c5f3aacb4d97_29 (e : Evidence) :
    review check_c5f3aacb4d97_29 e = .met ↔ complete check_c5f3aacb4d97_29 e :=
  met_iff check_c5f3aacb4d97_29 e
example : tests check_c5f3aacb4d97_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十一条（节选）　管理委员会及其工作人员应当遵循廉洁、高效、公开、公平、公正的原则依法开展工作，提供优质服务；
并列行动分别核对
-/
def check_be165f0c0486_11 : Rule :=
  ⟨"管理委员会及其工作人员应当", "遵循廉洁、高效、公开、公平、公正的原则依法开展工作", "", "提供优质服务", .must⟩
theorem rule_be165f0c0486_11 (e : Evidence) :
    review check_be165f0c0486_11 e = .met ↔ complete check_be165f0c0486_11 e :=
  met_iff check_be165f0c0486_11 e
example : tests check_be165f0c0486_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十四条（节选）　经济技术开发区内的单位和个人必须遵守环境保护的法律、法规，执行有关劳动保护、安全生产、工业卫生的规定。
并列行动分别核对
-/
def check_be165f0c0486_24 : Rule :=
  ⟨"经济技术开发区内的单位和个人必须", "遵守环境保护的法律、法规", "", "执行有关劳动保护、安全生产、工业卫生的规定", .must⟩
theorem rule_be165f0c0486_24 (e : Evidence) :
    review check_be165f0c0486_24 e = .met ↔ complete check_be165f0c0486_24 e :=
  met_iff check_be165f0c0486_24 e
example : tests check_be165f0c0486_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
