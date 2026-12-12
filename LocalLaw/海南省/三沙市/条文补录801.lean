import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第五条（节选）　市人民政府水行政主管部门负责西沙群岛水资源的统一管理和监督工作。
直接负责事项
-/
def check_625b6affa2c4_5 : Rule := ⟨.direct, "市人民政府水行政主管部门", "西沙群岛水资源的统一管理和监督工作"⟩
theorem rule_625b6affa2c4_5 (x : Record) :
    assess check_625b6affa2c4_5 x = .missing ↔
      x.inScope check_625b6affa2c4_5.office check_625b6affa2c4_5.matter = .yes ∧
      allocation check_625b6affa2c4_5 x = .yes ∧ x.performed check_625b6affa2c4_5.office check_625b6affa2c4_5.matter = .no :=
  missing_iff _ _
example : tests check_625b6affa2c4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
