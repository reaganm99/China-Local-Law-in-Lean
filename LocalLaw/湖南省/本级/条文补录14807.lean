import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十七条（节选）　属于招标范围的勘察、设计项目，应当按照国家和省的有关规定招标、投标。
两类引用要求核对
-/
def check_3a45e4edce13_17 : Rule :=
  ⟨"属于招标范围的勘察、设计项目，应当", "按照国家和省的有关规定", .national, (some .provincial), "招标、投标"⟩
theorem rule_3a45e4edce13_17 (e : Evidence) :
    review check_3a45e4edce13_17 e = .conforms ↔ aligned check_3a45e4edce13_17 e :=
  aligned_iff check_3a45e4edce13_17 e
example : tests check_3a45e4edce13_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
