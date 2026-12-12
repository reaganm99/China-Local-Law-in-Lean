import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第三条（节选）　扬尘污染防治应当遵循谁管辖谁负责、谁审批谁监管、谁污染谁担责的原则，
并列原则核对
-/
def check_0abd37a36a3b_3 : Rule := ⟨.principles, "扬尘污染防治", "遵循", "谁管辖谁负责", ["谁审批谁监管", "谁污染谁担责"]⟩
theorem rule_0abd37a36a3b_3 (e : Evidence) :
    review check_0abd37a36a3b_3 e = .unmet ↔ gap check_0abd37a36a3b_3 e :=
  gap_iff check_0abd37a36a3b_3 e
example : tests check_0abd37a36a3b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第二十四条（节选）　机动车驾驶人应当遵守停车场所管理规定，
规定要求核对
-/
def check_30470bf9a6cb_24 : Rule := ⟨.provisions, "机动车驾驶人", "遵守", "停车场所管理规定", []⟩
theorem rule_30470bf9a6cb_24 (e : Evidence) :
    review check_30470bf9a6cb_24 e = .unmet ↔ gap check_30470bf9a6cb_24 e :=
  gap_iff check_30470bf9a6cb_24 e
example : tests check_30470bf9a6cb_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
