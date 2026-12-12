import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十三条（节选）　山体修复治理前，山体修复治理责任主体应当依据山体保护规划和相关设计规范、技术标准，编制包括地质环境监测、灾害治理、水土保持、生态修复以及修复期限等内容的山体修复治理方案。
依明示要求办理
-/
def check_ff7e433215ed_23 : Rule := ⟨"山体修复治理前，山体修复治理责任主体", .instruction, "依据山体保护规划和相关设计规范、技术标准", "编制包括地质环境监测、灾害治理、水土保持、生态修复以及修复期限等内容的山体修复治理方案"⟩
theorem rule_ff7e433215ed_23 (e : Evidence) :
    review check_ff7e433215ed_23 e = .missing ↔ gap check_ff7e433215ed_23 e :=
  gap_iff check_ff7e433215ed_23 e
example : tests check_ff7e433215ed_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第十六条（节选）　市、县（市）市容和环境卫生行政主管部门应当按照城市照明专项规划，制定景观照明设施管理规定，
依明示要求办理
-/
def check_54cd20e80166_16 : Rule := ⟨"市、县（市）市容和环境卫生行政主管部门", .instruction, "按照城市照明专项规划", "制定景观照明设施管理规定"⟩
theorem rule_54cd20e80166_16 (e : Evidence) :
    review check_54cd20e80166_16 e = .missing ↔ gap check_54cd20e80166_16 e :=
  gap_iff check_54cd20e80166_16 e
example : tests check_54cd20e80166_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十四条（节选）　市、县（市、区）市容和环境卫生行政主管部门应当按照环境卫生专项规划，统筹安排城市垃圾的收集、处置，
依明示要求办理
-/
def check_54cd20e80166_34 : Rule := ⟨"市、县（市、区）市容和环境卫生行政主管部门", .instruction, "按照环境卫生专项规划", "统筹安排城市垃圾的收集、处置"⟩
theorem rule_54cd20e80166_34 (e : Evidence) :
    review check_54cd20e80166_34 e = .missing ↔ gap check_54cd20e80166_34 e :=
  gap_iff check_54cd20e80166_34 e
example : tests check_54cd20e80166_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
