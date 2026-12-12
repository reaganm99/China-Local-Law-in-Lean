import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第十二条（节选）　在水系保护范围内进行建设活动，应当符合水系保护规划。
规划方案核对
-/
def check_235a1e614333_12 : Rule := ⟨.planning, "在水系保护范围内进行建设活动，", "符合", "水系保护规划", []⟩
theorem rule_235a1e614333_12 (e : Evidence) :
    review check_235a1e614333_12 e = .unmet ↔ gap check_235a1e614333_12 e :=
  gap_iff check_235a1e614333_12 e
example : tests check_235a1e614333_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十一条（节选）　编制全域旅游发展规划，应当遵循严格保护、整体布局、优化利用的原则，
并列原则核对
-/
def check_f15b0f499e32_11 : Rule := ⟨.principles, "编制全域旅游发展规划，", "遵循", "严格保护", ["整体布局", "优化利用"]⟩
theorem rule_f15b0f499e32_11 (e : Evidence) :
    review check_f15b0f499e32_11 e = .unmet ↔ gap check_f15b0f499e32_11 e :=
  gap_iff check_f15b0f499e32_11 e
example : tests check_f15b0f499e32_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第十五条（节选）　古村落保护范围内的土地利用和各项建设，应当符合古村落保护专项规划要求。
规划方案核对
-/
def check_726544264685_15 : Rule := ⟨.planning, "古村落保护范围内的土地利用和各项建设，", "符合", "古村落保护专项规划要求", []⟩
theorem rule_726544264685_15 (e : Evidence) :
    review check_726544264685_15 e = .unmet ↔ gap check_726544264685_15 e :=
  gap_iff check_726544264685_15 e
example : tests check_726544264685_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_e7117aa80d4e_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_e7117aa80d4e_3 (e : Evidence) :
    review check_e7117aa80d4e_3 e = .unmet ↔ gap check_e7117aa80d4e_3 e :=
  gap_iff check_e7117aa80d4e_3 e
example : tests check_e7117aa80d4e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第二十三条（节选）　各项建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_e7117aa80d4e_23 : Rule := ⟨.planning, "各项建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_e7117aa80d4e_23 (e : Evidence) :
    review check_e7117aa80d4e_23 e = .unmet ↔ gap check_e7117aa80d4e_23 e :=
  gap_iff check_e7117aa80d4e_23 e
example : tests check_e7117aa80d4e_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第十一条（节选）　城市公共供水工程使用的设备、管材和器具，应当符合国家标准和行业标准。
标准规范核对
-/
def check_5dca7e863091_11 : Rule := ⟨.technical, "城市公共供水工程使用的设备、管材和器具，", "符合", "国家标准和行业标准", []⟩
theorem rule_5dca7e863091_11 (e : Evidence) :
    review check_5dca7e863091_11 e = .unmet ↔ gap check_5dca7e863091_11 e :=
  gap_iff check_5dca7e863091_11 e
example : tests check_5dca7e863091_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三十五条（节选）　二次供水设施的设计应当符合国家生活饮用水卫生标准和工程技术规程的要求。
规定要求核对
-/
def check_5dca7e863091_35 : Rule := ⟨.provisions, "二次供水设施的设计", "符合", "国家生活饮用水卫生标准和工程技术规程的要求", []⟩
theorem rule_5dca7e863091_35 (e : Evidence) :
    review check_5dca7e863091_35 e = .unmet ↔ gap check_5dca7e863091_35 e :=
  gap_iff check_5dca7e863091_35 e
example : tests check_5dca7e863091_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二十八条（节选）　建筑物、构筑物外表面采用玻璃幕墙等建筑材料，应当符合国家有关规定，
规定要求核对
-/
def check_4cba56d63f79_28 : Rule := ⟨.provisions, "建筑物、构筑物外表面采用玻璃幕墙等建筑材料，", "符合", "国家有关规定", []⟩
theorem rule_4cba56d63f79_28 (e : Evidence) :
    review check_4cba56d63f79_28 e = .unmet ↔ gap check_4cba56d63f79_28 e :=
  gap_iff check_4cba56d63f79_28 e
example : tests check_4cba56d63f79_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十三条（节选）　运输垃圾、渣土、砂石、土方、灰浆等流体、散装货物的车辆应当符合本市环保要求，
规定要求核对
-/
def check_bd5b83cfad63_43 : Rule := ⟨.provisions, "运输垃圾、渣土、砂石、土方、灰浆等流体、散装货物的车辆", "符合", "本市环保要求", []⟩
theorem rule_bd5b83cfad63_43 (e : Evidence) :
    review check_bd5b83cfad63_43 e = .unmet ↔ gap check_bd5b83cfad63_43 e :=
  gap_iff check_bd5b83cfad63_43 e
example : tests check_bd5b83cfad63_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十七条（节选）　建设生活垃圾等废弃物处理设施，应当符合环境保护的要求和技术标准。
标准规范核对
-/
def check_bd5b83cfad63_47 : Rule := ⟨.technical, "建设生活垃圾等废弃物处理设施，", "符合", "环境保护的要求和技术标准", []⟩
theorem rule_bd5b83cfad63_47 (e : Evidence) :
    review check_bd5b83cfad63_47 e = .unmet ↔ gap check_bd5b83cfad63_47 e :=
  gap_iff check_bd5b83cfad63_47 e
example : tests check_bd5b83cfad63_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第二十条（节选）　建筑垃圾综合利用产品，应当符合国家标准、行业标准。
标准规范核对
-/
def check_d62f32ccbf35_20 : Rule := ⟨.technical, "建筑垃圾综合利用产品，", "符合", "国家标准、行业标准", []⟩
theorem rule_d62f32ccbf35_20 (e : Evidence) :
    review check_d62f32ccbf35_20 e = .unmet ↔ gap check_d62f32ccbf35_20 e :=
  gap_iff check_d62f32ccbf35_20 e
example : tests check_d62f32ccbf35_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第四条（节选）　自然保护区的保护与管理，应当坚持全面规划、严格保护、科学管理、合理利用的原则。
并列原则核对
-/
def check_debea8418514_4 : Rule := ⟨.principles, "自然保护区的保护与管理，", "坚持", "全面规划", ["严格保护", "科学管理", "合理利用"]⟩
theorem rule_debea8418514_4 (e : Evidence) :
    review check_debea8418514_4 e = .unmet ↔ gap check_debea8418514_4 e :=
  gap_iff check_debea8418514_4 e
example : tests check_debea8418514_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十二条（节选）　进入自然保护区的外国人，应当遵守有关自然保护区的法律、法规和规定，
规定要求核对
-/
def check_debea8418514_12 : Rule := ⟨.provisions, "进入自然保护区的外国人，", "遵守", "有关自然保护区的法律、法规和规定", []⟩
theorem rule_debea8418514_12 (e : Evidence) :
    review check_debea8418514_12 e = .unmet ↔ gap check_debea8418514_12 e :=
  gap_iff check_debea8418514_12 e
example : tests check_debea8418514_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第十条（节选）　机动车停车场建设，应当符合国家的设置标准和设计规范，
标准规范核对
-/
def check_a19eb95e29a2_10 : Rule := ⟨.technical, "机动车停车场建设，", "符合", "国家的设置标准和设计规范", []⟩
theorem rule_a19eb95e29a2_10 (e : Evidence) :
    review check_a19eb95e29a2_10 e = .unmet ↔ gap check_a19eb95e29a2_10 e :=
  gap_iff check_a19eb95e29a2_10 e
example : tests check_a19eb95e29a2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第十四条（节选）　临时停车场设置应当符合道路交通安全要求和相关技术规范。
标准规范核对
-/
def check_a19eb95e29a2_14 : Rule := ⟨.technical, "临时停车场设置", "符合", "道路交通安全要求和相关技术规范", []⟩
theorem rule_a19eb95e29a2_14 (e : Evidence) :
    review check_a19eb95e29a2_14 e = .unmet ↔ gap check_a19eb95e29a2_14 e :=
  gap_iff check_a19eb95e29a2_14 e
example : tests check_a19eb95e29a2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第八条（节选）　编制村庄规划应当符合国民经济和社会发展规划、乡（镇）总体规划，
规划方案核对
-/
def check_b75d8a82e50c_8 : Rule := ⟨.planning, "编制村庄规划", "符合", "国民经济和社会发展规划、乡（镇）总体规划", []⟩
theorem rule_b75d8a82e50c_8 (e : Evidence) :
    review check_b75d8a82e50c_8 e = .unmet ↔ gap check_b75d8a82e50c_8 e :=
  gap_iff check_b75d8a82e50c_8 e
example : tests check_b75d8a82e50c_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第七条（节选）　编制海绵城市专项规划应当遵循各级国土空间总体规划，
规划方案核对
-/
def check_f4b7430b8971_7 : Rule := ⟨.planning, "编制海绵城市专项规划", "遵循", "各级国土空间总体规划", []⟩
theorem rule_f4b7430b8971_7 (e : Evidence) :
    review check_f4b7430b8971_7 e = .unmet ↔ gap check_f4b7430b8971_7 e :=
  gap_iff check_f4b7430b8971_7 e
example : tests check_f4b7430b8971_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十六条（节选）　食品生产经营应当符合食品安全标准，
标准规范核对
-/
def check_89b5bd1e1f8d_16 : Rule := ⟨.technical, "食品生产经营", "符合", "食品安全标准", []⟩
theorem rule_89b5bd1e1f8d_16 (e : Evidence) :
    review check_89b5bd1e1f8d_16 e = .unmet ↔ gap check_89b5bd1e1f8d_16 e :=
  gap_iff check_89b5bd1e1f8d_16 e
example : tests check_89b5bd1e1f8d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第八条（节选）　物业服务区域划分应当符合法律、法规的规定。
规定要求核对
-/
def check_6ce3c5d2fad8_8 : Rule := ⟨.provisions, "物业服务区域划分", "符合", "法律、法规的规定", []⟩
theorem rule_6ce3c5d2fad8_8 (e : Evidence) :
    review check_6ce3c5d2fad8_8 e = .unmet ↔ gap check_6ce3c5d2fad8_8 e :=
  gap_iff check_6ce3c5d2fad8_8 e
example : tests check_6ce3c5d2fad8_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十三条（节选）　住宅物业服务区域内的通信、消防、电梯、安全防范、环卫、邮政等附属设施设备的配置应当符合国家技术标准和专业技术规范。
标准规范核对
-/
def check_6ce3c5d2fad8_13 : Rule := ⟨.technical, "住宅物业服务区域内的通信、消防、电梯、安全防范、环卫、邮政等附属设施设备的配置", "符合", "国家技术标准和专业技术规范", []⟩
theorem rule_6ce3c5d2fad8_13 (e : Evidence) :
    review check_6ce3c5d2fad8_13 e = .unmet ↔ gap check_6ce3c5d2fad8_13 e :=
  gap_iff check_6ce3c5d2fad8_13 e
example : tests check_6ce3c5d2fad8_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十六条（节选）　绿化工程建设应当符合国家有关标准和规范。
规定要求核对
-/
def check_e4e2300e5ea0_16 : Rule := ⟨.provisions, "绿化工程建设", "符合", "国家有关标准和规范", []⟩
theorem rule_e4e2300e5ea0_16 (e : Evidence) :
    review check_e4e2300e5ea0_16 e = .unmet ↔ gap check_e4e2300e5ea0_16 e :=
  gap_iff check_e4e2300e5ea0_16 e
example : tests check_e4e2300e5ea0_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
