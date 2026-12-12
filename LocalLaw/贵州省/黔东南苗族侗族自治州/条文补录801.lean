import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第六条（节选）　自治州人民代表大会各专门委员会负责有关法规案的审议工作；
直接负责事项
-/
def check_0e5a96aecc88_6 : Rule := ⟨.direct, "自治州人民代表大会各专门委员会", "有关法规案的审议工作"⟩
theorem rule_0e5a96aecc88_6 (x : Record) :
    assess check_0e5a96aecc88_6 x = .missing ↔
      x.inScope check_0e5a96aecc88_6.office check_0e5a96aecc88_6.matter = .yes ∧
      allocation check_0e5a96aecc88_6 x = .yes ∧ x.performed check_0e5a96aecc88_6.office check_0e5a96aecc88_6.matter = .no :=
  missing_iff _ _
example : tests check_0e5a96aecc88_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
