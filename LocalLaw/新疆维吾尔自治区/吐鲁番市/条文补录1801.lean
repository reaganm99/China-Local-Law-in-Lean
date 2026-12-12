import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第十九条（节选）　市、区（县）人民政府应当按照国家相关技术标准，规划建设建筑垃圾、废旧大家电等大件垃圾和生活垃圾的中转、消纳场所。
依明示要求办理
-/
def check_e4f296a0cd49_19 : Rule := ⟨"市、区（县）人民政府", .instruction, "按照国家相关技术标准", "规划建设建筑垃圾、废旧大家电等大件垃圾和生活垃圾的中转、消纳场所"⟩
theorem rule_e4f296a0cd49_19 (e : Evidence) :
    review check_e4f296a0cd49_19 e = .missing ↔ gap check_e4f296a0cd49_19 e :=
  gap_iff check_e4f296a0cd49_19 e
example : tests check_e4f296a0cd49_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十六条（节选）　国家机关、企事业单位、社会团体等应当结合自身特点，制定单位内部文明行为措施，
结合特定情况办理
-/
def check_830dcdfbbb1d_26 : Rule := ⟨"国家机关、企事业单位、社会团体等", .consider, "结合自身特点", "制定单位内部文明行为措施"⟩
theorem rule_830dcdfbbb1d_26 (e : Evidence) :
    review check_830dcdfbbb1d_26 e = .missing ↔ gap check_830dcdfbbb1d_26 e :=
  gap_iff check_830dcdfbbb1d_26 e
example : tests check_830dcdfbbb1d_26 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
