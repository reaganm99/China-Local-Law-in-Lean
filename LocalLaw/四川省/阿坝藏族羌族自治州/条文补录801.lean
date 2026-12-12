import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十一条（节选）　州、县(市)人民政府职能部门负责藏语言文字使用的监督和管理。
直接负责事项
-/
def check_13bff76714e9_11 : Rule := ⟨.direct, "州、县(市)人民政府职能部门", "藏语言文字使用的监督和管理"⟩
theorem rule_13bff76714e9_11 (x : Record) :
    assess check_13bff76714e9_11 x = .missing ↔
      x.inScope check_13bff76714e9_11.office check_13bff76714e9_11.matter = .yes ∧
      allocation check_13bff76714e9_11 x = .yes ∧ x.performed check_13bff76714e9_11.office check_13bff76714e9_11.matter = .no :=
  missing_iff _ _
example : tests check_13bff76714e9_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
