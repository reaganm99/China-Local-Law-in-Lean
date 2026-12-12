import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第十六条（节选）　自治州人民政府司法行政部门负责组织、协调、督促政府各相关部门落实立法规划、立法计划。
直接负责事项
-/
def check_210033aa5c82_16 : Rule := ⟨.direct, "自治州人民政府司法行政部门", "组织、协调、督促政府各相关部门落实立法规划、立法计划"⟩
theorem rule_210033aa5c82_16 (x : Record) :
    assess check_210033aa5c82_16 x = .missing ↔
      x.inScope check_210033aa5c82_16.office check_210033aa5c82_16.matter = .yes ∧
      allocation check_210033aa5c82_16 x = .yes ∧ x.performed check_210033aa5c82_16.office check_210033aa5c82_16.matter = .no :=
  missing_iff _ _
example : tests check_210033aa5c82_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
