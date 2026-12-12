import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第七条（节选）　体育设施的规划和建设应当根据本行政区域经济社会发展水平、人口结构、环境条件以及体育事业发展需要，遵循配置均衡、规模适当、方便实用、安全合理的原则，
根据实际情况办理
-/
def check_00e1b4ab477f_7 : Rule := ⟨"体育设施的规划和建设", .circumstance, "根据本行政区域经济社会发展水平、人口结构、环境条件以及体育事业发展需要", "遵循配置均衡、规模适当、方便实用、安全合理的原则"⟩
theorem rule_00e1b4ab477f_7 (e : Evidence) :
    review check_00e1b4ab477f_7 e = .missing ↔ gap check_00e1b4ab477f_7 e :=
  gap_iff check_00e1b4ab477f_7 e
example : tests check_00e1b4ab477f_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第十三条（节选）　经验收合格投入使用的公共体育设施，建设单位应当按照权责一致的原则，明确管理主体并完善资产管理手续。
依明示要求办理
-/
def check_00e1b4ab477f_13 : Rule := ⟨"经验收合格投入使用的公共体育设施，建设单位", .instruction, "按照权责一致的原则", "明确管理主体并完善资产管理手续"⟩
theorem rule_00e1b4ab477f_13 (e : Evidence) :
    review check_00e1b4ab477f_13 e = .missing ↔ gap check_00e1b4ab477f_13 e :=
  gap_iff check_00e1b4ab477f_13 e
example : tests check_00e1b4ab477f_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第五条（节选）　市、县级人民政府应当根据本辖区人口分布、医疗机构建设发展趋势、中心血站、中心血库采供血实际情况，制定年度献血计划并协调相关职能部门组织实施。
根据实际情况办理
-/
def check_05b12bb88ba2_5 : Rule := ⟨"市、县级人民政府", .circumstance, "根据本辖区人口分布、医疗机构建设发展趋势、中心血站、中心血库采供血实际情况", "制定年度献血计划并协调相关职能部门组织实施"⟩
theorem rule_05b12bb88ba2_5 (e : Evidence) :
    review check_05b12bb88ba2_5 e = .missing ↔ gap check_05b12bb88ba2_5 e :=
  gap_iff check_05b12bb88ba2_5 e
example : tests check_05b12bb88ba2_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
