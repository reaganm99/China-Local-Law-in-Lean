import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第七条（节选）　东坡文化资源保护利用规划应当符合市国土空间规划，
规划方案核对
-/
def check_8065ca860bdc_7 : Rule := ⟨.planning, "东坡文化资源保护利用规划", "符合", "市国土空间规划", []⟩
theorem rule_8065ca860bdc_7 (e : Evidence) :
    review check_8065ca860bdc_7 e = .unmet ↔ gap check_8065ca860bdc_7 e :=
  gap_iff check_8065ca860bdc_7 e
example : tests check_8065ca860bdc_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第三条（节选）　矿山生态修复应当遵循科学规划、因地制宜、系统治理、损害担责的原则。
并列原则核对
-/
def check_8287cffa24ff_3 : Rule := ⟨.principles, "矿山生态修复", "遵循", "科学规划", ["因地制宜", "系统治理", "损害担责"]⟩
theorem rule_8287cffa24ff_3 (e : Evidence) :
    review check_8287cffa24ff_3 e = .unmet ↔ gap check_8287cffa24ff_3 e :=
  gap_iff check_8287cffa24ff_3 e
example : tests check_8287cffa24ff_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
