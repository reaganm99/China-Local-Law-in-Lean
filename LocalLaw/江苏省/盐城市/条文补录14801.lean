import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五十六条（节选）　在相关领域实行综合行政执法，按照国家和省有关规定整合精简执法队伍，推进行政执法力量向基层延伸和下沉。
两类引用要求核对
-/
def check_6933ba02e798_56 : Rule :=
  ⟨"在相关领域实行综合行政执法，", "按照国家和省有关规定", .national, (some .provincial), "整合精简执法队伍，推进行政执法力量向基层延伸和下沉"⟩
theorem rule_6933ba02e798_56 (e : Evidence) :
    review check_6933ba02e798_56 e = .conforms ↔ aligned check_6933ba02e798_56 e :=
  aligned_iff check_6933ba02e798_56 e
example : tests check_6933ba02e798_56 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
