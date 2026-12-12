import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四条（节选）　本市智慧城市建设和管理，应当遵循统筹规划、共建共享、强化应用、提升产业、惠及民生、保障安全的原则。
并列原则核对
-/
def check_bc6261e59dc5_4 : Rule := ⟨.principles, "本市智慧城市建设和管理，", "遵循", "统筹规划", ["共建共享", "强化应用", "提升产业", "惠及民生", "保障安全"]⟩
theorem rule_bc6261e59dc5_4 (e : Evidence) :
    review check_bc6261e59dc5_4 e = .unmet ↔ gap check_bc6261e59dc5_4 e :=
  gap_iff check_bc6261e59dc5_4 e
example : tests check_bc6261e59dc5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十六条（节选）　网络运营者收集、使用个人信息，应当遵循合法、正当、必要的原则，
并列原则核对
-/
def check_bc6261e59dc5_46 : Rule := ⟨.principles, "网络运营者收集、使用个人信息，", "遵循", "合法", ["正当", "必要"]⟩
theorem rule_bc6261e59dc5_46 (e : Evidence) :
    review check_bc6261e59dc5_46 e = .unmet ↔ gap check_bc6261e59dc5_46 e :=
  gap_iff check_bc6261e59dc5_46 e
example : tests check_bc6261e59dc5_46 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十一条（节选）　有机肥生产企业使用城镇垃圾、粉煤灰和污泥等原材料生产的有机肥，其有毒有害物质的含量应当符合国家和省有关标准。
标准规范核对
-/
def check_b9c1d544fdb0_11 : Rule := ⟨.technical, "有机肥生产企业使用城镇垃圾、粉煤灰和污泥等原材料生产的有机肥，其有毒有害物质的含量", "符合", "国家和省有关标准", []⟩
theorem rule_b9c1d544fdb0_11 (e : Evidence) :
    review check_b9c1d544fdb0_11 e = .unmet ↔ gap check_b9c1d544fdb0_11 e :=
  gap_iff check_b9c1d544fdb0_11 e
example : tests check_b9c1d544fdb0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十五条（节选）　实施耕地污染风险管控、修复活动，应当符合有关法律、法规的规定，
规定要求核对
-/
def check_b9c1d544fdb0_15 : Rule := ⟨.provisions, "实施耕地污染风险管控、修复活动，", "符合", "有关法律、法规的规定", []⟩
theorem rule_b9c1d544fdb0_15 (e : Evidence) :
    review check_b9c1d544fdb0_15 e = .unmet ↔ gap check_b9c1d544fdb0_15 e :=
  gap_iff check_b9c1d544fdb0_15 e
example : tests check_b9c1d544fdb0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
