import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第五条（节选）　自治州人民代表大会法制委员会负责法规草案的统一审议工作；
直接负责事项
-/
def check_e170ceb835b4_5 : Rule := ⟨.direct, "自治州人民代表大会法制委员会", "法规草案的统一审议工作"⟩
theorem rule_e170ceb835b4_5 (x : Record) :
    assess check_e170ceb835b4_5 x = .missing ↔
      x.inScope check_e170ceb835b4_5.office check_e170ceb835b4_5.matter = .yes ∧
      allocation check_e170ceb835b4_5 x = .yes ∧ x.performed check_e170ceb835b4_5.office check_e170ceb835b4_5.matter = .no :=
  missing_iff _ _
example : tests check_e170ceb835b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十七条（节选）　常务委员会法制工作委员会负责立法规划和年度立法计划落实的组织、协调和督促工作。
直接负责事项
-/
def check_e170ceb835b4_17 : Rule := ⟨.direct, "常务委员会法制工作委员会", "立法规划和年度立法计划落实的组织、协调和督促工作"⟩
theorem rule_e170ceb835b4_17 (x : Record) :
    assess check_e170ceb835b4_17 x = .missing ↔
      x.inScope check_e170ceb835b4_17.office check_e170ceb835b4_17.matter = .yes ∧
      allocation check_e170ceb835b4_17 x = .yes ∧ x.performed check_e170ceb835b4_17.office check_e170ceb835b4_17.matter = .no :=
  missing_iff _ _
example : tests check_e170ceb835b4_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
