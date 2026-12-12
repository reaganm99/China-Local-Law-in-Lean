import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第四条（节选）　城市河道管理和保护应当遵循统一规划、综合治理、严格保护、合理利用的原则，
并列原则核对
-/
def check_92702e30a3cb_4 : Rule := ⟨.principles, "城市河道管理和保护", "遵循", "统一规划", ["综合治理", "严格保护", "合理利用"]⟩
theorem rule_92702e30a3cb_4 (e : Evidence) :
    review check_92702e30a3cb_4 e = .unmet ↔ gap check_92702e30a3cb_4 e :=
  gap_iff check_92702e30a3cb_4 e
example : tests check_92702e30a3cb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第四条（节选）　扬尘污染防治应当坚持政府主导、部门监管、综合防治、损害担责的原则。
并列原则核对
-/
def check_fa9499f38c15_4 : Rule := ⟨.principles, "扬尘污染防治", "坚持", "政府主导", ["部门监管", "综合防治", "损害担责"]⟩
theorem rule_fa9499f38c15_4 (e : Evidence) :
    review check_fa9499f38c15_4 e = .unmet ↔ gap check_fa9499f38c15_4 e :=
  gap_iff check_fa9499f38c15_4 e
example : tests check_fa9499f38c15_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
