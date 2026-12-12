import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第七条（节选）　市、县（区）人民政府应当根据实际情况，开展农用地土壤污染状况详查，
根据实际情况办理
-/
def check_14f6752e9731_7 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据实际情况", "开展农用地土壤污染状况详查"⟩
theorem rule_14f6752e9731_7 (e : Evidence) :
    review check_14f6752e9731_7 e = .missing ↔ gap check_14f6752e9731_7 e :=
  gap_iff check_14f6752e9731_7 e
example : tests check_14f6752e9731_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第七条（节选）　市、县（区）人民政府应当按照国家和本省大气污染防治目标要求，编制并公布实施大气环境质量持续改善计划，
依明示要求办理
-/
def check_63f46cd41419_7 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家和本省大气污染防治目标要求", "编制并公布实施大气环境质量持续改善计划"⟩
theorem rule_63f46cd41419_7 (e : Evidence) :
    review check_63f46cd41419_7 e = .missing ↔ gap check_63f46cd41419_7 e :=
  gap_iff check_63f46cd41419_7 e
example : tests check_63f46cd41419_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第九条（节选）　市、县（区）人民政府应当按照属地管理、分级负责、全面覆盖的原则，建立健全大气污染防治网格化监管机制，
依明示要求办理
-/
def check_63f46cd41419_9 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照属地管理、分级负责、全面覆盖的原则", "建立健全大气污染防治网格化监管机制"⟩
theorem rule_63f46cd41419_9 (e : Evidence) :
    review check_63f46cd41419_9 e = .missing ↔ gap check_63f46cd41419_9 e :=
  gap_iff check_63f46cd41419_9 e
example : tests check_63f46cd41419_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十四条（节选）　市、县（区）人民政府应当根据区域大气环境承载能力，调整产业结构，
根据实际情况办理
-/
def check_63f46cd41419_14 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据区域大气环境承载能力", "调整产业结构"⟩
theorem rule_63f46cd41419_14 (e : Evidence) :
    review check_63f46cd41419_14 e = .missing ↔ gap check_63f46cd41419_14 e :=
  gap_iff check_63f46cd41419_14 e
example : tests check_63f46cd41419_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第八条（节选）　芗城区、龙文区人民政府及所辖街道办事处、乡镇人民政府是市区内河管理责任单位，应当按照规定的职责，加强日常巡查，
依明示要求办理
-/
def check_f69eb893d04a_8 : Rule := ⟨"芗城区、龙文区人民政府及所辖街道办事处、乡镇人民政府是市区内河管理责任单位，", .instruction, "按照规定的职责", "加强日常巡查"⟩
theorem rule_f69eb893d04a_8 (e : Evidence) :
    review check_f69eb893d04a_8 e = .missing ↔ gap check_f69eb893d04a_8 e :=
  gap_iff check_f69eb893d04a_8 e
example : tests check_f69eb893d04a_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
