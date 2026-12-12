import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第四条（节选）　关爱保护农村留守儿童，应当坚持儿童利益优先、家庭尽责、政府主导、社会关爱、标本兼治的原则。
并列原则核对
-/
def check_7e40c4a6a930_4 : Rule := ⟨.principles, "关爱保护农村留守儿童，", "坚持", "儿童利益优先", ["家庭尽责", "政府主导", "社会关爱", "标本兼治"]⟩
theorem rule_7e40c4a6a930_4 (e : Evidence) :
    review check_7e40c4a6a930_4 e = .unmet ↔ gap check_7e40c4a6a930_4 e :=
  gap_iff check_7e40c4a6a930_4 e
example : tests check_7e40c4a6a930_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第五条（节选）　农贸市场专项规划应当符合国土空间规划，
规划方案核对
-/
def check_c26643a69b90_5 : Rule := ⟨.planning, "农贸市场专项规划", "符合", "国土空间规划", []⟩
theorem rule_c26643a69b90_5 (e : Evidence) :
    review check_c26643a69b90_5 e = .unmet ↔ gap check_c26643a69b90_5 e :=
  gap_iff check_c26643a69b90_5 e
example : tests check_c26643a69b90_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第六条（节选）　新建、改建、扩建农贸市场，应当符合农贸市场建设规范。
标准规范核对
-/
def check_c26643a69b90_6 : Rule := ⟨.technical, "新建、改建、扩建农贸市场，", "符合", "农贸市场建设规范", []⟩
theorem rule_c26643a69b90_6 (e : Evidence) :
    review check_c26643a69b90_6 e = .unmet ↔ gap check_c26643a69b90_6 e :=
  gap_iff check_c26643a69b90_6 e
example : tests check_c26643a69b90_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第三条（节选）　左江花山岩画文化景观保护、管理和利用应当遵循科学规划、统筹协调、保护优先、合理利用、依法管理的原则。
并列原则核对
-/
def check_99fabc6ed951_3 : Rule := ⟨.principles, "左江花山岩画文化景观保护、管理和利用", "遵循", "科学规划", ["统筹协调", "保护优先", "合理利用", "依法管理"]⟩
theorem rule_99fabc6ed951_3 (e : Evidence) :
    review check_99fabc6ed951_3 e = .unmet ↔ gap check_99fabc6ed951_3 e :=
  gap_iff check_99fabc6ed951_3 e
example : tests check_99fabc6ed951_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第三条（节选）　旅游民宿发展应当坚持规划引领、生态优先、便利准入、依法监管、行业自律的原则。
并列原则核对
-/
def check_9d97705d184e_3 : Rule := ⟨.principles, "旅游民宿发展", "坚持", "规划引领", ["生态优先", "便利准入", "依法监管", "行业自律"]⟩
theorem rule_9d97705d184e_3 (e : Evidence) :
    review check_9d97705d184e_3 e = .unmet ↔ gap check_9d97705d184e_3 e :=
  gap_iff check_9d97705d184e_3 e
example : tests check_9d97705d184e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十八条（节选）　旅游民宿建筑应当符合国家有关房屋质量和结构安全的标准和要求。
规定要求核对
-/
def check_9d97705d184e_18 : Rule := ⟨.provisions, "旅游民宿建筑", "符合", "国家有关房屋质量和结构安全的标准和要求", []⟩
theorem rule_9d97705d184e_18 (e : Evidence) :
    review check_9d97705d184e_18 e = .unmet ↔ gap check_9d97705d184e_18 e :=
  gap_iff check_9d97705d184e_18 e
example : tests check_9d97705d184e_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
