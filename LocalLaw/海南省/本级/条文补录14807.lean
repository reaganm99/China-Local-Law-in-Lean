import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十八条（节选）　按照国家有关规定必须办理污染责任保险或者取得相应的财务担保的船舶，应当持有相应的电子或者纸质证明文件。
单类引用要求核对
-/
def check_3ea86ae5dc84_38 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "必须办理污染责任保险或者取得相应的财务担保的船舶，应当持有相应的电子或者纸质证明文件"⟩
theorem rule_3ea86ae5dc84_38 (e : Evidence) :
    review check_3ea86ae5dc84_38 e = .conforms ↔ aligned check_3ea86ae5dc84_38 e :=
  aligned_iff check_3ea86ae5dc84_38 e
example : tests check_3ea86ae5dc84_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
