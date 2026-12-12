import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第三条（节选）　和顺古镇保护工作应当遵循科学规划、综合管理、严格保护、合理利用的原则。
并列原则核对
-/
def check_28c0b26859f3_3 : Rule := ⟨.principles, "和顺古镇保护工作", "遵循", "科学规划", ["综合管理", "严格保护", "合理利用"]⟩
theorem rule_28c0b26859f3_3 (e : Evidence) :
    review check_28c0b26859f3_3 e = .unmet ↔ gap check_28c0b26859f3_3 e :=
  gap_iff check_28c0b26859f3_3 e
example : tests check_28c0b26859f3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
