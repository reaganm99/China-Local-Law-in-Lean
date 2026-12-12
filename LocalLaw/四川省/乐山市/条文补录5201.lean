import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十一条（节选）　修缮、保养不可移动文物，应当遵守不改变文物原状及其风貌的原则，按照有关法律、法规规定履行报批程序。
两类引用要求核对
-/
def check_6ddf28d3f5e0_11 : Rule :=
  ⟨"修缮、保养不可移动文物，应当遵守不改变文物原状及其风貌的原则，", "按照有关法律、法规规定", .laws, (some .regulations), "履行报批程序"⟩
theorem rule_6ddf28d3f5e0_11 (e : Evidence) :
    review check_6ddf28d3f5e0_11 e = .conforms ↔ aligned check_6ddf28d3f5e0_11 e :=
  aligned_iff check_6ddf28d3f5e0_11 e
example : tests check_6ddf28d3f5e0_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
