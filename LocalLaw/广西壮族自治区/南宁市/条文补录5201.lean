import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第十二条（节选）　历史文化街区申报、核定的条件和程序，依照国家、自治区的有关规定执行。
两类引用要求核对
-/
def check_341b2698eb44_12 : Rule :=
  ⟨"历史文化街区申报、核定的条件和程序，", "依照国家、自治区的有关规定", .national, (some .regional), "执行"⟩
theorem rule_341b2698eb44_12 (e : Evidence) :
    review check_341b2698eb44_12 e = .conforms ↔ aligned check_341b2698eb44_12 e :=
  aligned_iff check_341b2698eb44_12 e
example : tests check_341b2698eb44_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
