import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第十二条（节选）　活动组织者和参观者应当遵守景区（点）管理规定，
规定要求核对
-/
def check_7453f5508b8e_12 : Rule := ⟨.provisions, "活动组织者和参观者", "遵守", "景区（点）管理规定", []⟩
theorem rule_7453f5508b8e_12 (e : Evidence) :
    review check_7453f5508b8e_12 e = .unmet ↔ gap check_7453f5508b8e_12 e :=
  gap_iff check_7453f5508b8e_12 e
example : tests check_7453f5508b8e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第十五条（节选）　游客应当遵守景区管理规定，
规定要求核对
-/
def check_7453f5508b8e_15 : Rule := ⟨.provisions, "游客", "遵守", "景区管理规定", []⟩
theorem rule_7453f5508b8e_15 (e : Evidence) :
    review check_7453f5508b8e_15 e = .unmet ↔ gap check_7453f5508b8e_15 e :=
  gap_iff check_7453f5508b8e_15 e
example : tests check_7453f5508b8e_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
