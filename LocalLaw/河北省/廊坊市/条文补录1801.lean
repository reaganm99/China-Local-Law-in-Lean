import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当按照城乡规划要求和环境卫生设置标准，加强公共设施建设和管理；
依明示要求办理
-/
def check_e6dcb20bf463_55 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照城乡规划要求和环境卫生设置标准", "加强公共设施建设和管理"⟩
theorem rule_e6dcb20bf463_55 (e : Evidence) :
    review check_e6dcb20bf463_55 e = .missing ↔ gap check_e6dcb20bf463_55 e :=
  gap_iff check_e6dcb20bf463_55 e
example : tests check_e6dcb20bf463_55 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十一条（节选）　县（市、区）人民政府和乡镇人民政府应当按照国家和省有关规定，统筹城乡绿化、特色田园乡村、旅游乡村建设，
依明示要求办理
-/
def check_3fee6be7c462_31 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府", .instruction, "按照国家和省有关规定", "统筹城乡绿化、特色田园乡村、旅游乡村建设"⟩
theorem rule_3fee6be7c462_31 (e : Evidence) :
    review check_3fee6be7c462_31 e = .missing ↔ gap check_3fee6be7c462_31 e :=
  gap_iff check_3fee6be7c462_31 e
example : tests check_3fee6be7c462_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十七条（节选）　交通运输、文化广电和旅游、农业农村、乡村振兴等部门和乡镇人民政府，应当结合农村公路实际，整合农村公路沿线服务设施和服务资源，
结合特定情况办理
-/
def check_3fee6be7c462_37 : Rule := ⟨"交通运输、文化广电和旅游、农业农村、乡村振兴等部门和乡镇人民政府，", .consider, "结合农村公路实际", "整合农村公路沿线服务设施和服务资源"⟩
theorem rule_3fee6be7c462_37 (e : Evidence) :
    review check_3fee6be7c462_37 e = .missing ↔ gap check_3fee6be7c462_37 e :=
  gap_iff check_3fee6be7c462_37 e
example : tests check_3fee6be7c462_37 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第七条（节选）　国家机关、企业事业单位、人民团体、社会组织应当结合自身实际，积极支持、参与文明行为促进工作。
结合特定情况办理
-/
def check_f0b9aacd1562_7 : Rule := ⟨"国家机关、企业事业单位、人民团体、社会组织", .consider, "结合自身实际", "积极支持、参与文明行为促进工作"⟩
theorem rule_f0b9aacd1562_7 (e : Evidence) :
    review check_f0b9aacd1562_7 e = .missing ↔ gap check_f0b9aacd1562_7 e :=
  gap_iff check_f0b9aacd1562_7 e
example : tests check_f0b9aacd1562_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
