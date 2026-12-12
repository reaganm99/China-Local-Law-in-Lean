import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第三条（节选）　其他有关部门以及法律、法规授权的具有管理公共事务职能的单位应当按照职责分工，做好优化营商环境相关工作。
依明示要求办理
-/
def check_0d0b2a2cfba9_3 : Rule := ⟨"其他有关部门以及法律、法规授权的具有管理公共事务职能的单位", .instruction, "按照职责分工", "做好优化营商环境相关工作"⟩
theorem rule_0d0b2a2cfba9_3 (e : Evidence) :
    review check_0d0b2a2cfba9_3 e = .missing ↔ gap check_0d0b2a2cfba9_3 e :=
  gap_iff check_0d0b2a2cfba9_3 e
example : tests check_0d0b2a2cfba9_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第二十二条（节选）　地质灾害气象风险预警、山洪灾害预警发布后，自然资源、水行政、应急管理以及各有关部门应当按照职责分工，指导预警范围内的镇（街道）、村（社区）开展群测群防，
依明示要求办理
-/
def check_4ea2c4fcaf04_22 : Rule := ⟨"地质灾害气象风险预警、山洪灾害预警发布后，自然资源、水行政、应急管理以及各有关部门", .instruction, "按照职责分工", "指导预警范围内的镇（街道）、村（社区）开展群测群防"⟩
theorem rule_4ea2c4fcaf04_22 (e : Evidence) :
    review check_4ea2c4fcaf04_22 e = .missing ↔ gap check_4ea2c4fcaf04_22 e :=
  gap_iff check_4ea2c4fcaf04_22 e
example : tests check_4ea2c4fcaf04_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第八条（节选）　市、县级人民政府水行政部门应当按照河道采砂规划编制年度采砂计划，征求同级自然资源、交通运输、农业农村、生态环境、海事、航道等部门意见，
依明示要求办理
-/
def check_bb723ed03acb_8 : Rule := ⟨"市、县级人民政府水行政部门", .instruction, "按照河道采砂规划编制年度采砂计划", "征求同级自然资源、交通运输、农业农村、生态环境、海事、航道等部门意见"⟩
theorem rule_bb723ed03acb_8 (e : Evidence) :
    review check_bb723ed03acb_8 e = .missing ↔ gap check_bb723ed03acb_8 e :=
  gap_iff check_bb723ed03acb_8 e
example : tests check_bb723ed03acb_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
