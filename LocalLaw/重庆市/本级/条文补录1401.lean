import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四条（节选）　自贸试验区应当遵循投资开放、贸易便利、金融创新、服务完善和监管高效的原则，
并列原则核对
-/
def check_13bb0ee18277_4 : Rule := ⟨.principles, "自贸试验区", "遵循", "投资开放", ["贸易便利", "金融创新", "服务完善和监管高效"]⟩
theorem rule_13bb0ee18277_4 (e : Evidence) :
    review check_13bb0ee18277_4 e = .unmet ↔ gap check_13bb0ee18277_4 e :=
  gap_iff check_13bb0ee18277_4 e
example : tests check_13bb0ee18277_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第五条（节选）　继续教育必须坚持理论联系实际、学用结合、讲求实效的原则。
并列原则核对
-/
def check_a0da3fb73045_5 : Rule := ⟨.principles, "继续教育", "坚持", "理论联系实际", ["学用结合", "讲求实效"]⟩
theorem rule_a0da3fb73045_5 (e : Evidence) :
    review check_a0da3fb73045_5 e = .unmet ↔ gap check_a0da3fb73045_5 e :=
  gap_iff check_a0da3fb73045_5 e
example : tests check_a0da3fb73045_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二十一条（节选）　新（改、扩）建学校，应当符合办学标准和建设标准，
标准规范核对
-/
def check_309203bf7c3a_21 : Rule := ⟨.technical, "新（改、扩）建学校，", "符合", "办学标准和建设标准", []⟩
theorem rule_309203bf7c3a_21 (e : Evidence) :
    review check_309203bf7c3a_21 e = .unmet ↔ gap check_309203bf7c3a_21 e :=
  gap_iff check_309203bf7c3a_21 e
example : tests check_309203bf7c3a_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第四条（节选）　人力资源市场活动应当遵循合法、公平、诚信的原则。
并列原则核对
-/
def check_36aa6ed1d30c_4 : Rule := ⟨.principles, "人力资源市场活动", "遵循", "合法", ["公平", "诚信"]⟩
theorem rule_36aa6ed1d30c_4 (e : Evidence) :
    review check_36aa6ed1d30c_4 e = .unmet ↔ gap check_36aa6ed1d30c_4 e :=
  gap_iff check_36aa6ed1d30c_4 e
example : tests check_36aa6ed1d30c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第三十七条（节选）　供电企业进行用电安全检查应当遵守国家有关保密规定，
规定要求核对
-/
def check_9b38fdc929af_37 : Rule := ⟨.provisions, "供电企业进行用电安全检查", "遵守", "国家有关保密规定", []⟩
theorem rule_9b38fdc929af_37 (e : Evidence) :
    review check_9b38fdc929af_37 e = .unmet ↔ gap check_9b38fdc929af_37 e :=
  gap_iff check_9b38fdc929af_37 e
example : tests check_9b38fdc929af_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第三条（节选）　停车管理应当遵循政府主导、社会共治、便民惠民、智慧高效的原则。
并列原则核对
-/
def check_6771ebc2688f_3 : Rule := ⟨.principles, "停车管理", "遵循", "政府主导", ["社会共治", "便民惠民", "智慧高效"]⟩
theorem rule_6771ebc2688f_3 (e : Evidence) :
    review check_6771ebc2688f_3 e = .unmet ↔ gap check_6771ebc2688f_3 e :=
  gap_iff check_6771ebc2688f_3 e
example : tests check_6771ebc2688f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第十五条（节选）　设置机械式停车设施的停车场，应当符合用地、环保、建设、消防以及特种设备等法律、法规要求和技术标准，
标准规范核对
-/
def check_6771ebc2688f_15 : Rule := ⟨.technical, "设置机械式停车设施的停车场，", "符合", "用地、环保、建设、消防以及特种设备等法律、法规要求和技术标准", []⟩
theorem rule_6771ebc2688f_15 (e : Evidence) :
    review check_6771ebc2688f_15 e = .unmet ↔ gap check_6771ebc2688f_15 e :=
  gap_iff check_6771ebc2688f_15 e
example : tests check_6771ebc2688f_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第二十六条（节选）　居民住宅区体育设施开放应当遵守国家和本市有关物业管理的规定。
规定要求核对
-/
def check_324ff434fc20_26 : Rule := ⟨.provisions, "居民住宅区体育设施开放", "遵守", "国家和本市有关物业管理的规定", []⟩
theorem rule_324ff434fc20_26 (e : Evidence) :
    review check_324ff434fc20_26 e = .unmet ↔ gap check_324ff434fc20_26 e :=
  gap_iff check_324ff434fc20_26 e
example : tests check_324ff434fc20_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第二十五条（节选）　在公路建筑控制区范围内设置广告牌应当符合本市户外广告设置规划，
规划方案核对
-/
def check_bd6e978d743a_25 : Rule := ⟨.planning, "在公路建筑控制区范围内设置广告牌", "符合", "本市户外广告设置规划", []⟩
theorem rule_bd6e978d743a_25 (e : Evidence) :
    review check_bd6e978d743a_25 e = .unmet ↔ gap check_bd6e978d743a_25 e :=
  gap_iff check_bd6e978d743a_25 e
example : tests check_bd6e978d743a_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三十三条（节选）　车辆的外廓尺寸、轴荷和总质量应当符合国家有关车辆外廓尺寸、轴荷、质量限值等机动车安全技术标准，
标准规范核对
-/
def check_bd6e978d743a_33 : Rule := ⟨.technical, "车辆的外廓尺寸、轴荷和总质量", "符合", "国家有关车辆外廓尺寸、轴荷、质量限值等机动车安全技术标准", []⟩
theorem rule_bd6e978d743a_33 (e : Evidence) :
    review check_bd6e978d743a_33 e = .unmet ↔ gap check_bd6e978d743a_33 e :=
  gap_iff check_bd6e978d743a_33 e
example : tests check_bd6e978d743a_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十条（节选）　农业机械产品质量、维修质量和作业质量等应当执行国家强制性标准。
标准规范核对
-/
def check_546193f402a3_20 : Rule := ⟨.technical, "农业机械产品质量、维修质量和作业质量等", "执行", "国家强制性标准", []⟩
theorem rule_546193f402a3_20 (e : Evidence) :
    review check_546193f402a3_20 e = .unmet ↔ gap check_546193f402a3_20 e :=
  gap_iff check_546193f402a3_20 e
example : tests check_546193f402a3_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十六条（节选）　设施农用地应当符合国土空间规划，
规划方案核对
-/
def check_546193f402a3_36 : Rule := ⟨.planning, "设施农用地", "符合", "国土空间规划", []⟩
theorem rule_546193f402a3_36 (e : Evidence) :
    review check_546193f402a3_36 e = .unmet ↔ gap check_546193f402a3_36 e :=
  gap_iff check_546193f402a3_36 e
example : tests check_546193f402a3_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第五条（节选）　农村集体资产管理应当坚持民主决策、民主管理、民主监督、成员受益、公开透明的原则。
并列原则核对
-/
def check_10fd189dace9_5 : Rule := ⟨.principles, "农村集体资产管理", "坚持", "民主决策", ["民主管理", "民主监督", "成员受益", "公开透明"]⟩
theorem rule_10fd189dace9_5 (e : Evidence) :
    review check_10fd189dace9_5 e = .unmet ↔ gap check_10fd189dace9_5 e :=
  gap_iff check_10fd189dace9_5 e
example : tests check_10fd189dace9_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第四十二条（节选）　医疗机构开办网站从事互联网医疗保健信息服务，应当遵守国家有关规定，
规定要求核对
-/
def check_7f757487f8e1_42 : Rule := ⟨.provisions, "医疗机构开办网站从事互联网医疗保健信息服务，", "遵守", "国家有关规定", []⟩
theorem rule_7f757487f8e1_42 (e : Evidence) :
    review check_7f757487f8e1_42 e = .unmet ↔ gap check_7f757487f8e1_42 e :=
  gap_iff check_7f757487f8e1_42 e
example : tests check_7f757487f8e1_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第四十三条（节选）　医疗机构发布广告应当遵守广告管理法律法规，
规定要求核对
-/
def check_7f757487f8e1_43 : Rule := ⟨.provisions, "医疗机构发布广告", "遵守", "广告管理法律法规", []⟩
theorem rule_7f757487f8e1_43 (e : Evidence) :
    review check_7f757487f8e1_43 e = .unmet ↔ gap check_7f757487f8e1_43 e :=
  gap_iff check_7f757487f8e1_43 e
example : tests check_7f757487f8e1_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第四条（节选）　厂务公开应当遵循法律法规的规定，
规定要求核对
-/
def check_1a19c28aa345_4 : Rule := ⟨.provisions, "厂务公开", "遵循", "法律法规的规定", []⟩
theorem rule_1a19c28aa345_4 (e : Evidence) :
    review check_1a19c28aa345_4 e = .unmet ↔ gap check_1a19c28aa345_4 e :=
  gap_iff check_1a19c28aa345_4 e
example : tests check_1a19c28aa345_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三条（节选）　历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑保护应当遵循科学规划、分级管理、严格保护、合理利用的原则。
并列原则核对
-/
def check_ddf2fb5a196c_3 : Rule := ⟨.principles, "历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑保护", "遵循", "科学规划", ["分级管理", "严格保护", "合理利用"]⟩
theorem rule_ddf2fb5a196c_3 (e : Evidence) :
    review check_ddf2fb5a196c_3 e = .unmet ↔ gap check_ddf2fb5a196c_3 e :=
  gap_iff check_ddf2fb5a196c_3 e
example : tests check_ddf2fb5a196c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第九条（节选）　申请从事的司法鉴定业务，有特殊资质要求的，应当符合法律、行政法规的规定。
规定要求核对
-/
def check_7ec003e486ca_9 : Rule := ⟨.provisions, "申请从事的司法鉴定业务，有特殊资质要求的，", "符合", "法律、行政法规的规定", []⟩
theorem rule_7ec003e486ca_9 (e : Evidence) :
    review check_7ec003e486ca_9 e = .unmet ↔ gap check_7ec003e486ca_9 e :=
  gap_iff check_7ec003e486ca_9 e
example : tests check_7ec003e486ca_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五条（节选）　土地房屋权属登记应当遵循便民高效、信息公开的原则，
并列原则核对
-/
def check_093e81c0475a_5 : Rule := ⟨.principles, "土地房屋权属登记", "遵循", "便民高效", ["信息公开"]⟩
theorem rule_093e81c0475a_5 (e : Evidence) :
    review check_093e81c0475a_5 e = .unmet ↔ gap check_093e81c0475a_5 e :=
  gap_iff check_093e81c0475a_5 e
example : tests check_093e81c0475a_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第三十条（节选）　建设项目需要使用土地的，应当符合国土空间规划、土地利用年度计划、用途管制以及节约资源、保护生态环境的要求，
规定要求核对
-/
def check_22e4e7aa1373_30 : Rule := ⟨.provisions, "建设项目需要使用土地的，", "符合", "国土空间规划、土地利用年度计划、用途管制以及节约资源、保护生态环境的要求", []⟩
theorem rule_22e4e7aa1373_30 (e : Evidence) :
    review check_22e4e7aa1373_30 e = .unmet ↔ gap check_22e4e7aa1373_30 e :=
  gap_iff check_22e4e7aa1373_30 e
example : tests check_22e4e7aa1373_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第五条（节选）　地名的命名、更名、使用、标志设置、文化保护应当遵守法律法规和国家有关规定，
规定要求核对
-/
def check_57ba35863e8a_5 : Rule := ⟨.provisions, "地名的命名、更名、使用、标志设置、文化保护", "遵守", "法律法规和国家有关规定", []⟩
theorem rule_57ba35863e8a_5 (e : Evidence) :
    review check_57ba35863e8a_5 e = .unmet ↔ gap check_57ba35863e8a_5 e :=
  gap_iff check_57ba35863e8a_5 e
example : tests check_57ba35863e8a_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十三条（节选）　地质灾害治理工程的勘查、设计、施工和监理应当符合国家和本市地质灾害防治工程标准和技术规范；
标准规范核对
-/
def check_f7dc296989df_43 : Rule := ⟨.technical, "地质灾害治理工程的勘查、设计、施工和监理", "符合", "国家和本市地质灾害防治工程标准和技术规范", []⟩
theorem rule_f7dc296989df_43 (e : Evidence) :
    review check_f7dc296989df_43 e = .unmet ↔ gap check_f7dc296989df_43 e :=
  gap_iff check_f7dc296989df_43 e
example : tests check_f7dc296989df_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三条（节选）　最低生活保障工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_5d91112b9b8a_3 : Rule := ⟨.principles, "最低生活保障工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_5d91112b9b8a_3 (e : Evidence) :
    review check_5d91112b9b8a_3 e = .unmet ↔ gap check_5d91112b9b8a_3 e :=
  gap_iff check_5d91112b9b8a_3 e
example : tests check_5d91112b9b8a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第五条（节选）　制定和实施城乡规划，应当遵循城乡统筹、协调发展、资源节约和先规划后建设的原则，
并列原则核对
-/
def check_be7bfb6ca5d0_5 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["协调发展", "资源节约和先规划后建设"]⟩
theorem rule_be7bfb6ca5d0_5 (e : Evidence) :
    review check_be7bfb6ca5d0_5 e = .unmet ↔ gap check_be7bfb6ca5d0_5 e :=
  gap_iff check_be7bfb6ca5d0_5 e
example : tests check_be7bfb6ca5d0_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十一条（节选）　编制城乡规划应当遵守国家标准和规范的强制性规定。
规定要求核对
-/
def check_be7bfb6ca5d0_31 : Rule := ⟨.provisions, "编制城乡规划", "遵守", "国家标准和规范的强制性规定", []⟩
theorem rule_be7bfb6ca5d0_31 (e : Evidence) :
    review check_be7bfb6ca5d0_31 e = .unmet ↔ gap check_be7bfb6ca5d0_31 e :=
  gap_iff check_be7bfb6ca5d0_31 e
example : tests check_be7bfb6ca5d0_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第四十二条（节选）　制定和实施城乡规划应当遵守规划技术规定。
规定要求核对
-/
def check_be7bfb6ca5d0_42 : Rule := ⟨.provisions, "制定和实施城乡规划", "遵守", "规划技术规定", []⟩
theorem rule_be7bfb6ca5d0_42 (e : Evidence) :
    review check_be7bfb6ca5d0_42 e = .unmet ↔ gap check_be7bfb6ca5d0_42 e :=
  gap_iff check_be7bfb6ca5d0_42 e
example : tests check_be7bfb6ca5d0_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第六十七条（节选）　因经济社会发展、产业布局调整、城市区域功能调整需要改变一定区域内建筑物使用性质的，应当符合控制性详细规划和现行土地管理规定，
规定要求核对
-/
def check_be7bfb6ca5d0_67 : Rule := ⟨.provisions, "因经济社会发展、产业布局调整、城市区域功能调整需要改变一定区域内建筑物使用性质的，", "符合", "控制性详细规划和现行土地管理规定", []⟩
theorem rule_be7bfb6ca5d0_67 (e : Evidence) :
    review check_be7bfb6ca5d0_67 e = .unmet ↔ gap check_be7bfb6ca5d0_67 e :=
  gap_iff check_be7bfb6ca5d0_67 e
example : tests check_be7bfb6ca5d0_67 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第三条（节选）　本市城市供水用水应当遵循安全、节约、优质、高效的原则，
并列原则核对
-/
def check_53c41b5a7915_3 : Rule := ⟨.principles, "本市城市供水用水", "遵循", "安全", ["节约", "优质", "高效"]⟩
theorem rule_53c41b5a7915_3 (e : Evidence) :
    review check_53c41b5a7915_3 e = .unmet ↔ gap check_53c41b5a7915_3 e :=
  gap_iff check_53c41b5a7915_3 e
example : tests check_53c41b5a7915_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第九条（节选）　人均公共绿地面积和绿化覆盖率等规划指标应当符合国家相关规定。
规定要求核对
-/
def check_11d468cecb90_9 : Rule := ⟨.provisions, "人均公共绿地面积和绿化覆盖率等规划指标", "符合", "国家相关规定", []⟩
theorem rule_11d468cecb90_9 (e : Evidence) :
    review check_11d468cecb90_9 e = .unmet ↔ gap check_11d468cecb90_9 e :=
  gap_iff check_11d468cecb90_9 e
example : tests check_11d468cecb90_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第七条（节选）　房地产转让应当符合法律、法规的规定。
规定要求核对
-/
def check_5ac1555f3637_7 : Rule := ⟨.provisions, "房地产转让", "符合", "法律、法规的规定", []⟩
theorem rule_5ac1555f3637_7 (e : Evidence) :
    review check_5ac1555f3637_7 e = .unmet ↔ gap check_5ac1555f3637_7 e :=
  gap_iff check_5ac1555f3637_7 e
example : tests check_5ac1555f3637_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十三条（节选）　公共文化设施的选址，应当遵循人口集中、交通便利、方便群众参与且易于疏散的原则，
并列原则核对
-/
def check_e5e70d0fa486_13 : Rule := ⟨.principles, "公共文化设施的选址，", "遵循", "人口集中", ["交通便利", "方便群众参与且易于疏散"]⟩
theorem rule_e5e70d0fa486_13 (e : Evidence) :
    review check_e5e70d0fa486_13 e = .unmet ↔ gap check_e5e70d0fa486_13 e :=
  gap_iff check_e5e70d0fa486_13 e
example : tests check_e5e70d0fa486_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第八条（节选）　农民专业合作社成员大会罢免理事长、理事、执行监事、监事会成员，应当符合法律法规和章程的规定。
规定要求核对
-/
def check_e7d876fb22de_8 : Rule := ⟨.provisions, "农民专业合作社成员大会罢免理事长、理事、执行监事、监事会成员，", "符合", "法律法规和章程的规定", []⟩
theorem rule_e7d876fb22de_8 (e : Evidence) :
    review check_e7d876fb22de_8 e = .unmet ↔ gap check_e7d876fb22de_8 e :=
  gap_iff check_e7d876fb22de_8 e
example : tests check_e7d876fb22de_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第二条（节选）　汉语拼音、方言、繁体字和异体字的使用应当符合《中华人民共和国国家通用语言文字法》的规定。
规定要求核对
-/
def check_1bd6413f0e4d_2 : Rule := ⟨.provisions, "汉语拼音、方言、繁体字和异体字的使用", "符合", "《中华人民共和国国家通用语言文字法》的规定", []⟩
theorem rule_1bd6413f0e4d_2 (e : Evidence) :
    review check_1bd6413f0e4d_2 e = .unmet ↔ gap check_1bd6413f0e4d_2 e :=
  gap_iff check_1bd6413f0e4d_2 e
example : tests check_1bd6413f0e4d_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第十三条（节选）　信息处理和信息技术产品中使用的语言文字应当符合国家的规范和标准。
标准规范核对
-/
def check_1bd6413f0e4d_13 : Rule := ⟨.technical, "信息处理和信息技术产品中使用的语言文字", "符合", "国家的规范和标准", []⟩
theorem rule_1bd6413f0e4d_13 (e : Evidence) :
    review check_1bd6413f0e4d_13 e = .unmet ↔ gap check_1bd6413f0e4d_13 e :=
  gap_iff check_1bd6413f0e4d_13 e
example : tests check_1bd6413f0e4d_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第六条（节选）　国旗制作应当符合国家标准。
标准规范核对
-/
def check_493407d72339_6 : Rule := ⟨.technical, "国旗制作", "符合", "国家标准", []⟩
theorem rule_493407d72339_6 (e : Evidence) :
    review check_493407d72339_6 e = .unmet ↔ gap check_493407d72339_6 e :=
  gap_iff check_493407d72339_6 e
example : tests check_493407d72339_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十四条（节选）　申请从事母婴保健技术服务的医疗保健机构，必须符合国务院卫生行政部门规定的条件和技术标准。
标准规范核对
-/
def check_e957d3c4857e_34 : Rule := ⟨.technical, "申请从事母婴保健技术服务的医疗保健机构，", "符合", "国务院卫生行政部门规定的条件和技术标准", []⟩
theorem rule_e957d3c4857e_34 (e : Evidence) :
    review check_e957d3c4857e_34 e = .unmet ↔ gap check_e957d3c4857e_34 e :=
  gap_iff check_e957d3c4857e_34 e
example : tests check_e957d3c4857e_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第九条（节选）　三峡水库重庆库区的渔业养殖应当坚持统一规划、合理布局、严格控制、科学放养、保护水质的原则。
并列原则核对
-/
def check_d8770e9b5b00_9 : Rule := ⟨.principles, "三峡水库重庆库区的渔业养殖", "坚持", "统一规划", ["合理布局", "严格控制", "科学放养", "保护水质"]⟩
theorem rule_d8770e9b5b00_9 (e : Evidence) :
    review check_d8770e9b5b00_9 e = .unmet ↔ gap check_d8770e9b5b00_9 e :=
  gap_iff check_d8770e9b5b00_9 e
example : tests check_d8770e9b5b00_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第八条（节选）　职业学校学生应当遵守法律、法规和学生行为规范，
规定要求核对
-/
def check_7886f47ea6fe_8 : Rule := ⟨.provisions, "职业学校学生", "遵守", "法律、法规和学生行为规范", []⟩
theorem rule_7886f47ea6fe_8 (e : Evidence) :
    review check_7886f47ea6fe_8 e = .unmet ↔ gap check_7886f47ea6fe_8 e :=
  gap_iff check_7886f47ea6fe_8 e
example : tests check_7886f47ea6fe_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十条（节选）　移民迁建（复建）的选址定点高程必须符合三峡库区规划的要求，
规划方案核对
-/
def check_540e00300e52_20 : Rule := ⟨.planning, "移民迁建（复建）的选址定点高程", "符合", "三峡库区规划的要求", []⟩
theorem rule_540e00300e52_20 (e : Evidence) :
    review check_540e00300e52_20 e = .unmet ↔ gap check_540e00300e52_20 e :=
  gap_iff check_540e00300e52_20 e
example : tests check_540e00300e52_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十九条（节选）　审计机关收集和处理相关电子数据应当遵守网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求，
规定要求核对
-/
def check_81c1be8200d1_29 : Rule := ⟨.provisions, "审计机关收集和处理相关电子数据", "遵守", "网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求", []⟩
theorem rule_81c1be8200d1_29 (e : Evidence) :
    review check_81c1be8200d1_29 e = .unmet ↔ gap check_81c1be8200d1_29 e :=
  gap_iff check_81c1be8200d1_29 e
example : tests check_81c1be8200d1_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四条（节选）　市政设施管理应当坚持统筹规划、科学配套、协调发展、高效便民的原则，
并列原则核对
-/
def check_c13323a40263_4 : Rule := ⟨.principles, "市政设施管理", "坚持", "统筹规划", ["科学配套", "协调发展", "高效便民"]⟩
theorem rule_c13323a40263_4 (e : Evidence) :
    review check_c13323a40263_4 e = .unmet ↔ gap check_c13323a40263_4 e :=
  gap_iff check_c13323a40263_4 e
example : tests check_c13323a40263_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第十二条（节选）　市政设施的养护维修应当执行国家和本市有关技术标准、技术规范，
标准规范核对
-/
def check_c13323a40263_12 : Rule := ⟨.technical, "市政设施的养护维修", "执行", "国家和本市有关技术标准、技术规范", []⟩
theorem rule_c13323a40263_12 (e : Evidence) :
    review check_c13323a40263_12 e = .unmet ↔ gap check_c13323a40263_12 e :=
  gap_iff check_c13323a40263_12 e
example : tests check_c13323a40263_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十一条（节选）　城市排水设施管理应当遵循减污、分流和集中处理的原则，
并列原则核对
-/
def check_c13323a40263_41 : Rule := ⟨.principles, "城市排水设施管理", "遵循", "减污", ["分流和集中处理"]⟩
theorem rule_c13323a40263_41 (e : Evidence) :
    review check_c13323a40263_41 e = .unmet ↔ gap check_c13323a40263_41 e :=
  gap_iff check_c13323a40263_41 e
example : tests check_c13323a40263_41 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五条（节选）　建筑活动应当坚持保证质量、保证安全、提高效益、公平竞争的原则。
并列原则核对
-/
def check_9502480e74c6_5 : Rule := ⟨.principles, "建筑活动", "坚持", "保证质量", ["保证安全", "提高效益", "公平竞争"]⟩
theorem rule_9502480e74c6_5 (e : Evidence) :
    review check_9502480e74c6_5 e = .unmet ↔ gap check_9502480e74c6_5 e :=
  gap_iff check_9502480e74c6_5 e
example : tests check_9502480e74c6_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十三条（节选）　建筑工程勘察、设计、施工、监理质量应当符合建设工程国家标准、行业标准、地方标准的要求。
规定要求核对
-/
def check_9502480e74c6_33 : Rule := ⟨.provisions, "建筑工程勘察、设计、施工、监理质量", "符合", "建设工程国家标准、行业标准、地方标准的要求", []⟩
theorem rule_9502480e74c6_33 (e : Evidence) :
    review check_9502480e74c6_33 e = .unmet ↔ gap check_9502480e74c6_33 e :=
  gap_iff check_9502480e74c6_33 e
example : tests check_9502480e74c6_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十六条（节选）　建筑工程设计应当符合建筑安全规程，
标准规范核对
-/
def check_9502480e74c6_46 : Rule := ⟨.technical, "建筑工程设计", "符合", "建筑安全规程", []⟩
theorem rule_9502480e74c6_46 (e : Evidence) :
    review check_9502480e74c6_46 e = .unmet ↔ gap check_9502480e74c6_46 e :=
  gap_iff check_9502480e74c6_46 e
example : tests check_9502480e74c6_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第六十二条（节选）　住房城乡建设主管部门实施行政处罚，应当遵守《中华人民共和国行政处罚法》的规定。
规定要求核对
-/
def check_9502480e74c6_62 : Rule := ⟨.provisions, "住房城乡建设主管部门实施行政处罚，", "遵守", "《中华人民共和国行政处罚法》的规定", []⟩
theorem rule_9502480e74c6_62 (e : Evidence) :
    review check_9502480e74c6_62 e = .unmet ↔ gap check_9502480e74c6_62 e :=
  gap_iff check_9502480e74c6_62 e
example : tests check_9502480e74c6_62 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三条（节选）　从事建设工程勘察、设计活动，应当坚持先勘察、后设计、再施工的原则。
并列原则核对
-/
def check_5bd4a108cdc1_3 : Rule := ⟨.principles, "从事建设工程勘察、设计活动，", "坚持", "先勘察", ["后设计", "再施工"]⟩
theorem rule_5bd4a108cdc1_3 (e : Evidence) :
    review check_5bd4a108cdc1_3 e = .unmet ↔ gap check_5bd4a108cdc1_3 e :=
  gap_iff check_5bd4a108cdc1_3 e
example : tests check_5bd4a108cdc1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十四条（节选）　建设工程勘察、设计收费应当符合国家的规定；
规定要求核对
-/
def check_5bd4a108cdc1_24 : Rule := ⟨.provisions, "建设工程勘察、设计收费", "符合", "国家的规定", []⟩
theorem rule_5bd4a108cdc1_24 (e : Evidence) :
    review check_5bd4a108cdc1_24 e = .unmet ↔ gap check_5bd4a108cdc1_24 e :=
  gap_iff check_5bd4a108cdc1_24 e
example : tests check_5bd4a108cdc1_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第七条（节选）　开发区的设立和调整应当遵循科学布局、总量控制的原则，
并列原则核对
-/
def check_319d75fe0530_7 : Rule := ⟨.principles, "开发区的设立和调整", "遵循", "科学布局", ["总量控制"]⟩
theorem rule_319d75fe0530_7 (e : Evidence) :
    review check_319d75fe0530_7 e = .unmet ↔ gap check_319d75fe0530_7 e :=
  gap_iff check_319d75fe0530_7 e
example : tests check_319d75fe0530_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第七条（节选）　从事旅店业、房屋出租业的单位和个人，必须遵守住宿登记管理制度和出租房屋管理制度；
规定要求核对
-/
def check_bf225a005086_7 : Rule := ⟨.provisions, "从事旅店业、房屋出租业的单位和个人，", "遵守", "住宿登记管理制度和出租房屋管理制度", []⟩
theorem rule_bf225a005086_7 (e : Evidence) :
    review check_bf225a005086_7 e = .unmet ↔ gap check_bf225a005086_7 e :=
  gap_iff check_bf225a005086_7 e
example : tests check_bf225a005086_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第三条（节选）　开展慈善活动应当遵循合法、自愿、诚信和非营利的原则，
并列原则核对
-/
def check_ebebb7db639a_3 : Rule := ⟨.principles, "开展慈善活动", "遵循", "合法", ["自愿", "诚信和非营利"]⟩
theorem rule_ebebb7db639a_3 (e : Evidence) :
    review check_ebebb7db639a_3 e = .unmet ↔ gap check_ebebb7db639a_3 e :=
  gap_iff check_ebebb7db639a_3 e
example : tests check_ebebb7db639a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第十条（节选）　设置户外广告应当符合国家和本市的有关技术标准和规范，
规定要求核对
-/
def check_48c03fe9e630_10 : Rule := ⟨.provisions, "设置户外广告", "符合", "国家和本市的有关技术标准和规范", []⟩
theorem rule_48c03fe9e630_10 (e : Evidence) :
    review check_48c03fe9e630_10 e = .unmet ↔ gap check_48c03fe9e630_10 e :=
  gap_iff check_48c03fe9e630_10 e
example : tests check_48c03fe9e630_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三十八条（节选）　凡进入本市的少数民族公民，应当遵守法律、法规和当地的有关规定。
规定要求核对
-/
def check_e64bb3ae9cd4_38 : Rule := ⟨.provisions, "凡进入本市的少数民族公民，", "遵守", "法律、法规和当地的有关规定", []⟩
theorem rule_e64bb3ae9cd4_38 (e : Evidence) :
    review check_e64bb3ae9cd4_38 e = .unmet ↔ gap check_e64bb3ae9cd4_38 e :=
  gap_iff check_e64bb3ae9cd4_38 e
example : tests check_e64bb3ae9cd4_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十二条（节选）　旅游经营者提供的产品、服务和设施，应当符合法律、法规规定和强制性标准要求。
规定要求核对
-/
def check_f9de6045d20c_12 : Rule := ⟨.provisions, "旅游经营者提供的产品、服务和设施，", "符合", "法律、法规规定和强制性标准要求", []⟩
theorem rule_f9de6045d20c_12 (e : Evidence) :
    review check_f9de6045d20c_12 e = .unmet ↔ gap check_f9de6045d20c_12 e :=
  gap_iff check_f9de6045d20c_12 e
example : tests check_f9de6045d20c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十八条（节选）　国有旅游资源经营权依法出让的，应当遵循公开、公平和公正的原则，
并列原则核对
-/
def check_f9de6045d20c_28 : Rule := ⟨.principles, "国有旅游资源经营权依法出让的，", "遵循", "公开", ["公平和公正"]⟩
theorem rule_f9de6045d20c_28 (e : Evidence) :
    review check_f9de6045d20c_28 e = .unmet ↔ gap check_f9de6045d20c_28 e :=
  gap_iff check_f9de6045d20c_28 e
example : tests check_f9de6045d20c_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三条（节选）　智能网联汽车发展工作应当坚持市场主导、政府引导、创新驱动、开放协同、包容审慎、安全有序、公平竞争的原则。
并列原则核对
-/
def check_9b47cd5a9146_3 : Rule := ⟨.principles, "智能网联汽车发展工作", "坚持", "市场主导", ["政府引导", "创新驱动", "开放协同", "包容审慎", "安全有序", "公平竞争"]⟩
theorem rule_9b47cd5a9146_3 (e : Evidence) :
    review check_9b47cd5a9146_3 e = .unmet ↔ gap check_9b47cd5a9146_3 e :=
  gap_iff check_9b47cd5a9146_3 e
example : tests check_9b47cd5a9146_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二十一条（节选）　具备辅助驾驶功能的智能网联汽车上道路行驶，应当符合国家相关技术标准和产品准入管理要求。
规定要求核对
-/
def check_9b47cd5a9146_21 : Rule := ⟨.provisions, "具备辅助驾驶功能的智能网联汽车上道路行驶，", "符合", "国家相关技术标准和产品准入管理要求", []⟩
theorem rule_9b47cd5a9146_21 (e : Evidence) :
    review check_9b47cd5a9146_21 e = .unmet ↔ gap check_9b47cd5a9146_21 e :=
  gap_iff check_9b47cd5a9146_21 e
example : tests check_9b47cd5a9146_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第二十五条（节选）　学校的服务设施建设必须符合国家有关标准。
标准规范核对
-/
def check_3319b6f498f7_25 : Rule := ⟨.technical, "学校的服务设施建设", "符合", "国家有关标准", []⟩
theorem rule_3319b6f498f7_25 (e : Evidence) :
    review check_3319b6f498f7_25 e = .unmet ↔ gap check_3319b6f498f7_25 e :=
  gap_iff check_3319b6f498f7_25 e
example : tests check_3319b6f498f7_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三十二条（节选）　未成年人科技、文化、体育、娱乐场所、设施应当符合国家规定的安全和健康标准，
标准规范核对
-/
def check_3319b6f498f7_32 : Rule := ⟨.technical, "未成年人科技、文化、体育、娱乐场所、设施", "符合", "国家规定的安全和健康标准", []⟩
theorem rule_3319b6f498f7_32 (e : Evidence) :
    review check_3319b6f498f7_32 e = .unmet ↔ gap check_3319b6f498f7_32 e :=
  gap_iff check_3319b6f498f7_32 e
example : tests check_3319b6f498f7_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十条（节选）　村镇供水工程建设应当符合村镇供水规划。
规划方案核对
-/
def check_c4c5ea623b58_10 : Rule := ⟨.planning, "村镇供水工程建设", "符合", "村镇供水规划", []⟩
theorem rule_c4c5ea623b58_10 (e : Evidence) :
    review check_c4c5ea623b58_10 e = .unmet ↔ gap check_c4c5ea623b58_10 e :=
  gap_iff check_c4c5ea623b58_10 e
example : tests check_c4c5ea623b58_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十二条（节选）　村镇供水工程的勘察、设计、施工、监理，应当符合国家和本市有关规定，
规定要求核对
-/
def check_c4c5ea623b58_12 : Rule := ⟨.provisions, "村镇供水工程的勘察、设计、施工、监理，", "符合", "国家和本市有关规定", []⟩
theorem rule_c4c5ea623b58_12 (e : Evidence) :
    review check_c4c5ea623b58_12 e = .unmet ↔ gap check_c4c5ea623b58_12 e :=
  gap_iff check_c4c5ea623b58_12 e
example : tests check_c4c5ea623b58_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四十一条（节选）　水表应当符合计量标准。
标准规范核对
-/
def check_c4c5ea623b58_41 : Rule := ⟨.technical, "水表", "符合", "计量标准", []⟩
theorem rule_c4c5ea623b58_41 (e : Evidence) :
    review check_c4c5ea623b58_41 e = .unmet ↔ gap check_c4c5ea623b58_41 e :=
  gap_iff check_c4c5ea623b58_41 e
example : tests check_c4c5ea623b58_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第十条（节选）　镇总体规划、乡规划和村规划，应当符合国民经济和社会发展规划，
规划方案核对
-/
def check_1130839cb8ba_10 : Rule := ⟨.planning, "镇总体规划、乡规划和村规划，", "符合", "国民经济和社会发展规划", []⟩
theorem rule_1130839cb8ba_10 (e : Evidence) :
    review check_1130839cb8ba_10 e = .unmet ↔ gap check_1130839cb8ba_10 e :=
  gap_iff check_1130839cb8ba_10 e
example : tests check_1130839cb8ba_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第十五条（节选）　村镇规划的编制应当遵循国家和本市有关编制办法、技术标准和规范的规定。
规定要求核对
-/
def check_1130839cb8ba_15 : Rule := ⟨.provisions, "村镇规划的编制", "遵循", "国家和本市有关编制办法、技术标准和规范的规定", []⟩
theorem rule_1130839cb8ba_15 (e : Evidence) :
    review check_1130839cb8ba_15 e = .unmet ↔ gap check_1130839cb8ba_15 e :=
  gap_iff check_1130839cb8ba_15 e
example : tests check_1130839cb8ba_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十一条（节选）　村镇建设工程设计应当遵循经济、适用、安全和美观的原则，
并列原则核对
-/
def check_1130839cb8ba_21 : Rule := ⟨.principles, "村镇建设工程设计", "遵循", "经济", ["适用", "安全和美观"]⟩
theorem rule_1130839cb8ba_21 (e : Evidence) :
    review check_1130839cb8ba_21 e = .unmet ↔ gap check_1130839cb8ba_21 e :=
  gap_iff check_1130839cb8ba_21 e
example : tests check_1130839cb8ba_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第十七条（节选）　开发林区旅游，应当符合林地保护利用规划要求，
规划方案核对
-/
def check_2e959ad86fb5_17 : Rule := ⟨.planning, "开发林区旅游，", "符合", "林地保护利用规划要求", []⟩
theorem rule_2e959ad86fb5_17 (e : Evidence) :
    review check_2e959ad86fb5_17 e = .unmet ↔ gap check_2e959ad86fb5_17 e :=
  gap_iff check_2e959ad86fb5_17 e
example : tests check_2e959ad86fb5_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十八条（节选）　档案馆以及机关、团体、企业事业单位和其他组织开展纸质、照片、录音、录像、实物等各类传统载体档案数字化工作，应当符合国家有关规定。
规定要求核对
-/
def check_c2fc4ef72123_38 : Rule := ⟨.provisions, "档案馆以及机关、团体、企业事业单位和其他组织开展纸质、照片、录音、录像、实物等各类传统载体档案数字化工作，", "符合", "国家有关规定", []⟩
theorem rule_c2fc4ef72123_38 (e : Evidence) :
    review check_c2fc4ef72123_38 e = .unmet ↔ gap check_c2fc4ef72123_38 e :=
  gap_iff check_c2fc4ef72123_38 e
example : tests check_c2fc4ef72123_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十一条（节选）　在林区内野外操作机械设备，必须遵守防火安全规定，
规定要求核对
-/
def check_d4537728a74d_31 : Rule := ⟨.provisions, "在林区内野外操作机械设备，", "遵守", "防火安全规定", []⟩
theorem rule_d4537728a74d_31 (e : Evidence) :
    review check_d4537728a74d_31 e = .unmet ↔ gap check_d4537728a74d_31 e :=
  gap_iff check_d4537728a74d_31 e
example : tests check_d4537728a74d_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第四十三条（节选）　盲人携带有识别标识的导盲犬出入公共场所和搭乘公共交通工具应当遵守国家有关规定，
规定要求核对
-/
def check_f2bf49c1e2d0_43 : Rule := ⟨.provisions, "盲人携带有识别标识的导盲犬出入公共场所和搭乘公共交通工具", "遵守", "国家有关规定", []⟩
theorem rule_f2bf49c1e2d0_43 (e : Evidence) :
    review check_f2bf49c1e2d0_43 e = .unmet ↔ gap check_f2bf49c1e2d0_43 e :=
  gap_iff check_f2bf49c1e2d0_43 e
example : tests check_f2bf49c1e2d0_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第七条（节选）　运输机场的规划、建设应当符合国家有关标准和规范，
规定要求核对
-/
def check_aeaff8dfa986_7 : Rule := ⟨.provisions, "运输机场的规划、建设", "符合", "国家有关标准和规范", []⟩
theorem rule_aeaff8dfa986_7 (e : Evidence) :
    review check_aeaff8dfa986_7 e = .unmet ↔ gap check_aeaff8dfa986_7 e :=
  gap_iff check_aeaff8dfa986_7 e
example : tests check_aeaff8dfa986_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第十一条（节选）　运输机场专业工程的设计应当符合国家有关标准，
标准规范核对
-/
def check_aeaff8dfa986_11 : Rule := ⟨.technical, "运输机场专业工程的设计", "符合", "国家有关标准", []⟩
theorem rule_aeaff8dfa986_11 (e : Evidence) :
    review check_aeaff8dfa986_11 e = .unmet ↔ gap check_aeaff8dfa986_11 e :=
  gap_iff check_aeaff8dfa986_11 e
example : tests check_aeaff8dfa986_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十五条（节选）　从事通用航空规划、建设、运营服务等活动的单位和个人，应当遵守法律、法规和相关标准规范的规定，
规定要求核对
-/
def check_aeaff8dfa986_25 : Rule := ⟨.provisions, "从事通用航空规划、建设、运营服务等活动的单位和个人，", "遵守", "法律、法规和相关标准规范的规定", []⟩
theorem rule_aeaff8dfa986_25 (e : Evidence) :
    review check_aeaff8dfa986_25 e = .unmet ↔ gap check_aeaff8dfa986_25 e :=
  gap_iff check_aeaff8dfa986_25 e
example : tests check_aeaff8dfa986_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第十九条（节选）　升放无人驾驶自由气球、系留气球的单位，应当遵守国家有关规定和市以上气象主管部门制定的技术规范，
标准规范核对
-/
def check_bedca01ab4e9_19 : Rule := ⟨.technical, "升放无人驾驶自由气球、系留气球的单位，", "遵守", "国家有关规定和市以上气象主管部门制定的技术规范", []⟩
theorem rule_bedca01ab4e9_19 (e : Evidence) :
    review check_bedca01ab4e9_19 e = .unmet ↔ gap check_bedca01ab4e9_19 e :=
  gap_iff check_bedca01ab4e9_19 e
example : tests check_bedca01ab4e9_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十一条（节选）　船舶、浮动设施在储存、装卸、运输危险货物时，应当遵守国家有关危险货物运输和管理的规定，
规定要求核对
-/
def check_9ab1719119f5_21 : Rule := ⟨.provisions, "船舶、浮动设施在储存、装卸、运输危险货物时，", "遵守", "国家有关危险货物运输和管理的规定", []⟩
theorem rule_9ab1719119f5_21 (e : Evidence) :
    review check_9ab1719119f5_21 e = .unmet ↔ gap check_9ab1719119f5_21 e :=
  gap_iff check_9ab1719119f5_21 e
example : tests check_9ab1719119f5_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十二条（节选）　排入城乡生活污水集中处理设施的水污染物，应当符合国家和本市规定的水污染物排放标准。
标准规范核对
-/
def check_a2ce1adef102_32 : Rule := ⟨.technical, "排入城乡生活污水集中处理设施的水污染物，", "符合", "国家和本市规定的水污染物排放标准", []⟩
theorem rule_a2ce1adef102_32 (e : Evidence) :
    review check_a2ce1adef102_32 e = .unmet ↔ gap check_a2ce1adef102_32 e :=
  gap_iff check_a2ce1adef102_32 e
example : tests check_a2ce1adef102_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十九条（节选）　在本市生产、销售、使用洗涤制品，其总磷酸盐含量应当符合国家环境标志产品技术要求。
标准规范核对
-/
def check_a2ce1adef102_49 : Rule := ⟨.technical, "在本市生产、销售、使用洗涤制品，其总磷酸盐含量", "符合", "国家环境标志产品技术要求", []⟩
theorem rule_a2ce1adef102_49 (e : Evidence) :
    review check_a2ce1adef102_49 e = .unmet ↔ gap check_a2ce1adef102_49 e :=
  gap_iff check_a2ce1adef102_49 e
example : tests check_a2ce1adef102_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第八条（节选）　开发、利用水资源，应当符合水资源规划和水污染防治规划，
规划方案核对
-/
def check_53a67d8c3adb_8 : Rule := ⟨.planning, "开发、利用水资源，", "符合", "水资源规划和水污染防治规划", []⟩
theorem rule_53a67d8c3adb_8 (e : Evidence) :
    review check_53a67d8c3adb_8 e = .unmet ↔ gap check_53a67d8c3adb_8 e :=
  gap_iff check_53a67d8c3adb_8 e
example : tests check_53a67d8c3adb_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第十三条（节选）　水路运输经营者运输危险货物，应当遵守国家有关规定，
规定要求核对
-/
def check_fe14586dbbc0_13 : Rule := ⟨.provisions, "水路运输经营者运输危险货物，", "遵守", "国家有关规定", []⟩
theorem rule_fe14586dbbc0_13 (e : Evidence) :
    review check_fe14586dbbc0_13 e = .unmet ↔ gap check_fe14586dbbc0_13 e :=
  gap_iff check_fe14586dbbc0_13 e
example : tests check_fe14586dbbc0_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第三条（节选）　河道管理应当坚持科学规划、严格保护、综合治理、合理利用的原则。
并列原则核对
-/
def check_d67616795869_3 : Rule := ⟨.principles, "河道管理", "坚持", "科学规划", ["严格保护", "综合治理", "合理利用"]⟩
theorem rule_d67616795869_3 (e : Evidence) :
    review check_d67616795869_3 e = .unmet ↔ gap check_d67616795869_3 e :=
  gap_iff check_d67616795869_3 e
example : tests check_d67616795869_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十四条（节选）　开展自然资源调查监测、国土空间规划、城乡建设、城市管理、水利、能源、矿产、交通、通信、林业、地质、资源开发、灾害防治、生态修复、不动产和其他领域的工程测量活动，应当执行国家有关的工程测量技术规范。
标准规范核对
-/
def check_df27ece25c7e_24 : Rule := ⟨.technical, "开展自然资源调查监测、国土空间规划、城乡建设、城市管理、水利、能源、矿产、交通、通信、林业、地质、资源开发、灾害防治、生态修复、不动产和其他领域的工程测量活动，", "执行", "国家有关的工程测量技术规范", []⟩
theorem rule_df27ece25c7e_24 (e : Evidence) :
    review check_df27ece25c7e_24 e = .unmet ↔ gap check_df27ece25c7e_24 e :=
  gap_iff check_df27ece25c7e_24 e
example : tests check_df27ece25c7e_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十九条（节选）　城市更新、既有建筑改造应当符合法律、法规和有关消防技术标准要求，
规定要求核对
-/
def check_e044c29a15fc_29 : Rule := ⟨.provisions, "城市更新、既有建筑改造", "符合", "法律、法规和有关消防技术标准要求", []⟩
theorem rule_e044c29a15fc_29 (e : Evidence) :
    review check_e044c29a15fc_29 e = .unmet ↔ gap check_e044c29a15fc_29 e :=
  gap_iff check_e044c29a15fc_29 e
example : tests check_e044c29a15fc_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第四十三条（节选）　轨道交通线路公共消防设施建设应当符合消防规划要求，
规划方案核对
-/
def check_e044c29a15fc_43 : Rule := ⟨.planning, "轨道交通线路公共消防设施建设", "符合", "消防规划要求", []⟩
theorem rule_e044c29a15fc_43 (e : Evidence) :
    review check_e044c29a15fc_43 e = .unmet ↔ gap check_e044c29a15fc_43 e :=
  gap_iff check_e044c29a15fc_43 e
example : tests check_e044c29a15fc_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十三条（节选）　政府专职消防队、单位专职消防队的建立应当符合国家和本市的有关规定，
规定要求核对
-/
def check_e044c29a15fc_53 : Rule := ⟨.provisions, "政府专职消防队、单位专职消防队的建立", "符合", "国家和本市的有关规定", []⟩
theorem rule_e044c29a15fc_53 (e : Evidence) :
    review check_e044c29a15fc_53 e = .unmet ↔ gap check_e044c29a15fc_53 e :=
  gap_iff check_e044c29a15fc_53 e
example : tests check_e044c29a15fc_53 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第五条（节选）　价格认定活动应当遵循依法、公正、科学、效率的原则。
并列原则核对
-/
def check_8bf2674a0b5d_5 : Rule := ⟨.principles, "价格认定活动", "遵循", "依法", ["公正", "科学", "效率"]⟩
theorem rule_8bf2674a0b5d_5 (e : Evidence) :
    review check_8bf2674a0b5d_5 e = .unmet ↔ gap check_8bf2674a0b5d_5 e :=
  gap_iff check_8bf2674a0b5d_5 e
example : tests check_8bf2674a0b5d_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第八条（节选）　设立、改建、扩建液化气储配站或瓶装供应站（点），应当符合全市液化气行业发展规划，
规划方案核对
-/
def check_cd55c1200222_8 : Rule := ⟨.planning, "设立、改建、扩建液化气储配站或瓶装供应站（点），", "符合", "全市液化气行业发展规划", []⟩
theorem rule_cd55c1200222_8 (e : Evidence) :
    review check_cd55c1200222_8 e = .unmet ↔ gap check_cd55c1200222_8 e :=
  gap_iff check_cd55c1200222_8 e
example : tests check_cd55c1200222_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第五条（节选）　港口规划应当符合城乡总体规划，
规划方案核对
-/
def check_cc0e1a55e400_5 : Rule := ⟨.planning, "港口规划", "符合", "城乡总体规划", []⟩
theorem rule_cc0e1a55e400_5 (e : Evidence) :
    review check_cc0e1a55e400_5 e = .unmet ↔ gap check_cc0e1a55e400_5 e :=
  gap_iff check_cc0e1a55e400_5 e
example : tests check_cc0e1a55e400_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第二十九条（节选）　利用湿地资源应当符合湿地保护规划，
规划方案核对
-/
def check_9640681e89ec_29 : Rule := ⟨.planning, "利用湿地资源", "符合", "湿地保护规划", []⟩
theorem rule_9640681e89ec_29 (e : Evidence) :
    review check_9640681e89ec_29 e = .unmet ↔ gap check_9640681e89ec_29 e :=
  gap_iff check_9640681e89ec_29 e
example : tests check_9640681e89ec_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十四条（节选）　收集、贮存、利用和处置电子废弃物，应当符合有关电子废弃物污染防治的技术规范及标准。
标准规范核对
-/
def check_35b3ceb95a12_54 : Rule := ⟨.technical, "收集、贮存、利用和处置电子废弃物，", "符合", "有关电子废弃物污染防治的技术规范及标准", []⟩
theorem rule_35b3ceb95a12_54 (e : Evidence) :
    review check_35b3ceb95a12_54 e = .unmet ↔ gap check_35b3ceb95a12_54 e :=
  gap_iff check_35b3ceb95a12_54 e
example : tests check_35b3ceb95a12_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六十条（节选）　排放噪声、产生振动，应当符合噪声排放标准以及相关的环境振动控制标准和有关法律、法规、规章的要求。
规定要求核对
-/
def check_35b3ceb95a12_60 : Rule := ⟨.provisions, "排放噪声、产生振动，", "符合", "噪声排放标准以及相关的环境振动控制标准和有关法律、法规、规章的要求", []⟩
theorem rule_35b3ceb95a12_60 (e : Evidence) :
    review check_35b3ceb95a12_60 e = .unmet ↔ gap check_35b3ceb95a12_60 e :=
  gap_iff check_35b3ceb95a12_60 e
example : tests check_35b3ceb95a12_60 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第三条（节选）　知识产权保护和促进应当遵循激励创造、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_cadb0a146849_3 : Rule := ⟨.principles, "知识产权保护和促进", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_cadb0a146849_3 (e : Evidence) :
    review check_cadb0a146849_3 e = .unmet ↔ gap check_cadb0a146849_3 e :=
  gap_iff check_cadb0a146849_3 e
example : tests check_cadb0a146849_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第三条（节选）　矿产资源勘查、开采和保护应当坚持统一规划、合理布局、生态优先、绿色发展、有序开发、节约利用的原则。
并列原则核对
-/
def check_6a8481b08d26_3 : Rule := ⟨.principles, "矿产资源勘查、开采和保护", "坚持", "统一规划", ["合理布局", "生态优先", "绿色发展", "有序开发", "节约利用"]⟩
theorem rule_6a8481b08d26_3 (e : Evidence) :
    review check_6a8481b08d26_3 e = .unmet ↔ gap check_6a8481b08d26_3 e :=
  gap_iff check_6a8481b08d26_3 e
example : tests check_6a8481b08d26_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第六条（节选）　矿产资源规划应当符合本行政区域国民经济和社会发展规划，
规划方案核对
-/
def check_6a8481b08d26_6 : Rule := ⟨.planning, "矿产资源规划", "符合", "本行政区域国民经济和社会发展规划", []⟩
theorem rule_6a8481b08d26_6 (e : Evidence) :
    review check_6a8481b08d26_6 e = .unmet ↔ gap check_6a8481b08d26_6 e :=
  gap_iff check_6a8481b08d26_6 e
example : tests check_6a8481b08d26_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第三条（节选）　社会保障卡一卡通的服务管理应当遵循统筹推进、便民高效、开放融合、安全可控的原则。
并列原则核对
-/
def check_c0ee4c4494de_3 : Rule := ⟨.principles, "社会保障卡一卡通的服务管理", "遵循", "统筹推进", ["便民高效", "开放融合", "安全可控"]⟩
theorem rule_c0ee4c4494de_3 (e : Evidence) :
    review check_c0ee4c4494de_3 e = .unmet ↔ gap check_c0ee4c4494de_3 e :=
  gap_iff check_c0ee4c4494de_3 e
example : tests check_c0ee4c4494de_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十八条（节选）　信用服务机构应用社会信用信息、提供信用产品，应当遵循客观、公正和审慎的原则，
并列原则核对
-/
def check_380fb232551f_48 : Rule := ⟨.principles, "信用服务机构应用社会信用信息、提供信用产品，", "遵循", "客观", ["公正和审慎"]⟩
theorem rule_380fb232551f_48 (e : Evidence) :
    review check_380fb232551f_48 e = .unmet ↔ gap check_380fb232551f_48 e :=
  gap_iff check_380fb232551f_48 e
example : tests check_380fb232551f_48 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十九条（节选）　市场信用服务机构从事信用咨询、信用风险控制等征信、评级业务以外的其他经营活动，应当遵守国家有关规定，
规定要求核对
-/
def check_380fb232551f_49 : Rule := ⟨.provisions, "市场信用服务机构从事信用咨询、信用风险控制等征信、评级业务以外的其他经营活动，", "遵守", "国家有关规定", []⟩
theorem rule_380fb232551f_49 (e : Evidence) :
    review check_380fb232551f_49 e = .unmet ↔ gap check_380fb232551f_49 e :=
  gap_iff check_380fb232551f_49 e
example : tests check_380fb232551f_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第四十一条（节选）　强制隔离戒毒场所的建设，应当符合国家有关建设规范，
标准规范核对
-/
def check_ed1e06f43f4a_41 : Rule := ⟨.technical, "强制隔离戒毒场所的建设，", "符合", "国家有关建设规范", []⟩
theorem rule_ed1e06f43f4a_41 (e : Evidence) :
    review check_ed1e06f43f4a_41 e = .unmet ↔ gap check_ed1e06f43f4a_41 e :=
  gap_iff check_ed1e06f43f4a_41 e
example : tests check_ed1e06f43f4a_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第三条（节选）　红色资源保护传承，应当坚持尊重历史、科学认定、依法保护、合理利用、永续传承的原则，
并列原则核对
-/
def check_460a103c8bc2_3 : Rule := ⟨.principles, "红色资源保护传承，", "坚持", "尊重历史", ["科学认定", "依法保护", "合理利用", "永续传承"]⟩
theorem rule_460a103c8bc2_3 (e : Evidence) :
    review check_460a103c8bc2_3 e = .unmet ↔ gap check_460a103c8bc2_3 e :=
  gap_iff check_460a103c8bc2_3 e
example : tests check_460a103c8bc2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十六条（节选）　新建、改建和扩建道路、公共建筑、公共交通设施、建筑物、居住区等，应当符合国家和地方无障碍设施工程建设标准。
标准规范核对
-/
def check_829fc067c267_56 : Rule := ⟨.technical, "新建、改建和扩建道路、公共建筑、公共交通设施、建筑物、居住区等，", "符合", "国家和地方无障碍设施工程建设标准", []⟩
theorem rule_829fc067c267_56 (e : Evidence) :
    review check_829fc067c267_56 e = .unmet ↔ gap check_829fc067c267_56 e :=
  gap_iff check_829fc067c267_56 e
example : tests check_829fc067c267_56 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十条（节选）　新建、改建、扩建航道应当符合航道规划。
规划方案核对
-/
def check_01b1d183b832_10 : Rule := ⟨.planning, "新建、改建、扩建航道", "符合", "航道规划", []⟩
theorem rule_01b1d183b832_10 (e : Evidence) :
    review check_01b1d183b832_10 e = .unmet ↔ gap check_01b1d183b832_10 e :=
  gap_iff check_01b1d183b832_10 e
example : tests check_01b1d183b832_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十五条（节选）　船舶尾气排放应当符合国家和本市有关规定。
规定要求核对
-/
def check_f2ca92bce3e8_15 : Rule := ⟨.provisions, "船舶尾气排放", "符合", "国家和本市有关规定", []⟩
theorem rule_f2ca92bce3e8_15 (e : Evidence) :
    review check_f2ca92bce3e8_15 e = .unmet ↔ gap check_f2ca92bce3e8_15 e :=
  gap_iff check_f2ca92bce3e8_15 e
example : tests check_f2ca92bce3e8_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第八条（节选）　建设和应用计算机信息系统必须符合国家规定的标准。
标准规范核对
-/
def check_8424cf1e4166_8 : Rule := ⟨.technical, "建设和应用计算机信息系统", "符合", "国家规定的标准", []⟩
theorem rule_8424cf1e4166_8 (e : Evidence) :
    review check_8424cf1e4166_8 e = .unmet ↔ gap check_8424cf1e4166_8 e :=
  gap_iff check_8424cf1e4166_8 e
example : tests check_8424cf1e4166_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十三条（节选）　经营、服务所使用的计量器具，应当符合国家和市有关规定。
规定要求核对
-/
def check_450c84cac489_23 : Rule := ⟨.provisions, "经营、服务所使用的计量器具，", "符合", "国家和市有关规定", []⟩
theorem rule_450c84cac489_23 (e : Evidence) :
    review check_450c84cac489_23 e = .unmet ↔ gap check_450c84cac489_23 e :=
  gap_iff check_450c84cac489_23 e
example : tests check_450c84cac489_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第三条（节选）　本市轨道交通应当遵循安全、便捷、高效、绿色、经济的原则。
并列原则核对
-/
def check_ffbbccced29c_3 : Rule := ⟨.principles, "本市轨道交通", "遵循", "安全", ["便捷", "高效", "绿色", "经济"]⟩
theorem rule_ffbbccced29c_3 (e : Evidence) :
    review check_ffbbccced29c_3 e = .unmet ↔ gap check_ffbbccced29c_3 e :=
  gap_iff check_ffbbccced29c_3 e
example : tests check_ffbbccced29c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十二条（节选）　新建、改建、扩建轨道交通工程，应当遵守有关法律、法规规定，
规定要求核对
-/
def check_ffbbccced29c_12 : Rule := ⟨.provisions, "新建、改建、扩建轨道交通工程，", "遵守", "有关法律、法规规定", []⟩
theorem rule_ffbbccced29c_12 (e : Evidence) :
    review check_ffbbccced29c_12 e = .unmet ↔ gap check_ffbbccced29c_12 e :=
  gap_iff check_ffbbccced29c_12 e
example : tests check_ffbbccced29c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十六条（节选）　综合开发应当符合国家和本市有关规定，
规定要求核对
-/
def check_ffbbccced29c_26 : Rule := ⟨.provisions, "综合开发", "符合", "国家和本市有关规定", []⟩
theorem rule_ffbbccced29c_26 (e : Evidence) :
    review check_ffbbccced29c_26 e = .unmet ↔ gap check_ffbbccced29c_26 e :=
  gap_iff check_ffbbccced29c_26 e
example : tests check_ffbbccced29c_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三条（节选）　道路交通安全工作应当遵循依法管理、方便公众的原则，
并列原则核对
-/
def check_01e10a361e8c_3 : Rule := ⟨.principles, "道路交通安全工作", "遵循", "依法管理", ["方便公众"]⟩
theorem rule_01e10a361e8c_3 (e : Evidence) :
    review check_01e10a361e8c_3 e = .unmet ↔ gap check_01e10a361e8c_3 e :=
  gap_iff check_01e10a361e8c_3 e
example : tests check_01e10a361e8c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三条（节选）　道路运输管理应当遵循合法、公开、公平、公正、高效、便民的原则，
并列原则核对
-/
def check_054a00526d21_3 : Rule := ⟨.principles, "道路运输管理", "遵循", "合法", ["公开", "公平", "公正", "高效", "便民"]⟩
theorem rule_054a00526d21_3 (e : Evidence) :
    review check_054a00526d21_3 e = .unmet ↔ gap check_054a00526d21_3 e :=
  gap_iff check_054a00526d21_3 e
example : tests check_054a00526d21_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第九条（节选）　加班客车应当符合班车客运管理规定。
规定要求核对
-/
def check_054a00526d21_9 : Rule := ⟨.provisions, "加班客车", "符合", "班车客运管理规定", []⟩
theorem rule_054a00526d21_9 (e : Evidence) :
    review check_054a00526d21_9 e = .unmet ↔ gap check_054a00526d21_9 e :=
  gap_iff check_054a00526d21_9 e
example : tests check_054a00526d21_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三十二条（节选）　从事网络平台道路货物运输经营，应当遵守国家有关规定。
规定要求核对
-/
def check_054a00526d21_32 : Rule := ⟨.provisions, "从事网络平台道路货物运输经营，", "遵守", "国家有关规定", []⟩
theorem rule_054a00526d21_32 (e : Evidence) :
    review check_054a00526d21_32 e = .unmet ↔ gap check_054a00526d21_32 e :=
  gap_iff check_054a00526d21_32 e
example : tests check_054a00526d21_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十一条（节选）　经营快递业务的企业提供快递服务，应当遵循快递服务国家标准。
标准规范核对
-/
def check_579a902cfc87_41 : Rule := ⟨.technical, "经营快递业务的企业提供快递服务，", "遵循", "快递服务国家标准", []⟩
theorem rule_579a902cfc87_41 (e : Evidence) :
    review check_579a902cfc87_41 e = .unmet ↔ gap check_579a902cfc87_41 e :=
  gap_iff check_579a902cfc87_41 e
example : tests check_579a902cfc87_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第四条（节选）　集体协商和订立、履行集体合同应当遵循合法、公平、公开、公正、诚信的原则。
并列原则核对
-/
def check_eb6d09f35f2d_4 : Rule := ⟨.principles, "集体协商和订立、履行集体合同", "遵循", "合法", ["公平", "公开", "公正", "诚信"]⟩
theorem rule_eb6d09f35f2d_4 (e : Evidence) :
    review check_eb6d09f35f2d_4 e = .unmet ↔ gap check_eb6d09f35f2d_4 e :=
  gap_iff check_eb6d09f35f2d_4 e
example : tests check_eb6d09f35f2d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十六条（节选）　风景名胜区规划的编制，应当符合国务院《风景名胜区条例》的规定。
规定要求核对
-/
def check_582f013a7e63_16 : Rule := ⟨.provisions, "风景名胜区规划的编制，", "符合", "国务院《风景名胜区条例》的规定", []⟩
theorem rule_582f013a7e63_16 (e : Evidence) :
    review check_582f013a7e63_16 e = .unmet ↔ gap check_582f013a7e63_16 e :=
  gap_iff check_582f013a7e63_16 e
example : tests check_582f013a7e63_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十九条（节选）　其管理和使用，应当遵守国家有关规定。
规定要求核对
-/
def check_582f013a7e63_39 : Rule := ⟨.provisions, "其管理和使用，", "遵守", "国家有关规定", []⟩
theorem rule_582f013a7e63_39 (e : Evidence) :
    review check_582f013a7e63_39 e = .unmet ↔ gap check_582f013a7e63_39 e :=
  gap_iff check_582f013a7e63_39 e
example : tests check_582f013a7e63_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第四条（节选）　食品小作坊和食品摊贩应当执行食品安全追溯的有关规定，
规定要求核对
-/
def check_979be1d2888f_4 : Rule := ⟨.provisions, "食品小作坊和食品摊贩", "执行", "食品安全追溯的有关规定", []⟩
theorem rule_979be1d2888f_4 (e : Evidence) :
    review check_979be1d2888f_4 e = .unmet ↔ gap check_979be1d2888f_4 e :=
  gap_iff check_979be1d2888f_4 e
example : tests check_979be1d2888f_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第三条（节选）　重庆火锅产业发展应当坚持政府引导、市场主导、传承创新、开放融合、绿色健康的原则。
并列原则核对
-/
def check_e17ec1af8ed5_3 : Rule := ⟨.principles, "重庆火锅产业发展", "坚持", "政府引导", ["市场主导", "传承创新", "开放融合", "绿色健康"]⟩
theorem rule_e17ec1af8ed5_3 (e : Evidence) :
    review check_e17ec1af8ed5_3 e = .unmet ↔ gap check_e17ec1af8ed5_3 e :=
  gap_iff check_e17ec1af8ed5_3 e
example : tests check_e17ec1af8ed5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
