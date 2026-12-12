import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文节选
第九条（节选）　重大节庆活动需要举办焰火晚会或者其他大型焰火燃放活动的，按照国家有关规定执行。
单类引用要求核对
-/
def check_6699d9b01e21_9 : Rule :=
  ⟨"重大节庆活动需要举办焰火晚会或者其他大型焰火燃放活动的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_6699d9b01e21_9 (e : Evidence) :
    review check_6699d9b01e21_9 e = .conforms ↔ aligned check_6699d9b01e21_9 e :=
  aligned_iff check_6699d9b01e21_9 e
example : tests check_6699d9b01e21_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
