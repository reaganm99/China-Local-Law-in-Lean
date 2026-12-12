import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第十条（节选）　市、县（市）城乡规划主管部门应当依照城市、镇总体规划，组织编制城市核心区和中心地区、城市历史风貌地区、重要街道、滨水地区等重要地区的城市设计，
依明示要求办理
-/
def check_751fefcb07a5_10 : Rule := ⟨"市、县（市）城乡规划主管部门", .instruction, "依照城市、镇总体规划", "组织编制城市核心区和中心地区、城市历史风貌地区、重要街道、滨水地区等重要地区的城市设计"⟩
theorem rule_751fefcb07a5_10 (e : Evidence) :
    review check_751fefcb07a5_10 e = .missing ↔ gap check_751fefcb07a5_10 e :=
  gap_iff check_751fefcb07a5_10 e
example : tests check_751fefcb07a5_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第十八条（节选）　市人民政府应当依据国家、省技术标准和规范，制定适用于本市行政区域的有关日照、间距、退界等城乡规划指标技术标准和管理规定。
依明示要求办理
-/
def check_751fefcb07a5_18 : Rule := ⟨"市人民政府", .instruction, "依据国家、省技术标准和规范", "制定适用于本市行政区域的有关日照、间距、退界等城乡规划指标技术标准和管理规定"⟩
theorem rule_751fefcb07a5_18 (e : Evidence) :
    review check_751fefcb07a5_18 e = .missing ↔ gap check_751fefcb07a5_18 e :=
  gap_iff check_751fefcb07a5_18 e
example : tests check_751fefcb07a5_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第七条（节选）　市、县（市）、区人民政府应当按照国家、省有关标准和规范，加强政务服务中心、便民服务中心（站）建设和适老化、适残化等无障碍改造，
依明示要求办理
-/
def check_c8ebe208d210_7 : Rule := ⟨"市、县（市）、区人民政府", .instruction, "按照国家、省有关标准和规范", "加强政务服务中心、便民服务中心（站）建设和适老化、适残化等无障碍改造"⟩
theorem rule_c8ebe208d210_7 (e : Evidence) :
    review check_c8ebe208d210_7 e = .missing ↔ gap check_c8ebe208d210_7 e :=
  gap_iff check_c8ebe208d210_7 e
example : tests check_c8ebe208d210_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十条（节选）　市、县（市）、区人民政府应当按照有关规定，推动公共教育、劳动就业、社会保险、医疗卫生、养老服务、社会服务、户籍管理等领域群众经常办理且基层能够有效承接的政务服务事项，
依明示要求办理
-/
def check_c8ebe208d210_20 : Rule := ⟨"市、县（市）、区人民政府", .instruction, "按照有关规定", "推动公共教育、劳动就业、社会保险、医疗卫生、养老服务、社会服务、户籍管理等领域群众经常办理且基层能够有效承接的政务服务事项"⟩
theorem rule_c8ebe208d210_20 (e : Evidence) :
    review check_c8ebe208d210_20 e = .missing ↔ gap check_c8ebe208d210_20 e :=
  gap_iff check_c8ebe208d210_20 e
example : tests check_c8ebe208d210_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第十八条（节选）　市、贾鲁河流域县级人民政府农业农村部门和其他有关部门应当根据流域内农业生产需要，推广使用安全、高效、低毒、低残留农药和全生物降解农用地膜，
根据实际情况办理
-/
def check_603d82e533de_18 : Rule := ⟨"市、贾鲁河流域县级人民政府农业农村部门和其他有关部门", .circumstance, "根据流域内农业生产需要", "推广使用安全、高效、低毒、低残留农药和全生物降解农用地膜"⟩
theorem rule_603d82e533de_18 (e : Evidence) :
    review check_603d82e533de_18 e = .missing ↔ gap check_603d82e533de_18 e :=
  gap_iff check_603d82e533de_18 e
example : tests check_603d82e533de_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第十九条（节选）　市、贾鲁河流域县级人民政府应当根据贾鲁河流域相关规划和航运发展需要，推进航道体系建设。
根据实际情况办理
-/
def check_603d82e533de_19 : Rule := ⟨"市、贾鲁河流域县级人民政府", .circumstance, "根据贾鲁河流域相关规划和航运发展需要", "推进航道体系建设"⟩
theorem rule_603d82e533de_19 (e : Evidence) :
    review check_603d82e533de_19 e = .missing ↔ gap check_603d82e533de_19 e :=
  gap_iff check_603d82e533de_19 e
example : tests check_603d82e533de_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十三条（节选）　实行集中供热的新建民用建筑和进行节能改造的既有民用建筑，应当按照国家有关规定，安装用热计量装置、室内温度调控装置和供热系统调控装置。
依明示要求办理
-/
def check_c1de39ad20a4_13 : Rule := ⟨"实行集中供热的新建民用建筑和进行节能改造的既有民用建筑，", .instruction, "按照国家有关规定", "安装用热计量装置、室内温度调控装置和供热系统调控装置"⟩
theorem rule_c1de39ad20a4_13 (e : Evidence) :
    review check_c1de39ad20a4_13 e = .missing ↔ gap check_c1de39ad20a4_13 e :=
  gap_iff check_c1de39ad20a4_13 e
example : tests check_c1de39ad20a4_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
