import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十八条（节选）　项目实施主体实施多地块并宗、更新后交易的，按照国家和自治区有关规定享受税费支持政策。
两类引用要求核对
-/
def check_cf8fad24ff9a_28 : Rule :=
  ⟨"项目实施主体实施多地块并宗、更新后交易的，", "按照国家和自治区有关规定", .national, (some .regional), "享受税费支持政策"⟩
theorem rule_cf8fad24ff9a_28 (e : Evidence) :
    review check_cf8fad24ff9a_28 e = .conforms ↔ aligned check_cf8fad24ff9a_28 e :=
  aligned_iff check_cf8fad24ff9a_28 e
example : tests check_cf8fad24ff9a_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
