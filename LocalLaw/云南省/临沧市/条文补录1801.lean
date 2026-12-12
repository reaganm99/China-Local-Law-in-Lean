import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第十六条（节选）　项目建设单位在取得土地使用权后满6个月未开工建设，且建设项目用地具备绿化条件的，建设单位应当按照城市绿化行政主管部门的要求，进行简易绿化。
依明示要求办理
-/
def check_977cd93c1be2_16 : Rule := ⟨"项目建设单位在取得土地使用权后满6个月未开工建设，且建设项目用地具备绿化条件的，建设单位", .instruction, "按照城市绿化行政主管部门的要求", "进行简易绿化"⟩
theorem rule_977cd93c1be2_16 (e : Evidence) :
    review check_977cd93c1be2_16 e = .missing ↔ gap check_977cd93c1be2_16 e :=
  gap_iff check_977cd93c1be2_16 e
example : tests check_977cd93c1be2_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第五条（节选）　县（区）、乡（镇）人民政府、街道办事处应当按照国家和省有关标准，组织开展卫生县、卫生乡（镇）、卫生村（社区）、卫生先进单位创建活动和巩固提升活动。
依明示要求办理
-/
def check_4811a425e0f0_5 : Rule := ⟨"县（区）、乡（镇）人民政府、街道办事处", .instruction, "按照国家和省有关标准", "组织开展卫生县、卫生乡（镇）、卫生村（社区）、卫生先进单位创建活动和巩固提升活动"⟩
theorem rule_4811a425e0f0_5 (e : Evidence) :
    review check_4811a425e0f0_5 e = .missing ↔ gap check_4811a425e0f0_5 e :=
  gap_iff check_4811a425e0f0_5 e
example : tests check_4811a425e0f0_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第十五条（节选）　施工单位（含居民自建房）应当按照清洁施工要求，规范和加强施工管理，
依明示要求办理
-/
def check_4811a425e0f0_15 : Rule := ⟨"施工单位（含居民自建房）", .instruction, "按照清洁施工要求", "规范和加强施工管理"⟩
theorem rule_4811a425e0f0_15 (e : Evidence) :
    review check_4811a425e0f0_15 e = .missing ↔ gap check_4811a425e0f0_15 e :=
  gap_iff check_4811a425e0f0_15 e
example : tests check_4811a425e0f0_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
