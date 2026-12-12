import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第十一条（节选）　城市绿化工程的设计、施工、监理等，应当遵守相关法律、法规的规定，
规定要求核对
-/
def check_82f56865cb01_11 : Rule := ⟨.provisions, "城市绿化工程的设计、施工、监理等，", "遵守", "相关法律、法规的规定", []⟩
theorem rule_82f56865cb01_11 (e : Evidence) :
    review check_82f56865cb01_11 e = .unmet ↔ gap check_82f56865cb01_11 e :=
  gap_iff check_82f56865cb01_11 e
example : tests check_82f56865cb01_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
