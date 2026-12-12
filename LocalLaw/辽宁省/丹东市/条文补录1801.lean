import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第九条（节选）　民政部门应当根据国土空间总体规划，编制养老服务设施专项规划。
依明示要求办理
-/
def check_76b65bc62918_9 : Rule := ⟨"民政部门", .instruction, "根据国土空间总体规划", "编制养老服务设施专项规划"⟩
theorem rule_76b65bc62918_9 (e : Evidence) :
    review check_76b65bc62918_9 e = .missing ↔ gap check_76b65bc62918_9 e :=
  gap_iff check_76b65bc62918_9 e
example : tests check_76b65bc62918_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当根据高温干旱防御、森林火险防控、生态修复、粮食安全保障、特色农业及经济作物防灾需要，做好人工影响天气工作的组织领导，
根据实际情况办理
-/
def check_a57559c58517_21 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据高温干旱防御、森林火险防控、生态修复、粮食安全保障、特色农业及经济作物防灾需要", "做好人工影响天气工作的组织领导"⟩
theorem rule_a57559c58517_21 (e : Evidence) :
    review check_a57559c58517_21 e = .missing ↔ gap check_a57559c58517_21 e :=
  gap_iff check_a57559c58517_21 e
example : tests check_a57559c58517_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十一条（节选）　市、县水行政主管部门应当根据区域防洪规划、河道整治规划，确定河道整治年度计划，
依明示要求办理
-/
def check_094012389146_21 : Rule := ⟨"市、县水行政主管部门", .instruction, "根据区域防洪规划、河道整治规划", "确定河道整治年度计划"⟩
theorem rule_094012389146_21 (e : Evidence) :
    review check_094012389146_21 e = .missing ↔ gap check_094012389146_21 e :=
  gap_iff check_094012389146_21 e
example : tests check_094012389146_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十七条（节选）　市、县水行政主管部门应当按照河道管理权限，拟订本行政区域内采砂作业船舶(机具)数量控制实施方案，
依明示要求办理
-/
def check_094012389146_37 : Rule := ⟨"市、县水行政主管部门", .instruction, "按照河道管理权限", "拟订本行政区域内采砂作业船舶(机具)数量控制实施方案"⟩
theorem rule_094012389146_37 (e : Evidence) :
    review check_094012389146_37 e = .missing ↔ gap check_094012389146_37 e :=
  gap_iff check_094012389146_37 e
example : tests check_094012389146_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
