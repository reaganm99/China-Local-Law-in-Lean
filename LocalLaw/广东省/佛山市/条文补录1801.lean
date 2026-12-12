import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十二条（节选）　市、区工商业联合会应当按照法律、法规和章程规定，协助政府开展服务，
依明示要求办理
-/
def check_72e00d8bb50e_22 : Rule := ⟨"市、区工商业联合会", .instruction, "按照法律、法规和章程规定", "协助政府开展服务"⟩
theorem rule_72e00d8bb50e_22 (e : Evidence) :
    review check_72e00d8bb50e_22 e = .missing ↔ gap check_72e00d8bb50e_22 e :=
  gap_iff check_72e00d8bb50e_22 e
example : tests check_72e00d8bb50e_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十四条（节选）　市、区人民政府有关部门应当根据不文明行为重点治理工作方案，明确各自的工作任务、期限及工作目标等，
依明示要求办理
-/
def check_8449a2a20fc1_34 : Rule := ⟨"市、区人民政府有关部门", .instruction, "根据不文明行为重点治理工作方案", "明确各自的工作任务、期限及工作目标等"⟩
theorem rule_8449a2a20fc1_34 (e : Evidence) :
    review check_8449a2a20fc1_34 e = .missing ↔ gap check_8449a2a20fc1_34 e :=
  gap_iff check_8449a2a20fc1_34 e
example : tests check_8449a2a20fc1_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十五条（节选）　市、区人民政府应当按照不文明行为重点治理工作方案要求，建立健全治理协作和联动机制，
依明示要求办理
-/
def check_8449a2a20fc1_35 : Rule := ⟨"市、区人民政府", .instruction, "按照不文明行为重点治理工作方案要求", "建立健全治理协作和联动机制"⟩
theorem rule_8449a2a20fc1_35 (e : Evidence) :
    review check_8449a2a20fc1_35 e = .missing ↔ gap check_8449a2a20fc1_35 e :=
  gap_iff check_8449a2a20fc1_35 e
example : tests check_8449a2a20fc1_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第五条（节选）　市、区人民政府负责残疾人保障工作的机构应当按照各自职责，组织、协调、指导、督促人民政府有关部门做好残疾人保障工作。
依明示要求办理
-/
def check_ad368ed28607_5 : Rule := ⟨"市、区人民政府负责残疾人保障工作的机构", .instruction, "按照各自职责", "组织、协调、指导、督促人民政府有关部门做好残疾人保障工作"⟩
theorem rule_ad368ed28607_5 (e : Evidence) :
    review check_ad368ed28607_5 e = .missing ↔ gap check_ad368ed28607_5 e :=
  gap_iff check_ad368ed28607_5 e
example : tests check_ad368ed28607_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十四条（节选）　机构编制以及教育、财政、人力资源社会保障等部门应当结合本市实际，落实特殊教育教职人员编制标准，
结合特定情况办理
-/
def check_ad368ed28607_24 : Rule := ⟨"机构编制以及教育、财政、人力资源社会保障等部门", .consider, "结合本市实际", "落实特殊教育教职人员编制标准"⟩
theorem rule_ad368ed28607_24 (e : Evidence) :
    review check_ad368ed28607_24 e = .missing ↔ gap check_ad368ed28607_24 e :=
  gap_iff check_ad368ed28607_24 e
example : tests check_ad368ed28607_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第三十条（节选）　市、区人民政府应当根据流域生态环境功能需要，组织开展河涌水生态保护与修复，
根据实际情况办理
-/
def check_a0cb29cc9591_30 : Rule := ⟨"市、区人民政府", .circumstance, "根据流域生态环境功能需要", "组织开展河涌水生态保护与修复"⟩
theorem rule_a0cb29cc9591_30 (e : Evidence) :
    review check_a0cb29cc9591_30 e = .missing ↔ gap check_a0cb29cc9591_30 e :=
  gap_iff check_a0cb29cc9591_30 e
example : tests check_a0cb29cc9591_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
