import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第七条（节选）　市、县（市、区）人民政府应当根据停车场的建设需求，加大对停车场建设的资金投入，
根据实际情况办理
-/
def check_566527715ce2_7 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据停车场的建设需求", "加大对停车场建设的资金投入"⟩
theorem rule_566527715ce2_7 (e : Evidence) :
    review check_566527715ce2_7 e = .missing ↔ gap check_566527715ce2_7 e :=
  gap_iff check_566527715ce2_7 e
example : tests check_566527715ce2_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第九条（节选）　市、清水河流域县（区）人民政府应当按照水土保持规划，采取封育保护、自然修复等措施，
依明示要求办理
-/
def check_53c37b4b4f46_9 : Rule := ⟨"市、清水河流域县（区）人民政府", .instruction, "按照水土保持规划", "采取封育保护、自然修复等措施"⟩
theorem rule_53c37b4b4f46_9 (e : Evidence) :
    review check_53c37b4b4f46_9 e = .missing ↔ gap check_53c37b4b4f46_9 e :=
  gap_iff check_53c37b4b4f46_9 e
example : tests check_53c37b4b4f46_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
