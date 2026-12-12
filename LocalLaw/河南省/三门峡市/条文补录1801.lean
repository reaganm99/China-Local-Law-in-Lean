import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第十二条（节选）　县（市）、区人民政府文物主管部门应当根据文物普查、专项调查、考古发掘等结果，组织专家进行评审，
根据实际情况办理
-/
def check_249386732b22_12 : Rule := ⟨"县（市）、区人民政府文物主管部门", .circumstance, "根据文物普查、专项调查、考古发掘等结果", "组织专家进行评审"⟩
theorem rule_249386732b22_12 (e : Evidence) :
    review check_249386732b22_12 e = .missing ↔ gap check_249386732b22_12 e :=
  gap_iff check_249386732b22_12 e
example : tests check_249386732b22_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第十五条（节选）　市、县（市）、区人民政府文物主管部门应当根据不同文物的保护需要，制定仰韶文化遗址的具体保护措施，
根据实际情况办理
-/
def check_249386732b22_15 : Rule := ⟨"市、县（市）、区人民政府文物主管部门", .circumstance, "根据不同文物的保护需要", "制定仰韶文化遗址的具体保护措施"⟩
theorem rule_249386732b22_15 (e : Evidence) :
    review check_249386732b22_15 e = .missing ↔ gap check_249386732b22_15 e :=
  gap_iff check_249386732b22_15 e
example : tests check_249386732b22_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第九条（节选）　达到国家大气环境质量标准的县（市、区）人民政府应当按照国家、省、市的要求，制定大气环境质量持续改善措施。
依明示要求办理
-/
def check_6706978b09b5_9 : Rule := ⟨"达到国家大气环境质量标准的县（市、区）人民政府", .instruction, "按照国家、省、市的要求", "制定大气环境质量持续改善措施"⟩
theorem rule_6706978b09b5_9 (e : Evidence) :
    review check_6706978b09b5_9 e = .missing ↔ gap check_6706978b09b5_9 e :=
  gap_iff check_6706978b09b5_9 e
example : tests check_6706978b09b5_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十七条（节选）　市、县（市、区）人民政府应当按照国家和本省规定，制定本行政区域锅炉整治计划，
依明示要求办理
-/
def check_6706978b09b5_17 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家和本省规定", "制定本行政区域锅炉整治计划"⟩
theorem rule_6706978b09b5_17 (e : Evidence) :
    review check_6706978b09b5_17 e = .missing ↔ gap check_6706978b09b5_17 e :=
  gap_iff check_6706978b09b5_17 e
example : tests check_6706978b09b5_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第六条（节选）　市、县（市、区）人民政府及其部门应当按照职责和任务分工，做好文明行为促进工作。
依明示要求办理
-/
def check_dfe6c882ef56_6 : Rule := ⟨"市、县（市、区）人民政府及其部门", .instruction, "按照职责和任务分工", "做好文明行为促进工作"⟩
theorem rule_dfe6c882ef56_6 (e : Evidence) :
    review check_dfe6c882ef56_6 e = .missing ↔ gap check_dfe6c882ef56_6 e :=
  gap_iff check_dfe6c882ef56_6 e
example : tests check_dfe6c882ef56_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
