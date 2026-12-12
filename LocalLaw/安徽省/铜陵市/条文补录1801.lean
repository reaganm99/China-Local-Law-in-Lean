import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_18a350655311_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_18a350655311_11 (e : Evidence) :
    review check_18a350655311_11 e = .missing ↔ gap check_18a350655311_11 e :=
  gap_iff check_18a350655311_11 e
example : tests check_18a350655311_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第八条（节选）　市、县（区）人民政府应当根据城市绿地系统规划，编制城市绿地系统年度建设计划，
依明示要求办理
-/
def check_118ab32d3244_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据城市绿地系统规划", "编制城市绿地系统年度建设计划"⟩
theorem rule_118ab32d3244_8 (e : Evidence) :
    review check_118ab32d3244_8 e = .missing ↔ gap check_118ab32d3244_8 e :=
  gap_iff check_118ab32d3244_8 e
example : tests check_118ab32d3244_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第六条（节选）　城乡规划、发展改革、经信、财政（国资）、科技、住房建设、国土资源、环境保护、公安、城市管理、人防、档案管理等有关部门，应当按照各自职责，共同做好工业遗产保护与利用工作。
依明示要求办理
-/
def check_6215f8bd69db_6 : Rule := ⟨"城乡规划、发展改革、经信、财政（国资）、科技、住房建设、国土资源、环境保护、公安、城市管理、人防、档案管理等有关部门，", .instruction, "按照各自职责", "共同做好工业遗产保护与利用工作"⟩
theorem rule_6215f8bd69db_6 (e : Evidence) :
    review check_6215f8bd69db_6 e = .missing ↔ gap check_6215f8bd69db_6 e :=
  gap_iff check_6215f8bd69db_6 e
example : tests check_6215f8bd69db_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第六条（节选）　国家机关、人民团体、企事业单位、基层群众性自治组织以及其他组织应当结合自身实际，积极支持和参与文明行为促进工作。
结合特定情况办理
-/
def check_96e99a09e514_6 : Rule := ⟨"国家机关、人民团体、企事业单位、基层群众性自治组织以及其他组织", .consider, "结合自身实际", "积极支持和参与文明行为促进工作"⟩
theorem rule_96e99a09e514_6 (e : Evidence) :
    review check_96e99a09e514_6 e = .missing ↔ gap check_96e99a09e514_6 e :=
  gap_iff check_96e99a09e514_6 e
example : tests check_96e99a09e514_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二十五条（节选）　市和县、区人民政府应当按照有关技术标准和规范，组织建设与生活垃圾分类管理相适应的转运站点，
依明示要求办理
-/
def check_31ab88d00845_25 : Rule := ⟨"市和县、区人民政府", .instruction, "按照有关技术标准和规范", "组织建设与生活垃圾分类管理相适应的转运站点"⟩
theorem rule_31ab88d00845_25 (e : Evidence) :
    review check_31ab88d00845_25 e = .missing ↔ gap check_31ab88d00845_25 e :=
  gap_iff check_31ab88d00845_25 e
example : tests check_31ab88d00845_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
