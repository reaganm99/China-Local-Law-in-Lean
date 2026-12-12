import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四条（节选）　停车场的建设和管理应当遵循统筹规划、合理布局、规范管理、方便使用的原则。
并列原则核对
-/
def check_ba7e7447f6be_4 : Rule := ⟨.principles, "停车场的建设和管理", "遵循", "统筹规划", ["合理布局", "规范管理", "方便使用"]⟩
theorem rule_ba7e7447f6be_4 (e : Evidence) :
    review check_ba7e7447f6be_4 e = .unmet ↔ gap check_ba7e7447f6be_4 e :=
  gap_iff check_ba7e7447f6be_4 e
example : tests check_ba7e7447f6be_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第十三条（节选）　停车场建设应当符合停车场专项规划要求，
规划方案核对
-/
def check_ba7e7447f6be_13 : Rule := ⟨.planning, "停车场建设", "符合", "停车场专项规划要求", []⟩
theorem rule_ba7e7447f6be_13 (e : Evidence) :
    review check_ba7e7447f6be_13 e = .unmet ↔ gap check_ba7e7447f6be_13 e :=
  gap_iff check_ba7e7447f6be_13 e
example : tests check_ba7e7447f6be_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第二十二条（节选）　建设新能源车辆充电设施，应当符合国家和自治区有关安全保障规定。
规定要求核对
-/
def check_ba7e7447f6be_22 : Rule := ⟨.provisions, "建设新能源车辆充电设施，", "符合", "国家和自治区有关安全保障规定", []⟩
theorem rule_ba7e7447f6be_22 (e : Evidence) :
    review check_ba7e7447f6be_22 e = .unmet ↔ gap check_ba7e7447f6be_22 e :=
  gap_iff check_ba7e7447f6be_22 e
example : tests check_ba7e7447f6be_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第八条（节选）　新建、改建和扩建的农贸市场，应当符合农贸市场专项规划和建设标准。
标准规范核对
-/
def check_70c63090629f_8 : Rule := ⟨.technical, "新建、改建和扩建的农贸市场，", "符合", "农贸市场专项规划和建设标准", []⟩
theorem rule_70c63090629f_8 (e : Evidence) :
    review check_70c63090629f_8 e = .unmet ↔ gap check_70c63090629f_8 e :=
  gap_iff check_70c63090629f_8 e
example : tests check_70c63090629f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第四条（节选）　历史文化街区和历史建筑的保护，应当遵循科学规划、有效保护、规范管理、合理利用的原则。
并列原则核对
-/
def check_cea88217bc4f_4 : Rule := ⟨.principles, "历史文化街区和历史建筑的保护，", "遵循", "科学规划", ["有效保护", "规范管理", "合理利用"]⟩
theorem rule_cea88217bc4f_4 (e : Evidence) :
    review check_cea88217bc4f_4 e = .unmet ↔ gap check_cea88217bc4f_4 e :=
  gap_iff check_cea88217bc4f_4 e
example : tests check_cea88217bc4f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第十九条（节选）　在历史文化街区保护范围内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_cea88217bc4f_19 : Rule := ⟨.planning, "在历史文化街区保护范围内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_cea88217bc4f_19 (e : Evidence) :
    review check_cea88217bc4f_19 e = .unmet ↔ gap check_cea88217bc4f_19 e :=
  gap_iff check_cea88217bc4f_19 e
example : tests check_cea88217bc4f_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第四十条（节选）　历史建筑的合理利用应当符合保护规划的要求，
规划方案核对
-/
def check_cea88217bc4f_40 : Rule := ⟨.planning, "历史建筑的合理利用", "符合", "保护规划的要求", []⟩
theorem rule_cea88217bc4f_40 (e : Evidence) :
    review check_cea88217bc4f_40 e = .unmet ↔ gap check_cea88217bc4f_40 e :=
  gap_iff check_cea88217bc4f_40 e
example : tests check_cea88217bc4f_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第四条（节选）　地下管线管理工作应当遵循统一规划、统筹建设、综合管理、共享信息、保障安全的原则。
并列原则核对
-/
def check_aff1c7d77bbf_4 : Rule := ⟨.principles, "地下管线管理工作", "遵循", "统一规划", ["统筹建设", "综合管理", "共享信息", "保障安全"]⟩
theorem rule_aff1c7d77bbf_4 (e : Evidence) :
    review check_aff1c7d77bbf_4 e = .unmet ↔ gap check_aff1c7d77bbf_4 e :=
  gap_iff check_aff1c7d77bbf_4 e
example : tests check_aff1c7d77bbf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第八条（节选）　城市绿化规划应当符合国家和自治区有关城市绿化规划设计规范的要求，
规定要求核对
-/
def check_0905b5692c5c_8 : Rule := ⟨.provisions, "城市绿化规划", "符合", "国家和自治区有关城市绿化规划设计规范的要求", []⟩
theorem rule_0905b5692c5c_8 (e : Evidence) :
    review check_0905b5692c5c_8 e = .unmet ↔ gap check_0905b5692c5c_8 e :=
  gap_iff check_0905b5692c5c_8 e
example : tests check_0905b5692c5c_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第三条（节选）　碳酸钙产业发展应当遵循市场主导、政府引导、产业协同、创新驱动、绿色发展的原则，
并列原则核对
-/
def check_611785c54e3e_3 : Rule := ⟨.principles, "碳酸钙产业发展", "遵循", "市场主导", ["政府引导", "产业协同", "创新驱动", "绿色发展"]⟩
theorem rule_611785c54e3e_3 (e : Evidence) :
    review check_611785c54e3e_3 e = .unmet ↔ gap check_611785c54e3e_3 e :=
  gap_iff check_611785c54e3e_3 e
example : tests check_611785c54e3e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第三条（节选）　古镇保护应当遵循科学规划、保护优先、统一管理、合理利用的原则。
并列原则核对
-/
def check_ce885d2d1320_3 : Rule := ⟨.principles, "古镇保护", "遵循", "科学规划", ["保护优先", "统一管理", "合理利用"]⟩
theorem rule_ce885d2d1320_3 (e : Evidence) :
    review check_ce885d2d1320_3 e = .unmet ↔ gap check_ce885d2d1320_3 e :=
  gap_iff check_ce885d2d1320_3 e
example : tests check_ce885d2d1320_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第十四条（节选）　古镇保护范围内的电力、消防、通讯、防洪、供排水、有线电视等设施建设，应当符合保护规划和保护详细规划的要求。
规划方案核对
-/
def check_ce885d2d1320_14 : Rule := ⟨.planning, "古镇保护范围内的电力、消防、通讯、防洪、供排水、有线电视等设施建设，", "符合", "保护规划和保护详细规划的要求", []⟩
theorem rule_ce885d2d1320_14 (e : Evidence) :
    review check_ce885d2d1320_14 e = .unmet ↔ gap check_ce885d2d1320_14 e :=
  gap_iff check_ce885d2d1320_14 e
example : tests check_ce885d2d1320_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二十三条（节选）　古镇保护范围内的船舶、排筏、皮筏艇等水上载人工具，应当符合安全技术规范，
标准规范核对
-/
def check_ce885d2d1320_23 : Rule := ⟨.technical, "古镇保护范围内的船舶、排筏、皮筏艇等水上载人工具，", "符合", "安全技术规范", []⟩
theorem rule_ce885d2d1320_23 (e : Evidence) :
    review check_ce885d2d1320_23 e = .unmet ↔ gap check_ce885d2d1320_23 e :=
  gap_iff check_ce885d2d1320_23 e
example : tests check_ce885d2d1320_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十二条（节选）　在二级保护区、准保护区内进行旅游开发，应当遵守有关环境和资源保护等法律、法规的规定，
规定要求核对
-/
def check_9547c38a30c2_12 : Rule := ⟨.provisions, "在二级保护区、准保护区内进行旅游开发，", "遵守", "有关环境和资源保护等法律、法规的规定", []⟩
theorem rule_9547c38a30c2_12 (e : Evidence) :
    review check_9547c38a30c2_12 e = .unmet ↔ gap check_9547c38a30c2_12 e :=
  gap_iff check_9547c38a30c2_12 e
example : tests check_9547c38a30c2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十五条（节选）　龟石水库饮用水水源保护区和准保护区的水质应当符合国家、自治区规定的水质标准。
标准规范核对
-/
def check_9547c38a30c2_15 : Rule := ⟨.technical, "龟石水库饮用水水源保护区和准保护区的水质", "符合", "国家、自治区规定的水质标准", []⟩
theorem rule_9547c38a30c2_15 (e : Evidence) :
    review check_9547c38a30c2_15 e = .unmet ↔ gap check_9547c38a30c2_15 e :=
  gap_iff check_9547c38a30c2_15 e
example : tests check_9547c38a30c2_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
