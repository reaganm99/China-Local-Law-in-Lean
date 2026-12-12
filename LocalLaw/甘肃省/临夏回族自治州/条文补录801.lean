import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四十八条（节选）　常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_33bf3bc0a0e0_48 : Rule := ⟨.direct, "常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_33bf3bc0a0e0_48 (x : Record) :
    assess check_33bf3bc0a0e0_48 x = .missing ↔
      x.inScope check_33bf3bc0a0e0_48.office check_33bf3bc0a0e0_48.matter = .yes ∧
      allocation check_33bf3bc0a0e0_48 x = .yes ∧ x.performed check_33bf3bc0a0e0_48.office check_33bf3bc0a0e0_48.matter = .no :=
  missing_iff _ _
example : tests check_33bf3bc0a0e0_48 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第五条（节选）　自治州房地产主管部门负责全州物业管理活动的统一监督管理工作。
直接负责事项
-/
def check_964f80f2700f_5 : Rule := ⟨.direct, "自治州房地产主管部门", "全州物业管理活动的统一监督管理工作"⟩
theorem rule_964f80f2700f_5 (x : Record) :
    assess check_964f80f2700f_5 x = .missing ↔
      x.inScope check_964f80f2700f_5.office check_964f80f2700f_5.matter = .yes ∧
      allocation check_964f80f2700f_5 x = .yes ∧ x.performed check_964f80f2700f_5.office check_964f80f2700f_5.matter = .no :=
  missing_iff _ _
example : tests check_964f80f2700f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
