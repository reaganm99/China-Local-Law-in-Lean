import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第十三条（节选）　市、县（市、区）人民政府应当按照属地管理、分级负责、全面覆盖、责任到人的原则，建立和完善市、县（市、区）、乡（镇）、街道办事处齐抓共管的大气生态环境管理机制。
依明示要求办理
-/
def check_d287388a737c_13 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照属地管理、分级负责、全面覆盖、责任到人的原则", "建立和完善市、县（市、区）、乡（镇）、街道办事处齐抓共管的大气生态环境管理机制"⟩
theorem rule_d287388a737c_13 (e : Evidence) :
    review check_d287388a737c_13 e = .missing ↔ gap check_d287388a737c_13 e :=
  gap_iff check_d287388a737c_13 e
example : tests check_d287388a737c_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十四条（节选）　市生态环境、港航管理等部门应当按照各自职责，加强对船舶污染物排放的监督和管理，
依明示要求办理
-/
def check_d287388a737c_24 : Rule := ⟨"市生态环境、港航管理等部门", .instruction, "按照各自职责", "加强对船舶污染物排放的监督和管理"⟩
theorem rule_d287388a737c_24 (e : Evidence) :
    review check_d287388a737c_24 e = .missing ↔ gap check_d287388a737c_24 e :=
  gap_iff check_d287388a737c_24 e
example : tests check_d287388a737c_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十五条（节选）　新建、改建、扩建城乡基础设施、居民小区等建设项目，应当按照海绵城市建设要求，同步规划建设雨水收集利用和污水处理回用设施，
依明示要求办理
-/
def check_15da487a9699_15 : Rule := ⟨"新建、改建、扩建城乡基础设施、居民小区等建设项目，", .instruction, "按照海绵城市建设要求", "同步规划建设雨水收集利用和污水处理回用设施"⟩
theorem rule_15da487a9699_15 (e : Evidence) :
    review check_15da487a9699_15 e = .missing ↔ gap check_15da487a9699_15 e :=
  gap_iff check_15da487a9699_15 e
example : tests check_15da487a9699_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十八条（节选）　市、贾鲁河流域县、区人民政府应当根据贾鲁河流域相关规划和航运发展需要，推进贾鲁河航道、港口建设，
根据实际情况办理
-/
def check_d6b620e80e3c_48 : Rule := ⟨"市、贾鲁河流域县、区人民政府", .circumstance, "根据贾鲁河流域相关规划和航运发展需要", "推进贾鲁河航道、港口建设"⟩
theorem rule_d6b620e80e3c_48 (e : Evidence) :
    review check_d6b620e80e3c_48 e = .missing ↔ gap check_d6b620e80e3c_48 e :=
  gap_iff check_d6b620e80e3c_48 e
example : tests check_d6b620e80e3c_48 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
