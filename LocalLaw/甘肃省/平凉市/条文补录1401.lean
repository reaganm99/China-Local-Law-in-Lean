import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第三条（节选）　本市行政区域内机动车停车应当坚持政府主导、统筹协调、资源优化、便民利民的原则，
并列原则核对
-/
def check_32af51031136_3 : Rule := ⟨.principles, "本市行政区域内机动车停车", "坚持", "政府主导", ["统筹协调", "资源优化", "便民利民"]⟩
theorem rule_32af51031136_3 (e : Evidence) :
    review check_32af51031136_3 e = .unmet ↔ gap check_32af51031136_3 e :=
  gap_iff check_32af51031136_3 e
example : tests check_32af51031136_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
