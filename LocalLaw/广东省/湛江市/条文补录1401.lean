import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第十二条（节选）　公园内设置水、电、燃气、通信等管线和其他市政设施，应当符合公园景观和相关安全规范要求，
规定要求核对
-/
def check_ef5102b19337_12 : Rule := ⟨.provisions, "公园内设置水、电、燃气、通信等管线和其他市政设施，", "符合", "公园景观和相关安全规范要求", []⟩
theorem rule_ef5102b19337_12 (e : Evidence) :
    review check_ef5102b19337_12 e = .unmet ↔ gap check_ef5102b19337_12 e :=
  gap_iff check_ef5102b19337_12 e
example : tests check_ef5102b19337_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第十八条（节选）　大型游乐设施的使用、管理应当符合国家特种设备的相关规定和技术标准；
标准规范核对
-/
def check_ef5102b19337_18 : Rule := ⟨.technical, "大型游乐设施的使用、管理", "符合", "国家特种设备的相关规定和技术标准", []⟩
theorem rule_ef5102b19337_18 (e : Evidence) :
    review check_ef5102b19337_18 e = .unmet ↔ gap check_ef5102b19337_18 e :=
  gap_iff check_ef5102b19337_18 e
example : tests check_ef5102b19337_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十条（节选）　公园内设置有动物园的，动物园的设置及动物饲养，应当符合相关法律、法规的规定，
规定要求核对
-/
def check_ef5102b19337_20 : Rule := ⟨.provisions, "公园内设置有动物园的，动物园的设置及动物饲养，", "符合", "相关法律、法规的规定", []⟩
theorem rule_ef5102b19337_20 (e : Evidence) :
    review check_ef5102b19337_20 e = .unmet ↔ gap check_ef5102b19337_20 e :=
  gap_iff check_ef5102b19337_20 e
example : tests check_ef5102b19337_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十五条（节选）　在公园内举办大型群众性活动，应当符合大型群众性活动安全管理相关规定。
规定要求核对
-/
def check_ef5102b19337_25 : Rule := ⟨.provisions, "在公园内举办大型群众性活动，", "符合", "大型群众性活动安全管理相关规定", []⟩
theorem rule_ef5102b19337_25 (e : Evidence) :
    review check_ef5102b19337_25 e = .unmet ↔ gap check_ef5102b19337_25 e :=
  gap_iff check_ef5102b19337_25 e
example : tests check_ef5102b19337_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第二十八条（节选）　历史建筑的合理利用应当符合保护规划的要求，
规划方案核对
-/
def check_80df0ed8ef3c_28 : Rule := ⟨.planning, "历史建筑的合理利用", "符合", "保护规划的要求", []⟩
theorem rule_80df0ed8ef3c_28 (e : Evidence) :
    review check_80df0ed8ef3c_28 e = .unmet ↔ gap check_80df0ed8ef3c_28 e :=
  gap_iff check_80df0ed8ef3c_28 e
example : tests check_80df0ed8ef3c_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第十六条（节选）　城市建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，应当符合城市容貌标准。
标准规范核对
-/
def check_da9342de2aa1_16 : Rule := ⟨.technical, "城市建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，", "符合", "城市容貌标准", []⟩
theorem rule_da9342de2aa1_16 (e : Evidence) :
    review check_da9342de2aa1_16 e = .unmet ↔ gap check_da9342de2aa1_16 e :=
  gap_iff check_da9342de2aa1_16 e
example : tests check_da9342de2aa1_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第三十条（节选）　城区环境卫生和环境卫生设施，应当符合国家规定的城市环境卫生标准。
标准规范核对
-/
def check_da9342de2aa1_30 : Rule := ⟨.technical, "城区环境卫生和环境卫生设施，", "符合", "国家规定的城市环境卫生标准", []⟩
theorem rule_da9342de2aa1_30 (e : Evidence) :
    review check_da9342de2aa1_30 e = .unmet ↔ gap check_da9342de2aa1_30 e :=
  gap_iff check_da9342de2aa1_30 e
example : tests check_da9342de2aa1_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第三条（节选）　湖光岩景区的保护、利用和管理应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_d16a7ba4c34c_3 : Rule := ⟨.principles, "湖光岩景区的保护、利用和管理", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_d16a7ba4c34c_3 (e : Evidence) :
    review check_d16a7ba4c34c_3 e = .unmet ↔ gap check_d16a7ba4c34c_3 e :=
  gap_iff check_d16a7ba4c34c_3 e
example : tests check_d16a7ba4c34c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第十八条（节选）　湖光岩景区的建设项目应当符合湖光岩景区总体规划，
规划方案核对
-/
def check_d16a7ba4c34c_18 : Rule := ⟨.planning, "湖光岩景区的建设项目", "符合", "湖光岩景区总体规划", []⟩
theorem rule_d16a7ba4c34c_18 (e : Evidence) :
    review check_d16a7ba4c34c_18 e = .unmet ↔ gap check_d16a7ba4c34c_18 e :=
  gap_iff check_d16a7ba4c34c_18 e
example : tests check_d16a7ba4c34c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第二十九条（节选）　湖光岩景区内涉及文物保护的，还应当执行国家有关文物保护法律、法规的规定。
规定要求核对
-/
def check_d16a7ba4c34c_29 : Rule := ⟨.provisions, "湖光岩景区内涉及文物保护的，还", "执行", "国家有关文物保护法律、法规的规定", []⟩
theorem rule_d16a7ba4c34c_29 (e : Evidence) :
    review check_d16a7ba4c34c_29 e = .unmet ↔ gap check_d16a7ba4c34c_29 e :=
  gap_iff check_d16a7ba4c34c_29 e
example : tests check_d16a7ba4c34c_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第九条（节选）　在本市销售的电动自行车应当符合国家标准。
标准规范核对
-/
def check_78d00f07eaef_9 : Rule := ⟨.technical, "在本市销售的电动自行车", "符合", "国家标准", []⟩
theorem rule_78d00f07eaef_9 (e : Evidence) :
    review check_78d00f07eaef_9 e = .unmet ↔ gap check_78d00f07eaef_9 e :=
  gap_iff check_78d00f07eaef_9 e
example : tests check_78d00f07eaef_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
