import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第五条（节选）　建设和管理自然保护区，应当坚持保护优先、统筹规划、科学管理、依法监督、永续利用的原则，
并列原则核对
-/
def check_345e838f8ecd_5 : Rule := ⟨.principles, "建设和管理自然保护区，", "坚持", "保护优先", ["统筹规划", "科学管理", "依法监督", "永续利用"]⟩
theorem rule_345e838f8ecd_5 (e : Evidence) :
    review check_345e838f8ecd_5 e = .unmet ↔ gap check_345e838f8ecd_5 e :=
  gap_iff check_345e838f8ecd_5 e
example : tests check_345e838f8ecd_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
