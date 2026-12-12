import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十二条（节选）　在通航水域内从事水上游览、客运经营活动的船舶，应当按照国家有关规定取得经营许可，并按照核定的航线或者在划定的水域范围内行驶。
单类引用要求核对
-/
def check_d8893af754f2_42 : Rule :=
  ⟨"在通航水域内从事水上游览、客运经营活动的船舶，应当", "按照国家有关规定", .national, none, "取得经营许可，并按照核定的航线或者在划定的水域范围内行驶"⟩
theorem rule_d8893af754f2_42 (e : Evidence) :
    review check_d8893af754f2_42 e = .conforms ↔ aligned check_d8893af754f2_42 e :=
  aligned_iff check_d8893af754f2_42 e
example : tests check_d8893af754f2_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
