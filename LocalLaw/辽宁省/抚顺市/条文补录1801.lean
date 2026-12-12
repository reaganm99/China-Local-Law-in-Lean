import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十三条（节选）　市、县（区）人民政府应当根据城市道路的等级、数量，合理安排城市道路养护、维修年度资金计划。
根据实际情况办理
-/
def check_2a502540e6cd_13 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据城市道路的等级、数量", "合理安排城市道路养护、维修年度资金计划"⟩
theorem rule_2a502540e6cd_13 (e : Evidence) :
    review check_2a502540e6cd_13 e = .missing ↔ gap check_2a502540e6cd_13 e :=
  gap_iff check_2a502540e6cd_13 e
example : tests check_2a502540e6cd_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第九条（节选）　既有排水设施应当按照排水规划要求，逐步实施雨水、污水分流改造。
依明示要求办理
-/
def check_dab99ad0a425_9 : Rule := ⟨"既有排水设施", .instruction, "按照排水规划要求", "逐步实施雨水、污水分流改造"⟩
theorem rule_dab99ad0a425_9 (e : Evidence) :
    review check_dab99ad0a425_9 e = .missing ↔ gap check_dab99ad0a425_9 e :=
  gap_iff check_dab99ad0a425_9 e
example : tests check_dab99ad0a425_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三十二条（节选）　市、县（区）人民政府应当根据生活垃圾分类专项规划，制定生活垃圾分类设施的年度建设计划，
依明示要求办理
-/
def check_5bd3e7a2b4f3_32 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据生活垃圾分类专项规划", "制定生活垃圾分类设施的年度建设计划"⟩
theorem rule_5bd3e7a2b4f3_32 (e : Evidence) :
    review check_5bd3e7a2b4f3_32 e = .missing ↔ gap check_5bd3e7a2b4f3_32 e :=
  gap_iff check_5bd3e7a2b4f3_32 e
example : tests check_5bd3e7a2b4f3_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
