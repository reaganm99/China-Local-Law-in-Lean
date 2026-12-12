import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第三十七条（节选）　业主、物业使用人装饰装修房屋，应当遵守房屋装饰装修和房屋安全使用的有关规定，
规定要求核对
-/
def check_da7643d3e17b_37 : Rule := ⟨.provisions, "业主、物业使用人装饰装修房屋，", "遵守", "房屋装饰装修和房屋安全使用的有关规定", []⟩
theorem rule_da7643d3e17b_37 (e : Evidence) :
    review check_da7643d3e17b_37 e = .unmet ↔ gap check_da7643d3e17b_37 e :=
  gap_iff check_da7643d3e17b_37 e
example : tests check_da7643d3e17b_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第三十八条（节选）　业主为既有住宅增设电梯，应当符合有关法律、法规规定和安全技术规范，
标准规范核对
-/
def check_da7643d3e17b_38 : Rule := ⟨.technical, "业主为既有住宅增设电梯，", "符合", "有关法律、法规规定和安全技术规范", []⟩
theorem rule_da7643d3e17b_38 (e : Evidence) :
    review check_da7643d3e17b_38 e = .unmet ↔ gap check_da7643d3e17b_38 e :=
  gap_iff check_da7643d3e17b_38 e
example : tests check_da7643d3e17b_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第十五条（节选）　道路停车泊位设置应当符合国家有关标准和技术规范。
标准规范核对
-/
def check_eda5b6702c72_15 : Rule := ⟨.technical, "道路停车泊位设置", "符合", "国家有关标准和技术规范", []⟩
theorem rule_eda5b6702c72_15 (e : Evidence) :
    review check_eda5b6702c72_15 e = .unmet ↔ gap check_eda5b6702c72_15 e :=
  gap_iff check_eda5b6702c72_15 e
example : tests check_eda5b6702c72_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四条（节选）　制定和实施城乡规划应当遵循城乡统筹、协调发展、环境友好、资源节约和先规划后建设的原则，
并列原则核对
-/
def check_1e8de67a4b4a_4 : Rule := ⟨.principles, "制定和实施城乡规划", "遵循", "城乡统筹", ["协调发展", "环境友好", "资源节约和先规划后建设"]⟩
theorem rule_1e8de67a4b4a_4 (e : Evidence) :
    review check_1e8de67a4b4a_4 e = .unmet ↔ gap check_1e8de67a4b4a_4 e :=
  gap_iff check_1e8de67a4b4a_4 e
example : tests check_1e8de67a4b4a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第十条（节选）　编制城乡规划，应当符合国家法律、法规的规定及有关标准和技术规范，
标准规范核对
-/
def check_1e8de67a4b4a_10 : Rule := ⟨.technical, "编制城乡规划，", "符合", "国家法律、法规的规定及有关标准和技术规范", []⟩
theorem rule_1e8de67a4b4a_10 (e : Evidence) :
    review check_1e8de67a4b4a_10 e = .unmet ↔ gap check_1e8de67a4b4a_10 e :=
  gap_iff check_1e8de67a4b4a_10 e
example : tests check_1e8de67a4b4a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十二条（节选）　城市临街建（构）筑物外立面、屋顶及防盗网、遮阳篷、空调外机等附属设施应当符合城市容貌标准和有关安全要求，
规定要求核对
-/
def check_43dd72750018_22 : Rule := ⟨.provisions, "城市临街建（构）筑物外立面、屋顶及防盗网、遮阳篷、空调外机等附属设施", "符合", "城市容貌标准和有关安全要求", []⟩
theorem rule_43dd72750018_22 (e : Evidence) :
    review check_43dd72750018_22 e = .unmet ↔ gap check_43dd72750018_22 e :=
  gap_iff check_43dd72750018_22 e
example : tests check_43dd72750018_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四十一条（节选）　修建建（构）筑物应当符合城市规划要求。
规划方案核对
-/
def check_43dd72750018_41 : Rule := ⟨.planning, "修建建（构）筑物", "符合", "城市规划要求", []⟩
theorem rule_43dd72750018_41 (e : Evidence) :
    review check_43dd72750018_41 e = .unmet ↔ gap check_43dd72750018_41 e :=
  gap_iff check_43dd72750018_41 e
example : tests check_43dd72750018_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第三条（节选）　城市绿化应当遵循生态优先、科学规划，
规划方案核对
-/
def check_9a0586dae762_3 : Rule := ⟨.planning, "城市绿化", "遵循", "生态优先、科学规划", []⟩
theorem rule_9a0586dae762_3 (e : Evidence) :
    review check_9a0586dae762_3 e = .unmet ↔ gap check_9a0586dae762_3 e :=
  gap_iff check_9a0586dae762_3 e
example : tests check_9a0586dae762_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三条（节选）　府澴河流域保护应当坚持生态优先、绿色发展、统筹协调、科学规划、系统治理的原则。
并列原则核对
-/
def check_8876d6ab3c17_3 : Rule := ⟨.principles, "府澴河流域保护", "坚持", "生态优先", ["绿色发展", "统筹协调", "科学规划", "系统治理"]⟩
theorem rule_8876d6ab3c17_3 (e : Evidence) :
    review check_8876d6ab3c17_3 e = .unmet ↔ gap check_8876d6ab3c17_3 e :=
  gap_iff check_8876d6ab3c17_3 e
example : tests check_8876d6ab3c17_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十一条（节选）　利用非常规水源应当符合相应用途的水质标准。
标准规范核对
-/
def check_8876d6ab3c17_21 : Rule := ⟨.technical, "利用非常规水源", "符合", "相应用途的水质标准", []⟩
theorem rule_8876d6ab3c17_21 (e : Evidence) :
    review check_8876d6ab3c17_21 e = .unmet ↔ gap check_8876d6ab3c17_21 e :=
  gap_iff check_8876d6ab3c17_21 e
example : tests check_8876d6ab3c17_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第三条（节选）　既有住宅加装电梯工作应当遵循政府引导、业主自愿、协商共治、规范实施、保障安全的原则。
并列原则核对
-/
def check_20238084f8b0_3 : Rule := ⟨.principles, "既有住宅加装电梯工作", "遵循", "政府引导", ["业主自愿", "协商共治", "规范实施", "保障安全"]⟩
theorem rule_20238084f8b0_3 (e : Evidence) :
    review check_20238084f8b0_3 e = .unmet ↔ gap check_20238084f8b0_3 e :=
  gap_iff check_20238084f8b0_3 e
example : tests check_20238084f8b0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第十六条（节选）　加装电梯的土建施工、电梯安装、工程监理等单位应当遵守有关法律、法规规定，
规定要求核对
-/
def check_20238084f8b0_16 : Rule := ⟨.provisions, "加装电梯的土建施工、电梯安装、工程监理等单位", "遵守", "有关法律、法规规定", []⟩
theorem rule_20238084f8b0_16 (e : Evidence) :
    review check_20238084f8b0_16 e = .unmet ↔ gap check_20238084f8b0_16 e :=
  gap_iff check_20238084f8b0_16 e
example : tests check_20238084f8b0_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第七条（节选）　在本市行政区域内生产、销售的电动自行车应当符合强制性国家标准，
标准规范核对
-/
def check_7637e0731276_7 : Rule := ⟨.technical, "在本市行政区域内生产、销售的电动自行车", "符合", "强制性国家标准", []⟩
theorem rule_7637e0731276_7 (e : Evidence) :
    review check_7637e0731276_7 e = .unmet ↔ gap check_7637e0731276_7 e :=
  gap_iff check_7637e0731276_7 e
example : tests check_7637e0731276_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第三条（节选）　饮用水水源保护应当遵循科学规划、保护优先、综合治理、强化监管、确保安全的原则。
并列原则核对
-/
def check_0e4efea901d2_3 : Rule := ⟨.principles, "饮用水水源保护", "遵循", "科学规划", ["保护优先", "综合治理", "强化监管", "确保安全"]⟩
theorem rule_0e4efea901d2_3 (e : Evidence) :
    review check_0e4efea901d2_3 e = .unmet ↔ gap check_0e4efea901d2_3 e :=
  gap_iff check_0e4efea901d2_3 e
example : tests check_0e4efea901d2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第十六条（节选）　饮用水水源一级保护区、二级保护区和准保护区内的水质，应当符合国家、省规定标准的相应要求。
规定要求核对
-/
def check_0e4efea901d2_16 : Rule := ⟨.provisions, "饮用水水源一级保护区、二级保护区和准保护区内的水质，", "符合", "国家、省规定标准的相应要求", []⟩
theorem rule_0e4efea901d2_16 (e : Evidence) :
    review check_0e4efea901d2_16 e = .unmet ↔ gap check_0e4efea901d2_16 e :=
  gap_iff check_0e4efea901d2_16 e
example : tests check_0e4efea901d2_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
