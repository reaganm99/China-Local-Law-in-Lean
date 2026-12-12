import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第五条（节选）　市人民政府应当按照以块为主、条块结合的原则，依法编制市、越城区人民政府以及市有关行政主管部门有关古城保护利用的权力清单和责任清单并向社会公布。
依明示要求办理
-/
def check_d94837381a7b_5 : Rule := ⟨"市人民政府", .instruction, "按照以块为主、条块结合的原则", "依法编制市、越城区人民政府以及市有关行政主管部门有关古城保护利用的权力清单和责任清单并向社会公布"⟩
theorem rule_d94837381a7b_5 (e : Evidence) :
    review check_d94837381a7b_5 e = .missing ↔ gap check_d94837381a7b_5 e :=
  gap_iff check_d94837381a7b_5 e
example : tests check_d94837381a7b_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第十三条（节选）　各级人民政府和有关部门应当按照数字化发展要求，完善基层社会治理数据归集共享机制，
依明示要求办理
-/
def check_c7873ffdece3_13 : Rule := ⟨"各级人民政府和有关部门", .instruction, "按照数字化发展要求", "完善基层社会治理数据归集共享机制"⟩
theorem rule_c7873ffdece3_13 (e : Evidence) :
    review check_c7873ffdece3_13 e = .missing ↔ gap check_c7873ffdece3_13 e :=
  gap_iff check_c7873ffdece3_13 e
example : tests check_c7873ffdece3_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十二条（节选）　市和县（市、区）人民政府应当根据当地水资源状况制定和实施区域分质供水规划，推进分质供水工程和管网建设，
依明示要求办理
-/
def check_28af1bb4ab61_12 : Rule := ⟨"市和县（市、区）人民政府", .instruction, "根据当地水资源状况制定和实施区域分质供水规划", "推进分质供水工程和管网建设"⟩
theorem rule_28af1bb4ab61_12 (e : Evidence) :
    review check_28af1bb4ab61_12 e = .missing ↔ gap check_28af1bb4ab61_12 e :=
  gap_iff check_28af1bb4ab61_12 e
example : tests check_28af1bb4ab61_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
