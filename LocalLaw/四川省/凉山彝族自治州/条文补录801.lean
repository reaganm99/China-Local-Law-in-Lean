import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第三十一条（节选）　公安、司法行政、卫生健康、民政、人力资源社会保障、教育等部门应当根据各自职责，指导、支持、协助、参与相关工作。
职责分工事项
-/
def check_baacb5e44359_31 : Rule := ⟨.allocated, "公安、司法行政、卫生健康、民政、人力资源社会保障、教育等部门", "指导、支持、协助、参与相关工作"⟩
theorem rule_baacb5e44359_31 (x : Record) :
    assess check_baacb5e44359_31 x = .missing ↔
      x.inScope check_baacb5e44359_31.office check_baacb5e44359_31.matter = .yes ∧
      allocation check_baacb5e44359_31 x = .yes ∧ x.performed check_baacb5e44359_31.office check_baacb5e44359_31.matter = .no :=
  missing_iff _ _
example : tests check_baacb5e44359_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第九条（节选）　常务委员会法制工作委员会负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_c870e5fa9ef4_9 : Rule := ⟨.direct, "常务委员会法制工作委员会", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_c870e5fa9ef4_9 (x : Record) :
    assess check_c870e5fa9ef4_9 x = .missing ↔
      x.inScope check_c870e5fa9ef4_9.office check_c870e5fa9ef4_9.matter = .yes ∧
      allocation check_c870e5fa9ef4_9 x = .yes ∧ x.performed check_c870e5fa9ef4_9.office check_c870e5fa9ef4_9.matter = .no :=
  missing_iff _ _
example : tests check_c870e5fa9ef4_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第五条（节选）　自治州、县（市）艾滋病防治委员会负责协调、检查、指导本行政区域内的艾滋病防治工作。
直接负责事项
-/
def check_24060305691a_5 : Rule := ⟨.direct, "自治州、县（市）艾滋病防治委员会", "协调、检查、指导本行政区域内的艾滋病防治工作"⟩
theorem rule_24060305691a_5 (x : Record) :
    assess check_24060305691a_5 x = .missing ↔
      x.inScope check_24060305691a_5.office check_24060305691a_5.matter = .yes ∧
      allocation check_24060305691a_5 x = .yes ∧ x.performed check_24060305691a_5.office check_24060305691a_5.matter = .no :=
  missing_iff _ _
example : tests check_24060305691a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第二十一条（节选）　自治州、县（市）卫生健康部门负责组织实施安全套推广工作。
直接负责事项
-/
def check_24060305691a_21 : Rule := ⟨.direct, "自治州、县（市）卫生健康部门", "组织实施安全套推广工作"⟩
theorem rule_24060305691a_21 (x : Record) :
    assess check_24060305691a_21 x = .missing ↔
      x.inScope check_24060305691a_21.office check_24060305691a_21.matter = .yes ∧
      allocation check_24060305691a_21 x = .yes ∧ x.performed check_24060305691a_21.office check_24060305691a_21.matter = .no :=
  missing_iff _ _
example : tests check_24060305691a_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
