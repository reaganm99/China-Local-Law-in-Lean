import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第四条（节选）　古茶树保护、管理和利用应当坚持保护优先、科学管理、合理利用的原则，
并列原则核对
-/
def check_b9e8f28ef4ae_4 : Rule := ⟨.principles, "古茶树保护、管理和利用", "坚持", "保护优先", ["科学管理", "合理利用"]⟩
theorem rule_b9e8f28ef4ae_4 (e : Evidence) :
    review check_b9e8f28ef4ae_4 e = .unmet ↔ gap check_b9e8f28ef4ae_4 e :=
  gap_iff check_b9e8f28ef4ae_4 e
example : tests check_b9e8f28ef4ae_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第三条（节选）　河道采砂应当遵循生态优先、科学规划、规范许可、依法监管、确保安全的原则。
并列原则核对
-/
def check_6d735a5fd9fc_3 : Rule := ⟨.principles, "河道采砂", "遵循", "生态优先", ["科学规划", "规范许可", "依法监管", "确保安全"]⟩
theorem rule_6d735a5fd9fc_3 (e : Evidence) :
    review check_6d735a5fd9fc_3 e = .unmet ↔ gap check_6d735a5fd9fc_3 e :=
  gap_iff check_6d735a5fd9fc_3 e
example : tests check_6d735a5fd9fc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十条（节选）　在饮用水地下水源保护区内，人工回灌补给地下水的水质、农田灌溉的水质应当符合国家规定的标准；
标准规范核对
-/
def check_4911e91e39dc_20 : Rule := ⟨.technical, "在饮用水地下水源保护区内，人工回灌补给地下水的水质、农田灌溉的水质", "符合", "国家规定的标准", []⟩
theorem rule_4911e91e39dc_20 (e : Evidence) :
    review check_4911e91e39dc_20 e = .unmet ↔ gap check_4911e91e39dc_20 e :=
  gap_iff check_4911e91e39dc_20 e
example : tests check_4911e91e39dc_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第十一条（节选）　鲁史古镇内的建设、维护和修缮活动应当符合保护规划的要求，
规划方案核对
-/
def check_eee20221e20c_11 : Rule := ⟨.planning, "鲁史古镇内的建设、维护和修缮活动", "符合", "保护规划的要求", []⟩
theorem rule_eee20221e20c_11 (e : Evidence) :
    review check_eee20221e20c_11 e = .unmet ↔ gap check_eee20221e20c_11 e :=
  gap_iff check_eee20221e20c_11 e
example : tests check_eee20221e20c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
