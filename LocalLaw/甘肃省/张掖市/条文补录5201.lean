import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第十八条（节选）　资源有偿使用费的征收、管理和使用按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_b7e42252e9a9_18 : Rule :=
  ⟨"资源有偿使用费的征收、管理和使用", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_b7e42252e9a9_18 (e : Evidence) :
    review check_b7e42252e9a9_18 e = .conforms ↔ aligned check_b7e42252e9a9_18 e :=
  aligned_iff check_b7e42252e9a9_18 e
example : tests check_b7e42252e9a9_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
