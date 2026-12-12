import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第七条（节选）　县级以上人民政府应当按照产生者付费原则，建立健全生活垃圾处理收费制度，
依明示要求办理
-/
def check_df16c6745c49_7 : Rule := ⟨"县级以上人民政府", .instruction, "按照产生者付费原则", "建立健全生活垃圾处理收费制度"⟩
theorem rule_df16c6745c49_7 (e : Evidence) :
    review check_df16c6745c49_7 e = .missing ↔ gap check_df16c6745c49_7 e :=
  gap_iff check_df16c6745c49_7 e
example : tests check_df16c6745c49_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
