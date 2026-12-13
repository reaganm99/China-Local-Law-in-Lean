import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十条（节选）　业主、物业使用人不得实施下列行为：（一）损坏或者擅自变更房屋承重结构、主体结构；（二）违法搭建建筑物、构筑物，损毁花、草、树木，侵占绿地；
按引导语核对前两项禁止事项
-/
def check_594403bd1123_10 : Rule :=
  ⟨"业主、物业使用人不得实施下列行为", .ban, "损坏或者擅自变更房屋承重结构、主体结构", "违法搭建建筑物、构筑物，损毁花、草、树木，侵占绿地"⟩
theorem rule_594403bd1123_10 (e : Evidence) (i : Position) :
    review check_594403bd1123_10 e i = .prohibited ↔
    e.applies check_594403bd1123_10 i (words check_594403bd1123_10 i) = .yes ∧
    e.fact check_594403bd1123_10 i (words check_594403bd1123_10 i) = .yes :=
  positive_iff check_594403bd1123_10 e i
example : tests check_594403bd1123_10 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十一条（节选）　物业服务人按照物业服务合同的约定提供物业服务，应当履行下列责任：（一）落实服务质量主体责任，健全服务质量保障体系；（二）在物业服务区域内显著位置设置公示栏，并及时更新业主大会或者业主委员会要求公示的信息；
按引导语核对前两项的归属
-/
def check_594403bd1123_21 : Rule :=
  ⟨"物业服务人按照物业服务合同的约定提供物业服务，应当履行下列责任", .member, "落实服务质量主体责任，健全服务质量保障体系", "在物业服务区域内显著位置设置公示栏，并及时更新业主大会或者业主委员会要求公示的信息"⟩
theorem rule_594403bd1123_21 (e : Evidence) (i : Position) :
    review check_594403bd1123_21 e i = .listed ↔
    e.applies check_594403bd1123_21 i (words check_594403bd1123_21 i) = .yes ∧
    e.fact check_594403bd1123_21 i (words check_594403bd1123_21 i) = .yes :=
  positive_iff check_594403bd1123_21 e i
example : tests check_594403bd1123_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十七条（节选）　本条例中以下用语的含义：（一）承接查验，是指承接新建物业前，物业服务人和建设单位按照国家有关规定以及前期物业服务合同的约定，共同对物业共用部位、共用设施设备进行检查和验收的活动。（二）专业经营设施设备，是指变（配）电、二次供水、换热、燃气调压、通信、有线电视等设施设备及相关管线和计量装置。
按引导语核对前两项的归属
-/
def check_594403bd1123_37 : Rule :=
  ⟨"本条例中以下用语的含义", .member, "承接查验，是指承接新建物业前，物业服务人和建设单位按照国家有关规定以及前期物业服务合同的约定，共同对物业共用部位、共用设施设备进行检查和验收的活动", "专业经营设施设备，是指变（配）电、二次供水、换热、燃气调压、通信、有线电视等设施设备及相关管线和计量装置"⟩
theorem rule_594403bd1123_37 (e : Evidence) (i : Position) :
    review check_594403bd1123_37 e i = .listed ↔
    e.applies check_594403bd1123_37 i (words check_594403bd1123_37 i) = .yes ∧
    e.fact check_594403bd1123_37 i (words check_594403bd1123_37 i) = .yes :=
  positive_iff check_594403bd1123_37 e i
example : tests check_594403bd1123_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
