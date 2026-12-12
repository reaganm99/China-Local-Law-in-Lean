import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第二十七条（节选）　国家机关、企事业单位和社会组织应当根据本行业、本单位特点，制定文明行为规范，
根据实际情况办理
-/
def check_dddb7f1c173c_27 : Rule := ⟨"国家机关、企事业单位和社会组织", .circumstance, "根据本行业、本单位特点", "制定文明行为规范"⟩
theorem rule_dddb7f1c173c_27 (e : Evidence) :
    review check_dddb7f1c173c_27 e = .missing ↔ gap check_dddb7f1c173c_27 e :=
  gap_iff check_dddb7f1c173c_27 e
example : tests check_dddb7f1c173c_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第十七条（节选）　市、县（市）人民政府应当根据历史价值和现实状况，合理划定不可移动红色文化遗存的保护范围，
根据实际情况办理
-/
def check_a2f0d393d55a_17 : Rule := ⟨"市、县（市）人民政府", .circumstance, "根据历史价值和现实状况", "合理划定不可移动红色文化遗存的保护范围"⟩
theorem rule_a2f0d393d55a_17 (e : Evidence) :
    review check_a2f0d393d55a_17 e = .missing ↔ gap check_a2f0d393d55a_17 e :=
  gap_iff check_a2f0d393d55a_17 e
example : tests check_a2f0d393d55a_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第八条（节选）　黑龙江省东京城林业局有限公司应当按照省有关规定，加强施业区域内位于镜泊湖集水区域河湖的管理和保护。
依明示要求办理
-/
def check_7621443fc67e_8 : Rule := ⟨"黑龙江省东京城林业局有限公司", .instruction, "按照省有关规定", "加强施业区域内位于镜泊湖集水区域河湖的管理和保护"⟩
theorem rule_7621443fc67e_8 (e : Evidence) :
    review check_7621443fc67e_8 e = .missing ↔ gap check_7621443fc67e_8 e :=
  gap_iff check_7621443fc67e_8 e
example : tests check_7621443fc67e_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
