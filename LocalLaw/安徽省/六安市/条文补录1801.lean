import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第十条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_db41dffc243e_10 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_db41dffc243e_10 (e : Evidence) :
    review check_db41dffc243e_10 e = .missing ↔ gap check_db41dffc243e_10 e :=
  gap_iff check_db41dffc243e_10 e
example : tests check_db41dffc243e_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第二十一条（节选）　市、县（区）人民政府应当按照事权和支出责任相适应的原则，建立城市管理执法经费保障机制，
依明示要求办理
-/
def check_dd412df72c76_21 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照事权和支出责任相适应的原则", "建立城市管理执法经费保障机制"⟩
theorem rule_dd412df72c76_21 (e : Evidence) :
    review check_dd412df72c76_21 e = .missing ↔ gap check_dd412df72c76_21 e :=
  gap_iff check_dd412df72c76_21 e
example : tests check_dd412df72c76_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
