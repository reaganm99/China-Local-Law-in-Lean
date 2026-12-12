import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第七条（节选）　保护南朝陵墓石刻，应当按照不改变文物原状和最小干预的原则，统筹做好抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护，
依明示要求办理
-/
def check_c90b427a2c0c_7 : Rule := ⟨"保护南朝陵墓石刻，", .instruction, "按照不改变文物原状和最小干预的原则", "统筹做好抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护"⟩
theorem rule_c90b427a2c0c_7 (e : Evidence) :
    review check_c90b427a2c0c_7 e = .missing ↔ gap check_c90b427a2c0c_7 e :=
  gap_iff check_c90b427a2c0c_7 e
example : tests check_c90b427a2c0c_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二十六条（节选）　县级市（区）人民政府应当依据保护规划的要求，组织建设和完善有关道路、供水、排水、供电、环卫、消防等基础设施。
依明示要求办理
-/
def check_cb9e1d1b3a21_26 : Rule := ⟨"县级市（区）人民政府", .instruction, "依据保护规划的要求", "组织建设和完善有关道路、供水、排水、供电、环卫、消防等基础设施"⟩
theorem rule_cb9e1d1b3a21_26 (e : Evidence) :
    review check_cb9e1d1b3a21_26 e = .missing ↔ gap check_cb9e1d1b3a21_26 e :=
  gap_iff check_cb9e1d1b3a21_26 e
example : tests check_cb9e1d1b3a21_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第五条（节选）　有关部门、社会团体和具有管理公共事务职能的组织应当按照各自职责，共同做好文明行为促进工作。
依明示要求办理
-/
def check_a13ccf2e9f5c_5 : Rule := ⟨"有关部门、社会团体和具有管理公共事务职能的组织", .instruction, "按照各自职责", "共同做好文明行为促进工作"⟩
theorem rule_a13ccf2e9f5c_5 (e : Evidence) :
    review check_a13ccf2e9f5c_5 e = .missing ↔ gap check_a13ccf2e9f5c_5 e :=
  gap_iff check_a13ccf2e9f5c_5 e
example : tests check_a13ccf2e9f5c_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第二十二条（节选）　市、县级市（区）精神文明建设机构应当根据本行政区域内文明行为促进工作的现状和目标，提出重点治理总体方案，
根据实际情况办理
-/
def check_a13ccf2e9f5c_22 : Rule := ⟨"市、县级市（区）精神文明建设机构", .circumstance, "根据本行政区域内文明行为促进工作的现状和目标", "提出重点治理总体方案"⟩
theorem rule_a13ccf2e9f5c_22 (e : Evidence) :
    review check_a13ccf2e9f5c_22 e = .missing ↔ gap check_a13ccf2e9f5c_22 e :=
  gap_iff check_a13ccf2e9f5c_22 e
example : tests check_a13ccf2e9f5c_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第九条（节选）　市、县级市（区）人民政府应当按照河湖岸线保护规划、修复规范和指标的要求，制定并组织实施河湖岸线修复计划，
依明示要求办理
-/
def check_1fdde00d4b74_9 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照河湖岸线保护规划、修复规范和指标的要求", "制定并组织实施河湖岸线修复计划"⟩
theorem rule_1fdde00d4b74_9 (e : Evidence) :
    review check_1fdde00d4b74_9 e = .missing ↔ gap check_1fdde00d4b74_9 e :=
  gap_iff check_1fdde00d4b74_9 e
example : tests check_1fdde00d4b74_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第十条（节选）　市、县级市（区）水行政主管部门应当按照管理权限，提出生态流量管理重点河道名录，
依明示要求办理
-/
def check_1fdde00d4b74_10 : Rule := ⟨"市、县级市（区）水行政主管部门", .instruction, "按照管理权限", "提出生态流量管理重点河道名录"⟩
theorem rule_1fdde00d4b74_10 (e : Evidence) :
    review check_1fdde00d4b74_10 e = .missing ↔ gap check_1fdde00d4b74_10 e :=
  gap_iff check_1fdde00d4b74_10 e
example : tests check_1fdde00d4b74_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
