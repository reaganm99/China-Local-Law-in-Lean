import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第十八条（节选）　三星村遗址保护区域内的建筑物、构筑物和生产生活设施的高度、体量、风貌、密度等，应当符合三星村遗址保护规划的要求，
规划方案核对
-/
def check_2b711e4313dd_18 : Rule := ⟨.planning, "三星村遗址保护区域内的建筑物、构筑物和生产生活设施的高度、体量、风貌、密度等，", "符合", "三星村遗址保护规划的要求", []⟩
theorem rule_2b711e4313dd_18 (e : Evidence) :
    review check_2b711e4313dd_18 e = .unmet ↔ gap check_2b711e4313dd_18 e :=
  gap_iff check_2b711e4313dd_18 e
example : tests check_2b711e4313dd_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十五条（节选）　三星村遗址的利用应当符合三星村遗址保护规划，
规划方案核对
-/
def check_2b711e4313dd_25 : Rule := ⟨.planning, "三星村遗址的利用", "符合", "三星村遗址保护规划", []⟩
theorem rule_2b711e4313dd_25 (e : Evidence) :
    review check_2b711e4313dd_25 e = .unmet ↔ gap check_2b711e4313dd_25 e :=
  gap_iff check_2b711e4313dd_25 e
example : tests check_2b711e4313dd_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第八条（节选）　第三方机构应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_b8e68550ffb2_8 : Rule := ⟨.principles, "第三方机构", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_b8e68550ffb2_8 (e : Evidence) :
    review check_b8e68550ffb2_8 e = .unmet ↔ gap check_b8e68550ffb2_8 e :=
  gap_iff check_b8e68550ffb2_8 e
example : tests check_b8e68550ffb2_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第四条（节选）　促进智能制造发展，应当遵循市场主导、政府引导、创新驱动、融合发展、安全可控、开放合作、系统推进的原则。
并列原则核对
-/
def check_d736eb92c986_4 : Rule := ⟨.principles, "促进智能制造发展，", "遵循", "市场主导", ["政府引导", "创新驱动", "融合发展", "安全可控", "开放合作", "系统推进"]⟩
theorem rule_d736eb92c986_4 (e : Evidence) :
    review check_d736eb92c986_4 e = .unmet ↔ gap check_d736eb92c986_4 e :=
  gap_iff check_d736eb92c986_4 e
example : tests check_d736eb92c986_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第四条（节选）　公共汽车客运发展应当遵循政府主导、统筹规划、安全便捷、环保智能、服务公众的原则。
并列原则核对
-/
def check_f610e5a9c0ba_4 : Rule := ⟨.principles, "公共汽车客运发展", "遵循", "政府主导", ["统筹规划", "安全便捷", "环保智能", "服务公众"]⟩
theorem rule_f610e5a9c0ba_4 (e : Evidence) :
    review check_f610e5a9c0ba_4 e = .unmet ↔ gap check_f610e5a9c0ba_4 e :=
  gap_iff check_f610e5a9c0ba_4 e
example : tests check_f610e5a9c0ba_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十六条（节选）　历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑保护范围内新建建筑物、构筑物，应当符合相关规划确定的建设控制要求，
规定要求核对
-/
def check_b939f66f4944_36 : Rule := ⟨.provisions, "历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑保护范围内新建建筑物、构筑物，", "符合", "相关规划确定的建设控制要求", []⟩
theorem rule_b939f66f4944_36 (e : Evidence) :
    review check_b939f66f4944_36 e = .unmet ↔ gap check_b939f66f4944_36 e :=
  gap_iff check_b939f66f4944_36 e
example : tests check_b939f66f4944_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第十三条（节选）　城市绿化建设应当坚持生态、景观、文化协调一致和节约资源的原则，
并列原则核对
-/
def check_262b98132db9_13 : Rule := ⟨.principles, "城市绿化建设", "坚持", "生态", ["景观", "文化协调一致和节约资源"]⟩
theorem rule_262b98132db9_13 (e : Evidence) :
    review check_262b98132db9_13 e = .unmet ↔ gap check_262b98132db9_13 e :=
  gap_iff check_262b98132db9_13 e
example : tests check_262b98132db9_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第十五条（节选）　绿化工程设计、施工、监理等应当遵守相关法律、法规的规定，
规定要求核对
-/
def check_262b98132db9_15 : Rule := ⟨.provisions, "绿化工程设计、施工、监理等", "遵守", "相关法律、法规的规定", []⟩
theorem rule_262b98132db9_15 (e : Evidence) :
    review check_262b98132db9_15 e = .unmet ↔ gap check_262b98132db9_15 e :=
  gap_iff check_262b98132db9_15 e
example : tests check_262b98132db9_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第三十条（节选）　古树名木的保护和管理应当执行法律、法规和国家、省的相关规定。
规定要求核对
-/
def check_262b98132db9_30 : Rule := ⟨.provisions, "古树名木的保护和管理", "执行", "法律、法规和国家、省的相关规定", []⟩
theorem rule_262b98132db9_30 (e : Evidence) :
    review check_262b98132db9_30 e = .unmet ↔ gap check_262b98132db9_30 e :=
  gap_iff check_262b98132db9_30 e
example : tests check_262b98132db9_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十三条（节选）　养老服务机构按照规定享受税费优惠，其用水、用电、用气、用热应当执行居民用户价格标准。
标准规范核对
-/
def check_6849e1409f67_43 : Rule := ⟨.technical, "养老服务机构按照规定享受税费优惠，其用水、用电、用气、用热", "执行", "居民用户价格标准", []⟩
theorem rule_6849e1409f67_43 (e : Evidence) :
    review check_6849e1409f67_43 e = .unmet ↔ gap check_6849e1409f67_43 e :=
  gap_iff check_6849e1409f67_43 e
example : tests check_6849e1409f67_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十条（节选）　开发利用旅游资源应当遵守法律、法规规定，
规定要求核对
-/
def check_e3a47bcb1548_10 : Rule := ⟨.provisions, "开发利用旅游资源", "遵守", "法律、法规规定", []⟩
theorem rule_e3a47bcb1548_10 (e : Evidence) :
    review check_e3a47bcb1548_10 e = .unmet ↔ gap check_e3a47bcb1548_10 e :=
  gap_iff check_e3a47bcb1548_10 e
example : tests check_e3a47bcb1548_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十六条（节选）　经营旅游民宿，应当符合房屋质量安全、消防安全、治安管理、食品安全、卫生健康、生态环境保护等要求。
规定要求核对
-/
def check_e3a47bcb1548_26 : Rule := ⟨.provisions, "经营旅游民宿，", "符合", "房屋质量安全、消防安全、治安管理、食品安全、卫生健康、生态环境保护等要求", []⟩
theorem rule_e3a47bcb1548_26 (e : Evidence) :
    review check_e3a47bcb1548_26 e = .unmet ↔ gap check_e3a47bcb1548_26 e :=
  gap_iff check_e3a47bcb1548_26 e
example : tests check_e3a47bcb1548_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第九条（节选）　编制本市国土空间相关专项规划、进行城乡布局和产业结构调整等，应当符合国家和省水生态环境功能区划的要求。
规定要求核对
-/
def check_16696d088346_9 : Rule := ⟨.provisions, "编制本市国土空间相关专项规划、进行城乡布局和产业结构调整等，", "符合", "国家和省水生态环境功能区划的要求", []⟩
theorem rule_16696d088346_9 (e : Evidence) :
    review check_16696d088346_9 e = .unmet ↔ gap check_16696d088346_9 e :=
  gap_iff check_16696d088346_9 e
example : tests check_16696d088346_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三条（节选）　河道保护管理应当坚持科学规划、保护优先、系统治理、合理利用的原则，
并列原则核对
-/
def check_9009cfd5370c_3 : Rule := ⟨.principles, "河道保护管理", "坚持", "科学规划", ["保护优先", "系统治理", "合理利用"]⟩
theorem rule_9009cfd5370c_3 (e : Evidence) :
    review check_9009cfd5370c_3 e = .unmet ↔ gap check_9009cfd5370c_3 e :=
  gap_iff check_9009cfd5370c_3 e
example : tests check_9009cfd5370c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第十六条（节选）　河道两侧生态蓝线范围以外区域的开发建设应当符合长江流域发展规划、国土空间规划和相关专项规划，
规划方案核对
-/
def check_9009cfd5370c_16 : Rule := ⟨.planning, "河道两侧生态蓝线范围以外区域的开发建设", "符合", "长江流域发展规划、国土空间规划和相关专项规划", []⟩
theorem rule_9009cfd5370c_16 (e : Evidence) :
    review check_9009cfd5370c_16 e = .unmet ↔ gap check_9009cfd5370c_16 e :=
  gap_iff check_9009cfd5370c_16 e
example : tests check_9009cfd5370c_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第三条（节选）　焦溪古镇保护应当遵循科学规划、严格保护、合理利用、依法管理的原则，
并列原则核对
-/
def check_26eddc1a7457_3 : Rule := ⟨.principles, "焦溪古镇保护", "遵循", "科学规划", ["严格保护", "合理利用", "依法管理"]⟩
theorem rule_26eddc1a7457_3 (e : Evidence) :
    review check_26eddc1a7457_3 e = .unmet ↔ gap check_26eddc1a7457_3 e :=
  gap_iff check_26eddc1a7457_3 e
example : tests check_26eddc1a7457_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第三十条（节选）　在焦溪古镇保护范围内开展生产经营以及商业、文化等活动，应当符合古镇保护规划的要求，
规划方案核对
-/
def check_26eddc1a7457_30 : Rule := ⟨.planning, "在焦溪古镇保护范围内开展生产经营以及商业、文化等活动，", "符合", "古镇保护规划的要求", []⟩
theorem rule_26eddc1a7457_30 (e : Evidence) :
    review check_26eddc1a7457_30 e = .unmet ↔ gap check_26eddc1a7457_30 e :=
  gap_iff check_26eddc1a7457_30 e
example : tests check_26eddc1a7457_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第十五条（节选）　既有住宅加装电梯应当遵循政府引导、业主自愿、保障安全的原则。
并列原则核对
-/
def check_31a59af7b458_15 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "政府引导", ["业主自愿", "保障安全"]⟩
theorem rule_31a59af7b458_15 (e : Evidence) :
    review check_31a59af7b458_15 e = .unmet ↔ gap check_31a59af7b458_15 e :=
  gap_iff check_31a59af7b458_15 e
example : tests check_31a59af7b458_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第七条（节选）　租赁厂房应当符合法律、法规、规章的规定以及相关安全标准和规范。
规定要求核对
-/
def check_ea3d823dac28_7 : Rule := ⟨.provisions, "租赁厂房", "符合", "法律、法规、规章的规定以及相关安全标准和规范", []⟩
theorem rule_ea3d823dac28_7 (e : Evidence) :
    review check_ea3d823dac28_7 e = .unmet ↔ gap check_ea3d823dac28_7 e :=
  gap_iff check_ea3d823dac28_7 e
example : tests check_ea3d823dac28_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第三条（节选）　轨道交通具有公益属性，应当遵循政府主导、统筹规划、安全便捷、服务公众的原则。
并列原则核对
-/
def check_29712bb6cde3_3 : Rule := ⟨.principles, "轨道交通具有公益属性，", "遵循", "政府主导", ["统筹规划", "安全便捷", "服务公众"]⟩
theorem rule_29712bb6cde3_3 (e : Evidence) :
    review check_29712bb6cde3_3 e = .unmet ↔ gap check_29712bb6cde3_3 e :=
  gap_iff check_29712bb6cde3_3 e
example : tests check_29712bb6cde3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四十三条（节选）　保险公估机构及其从业人员开展保险公估业务应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_924585373bff_43 : Rule := ⟨.principles, "保险公估机构及其从业人员开展保险公估业务", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_924585373bff_43 (e : Evidence) :
    review check_924585373bff_43 e = .unmet ↔ gap check_924585373bff_43 e :=
  gap_iff check_924585373bff_43 e
example : tests check_924585373bff_43 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
