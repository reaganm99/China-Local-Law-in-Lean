import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十九条（节选）　地下综合管廊、管沟按照国家和省有关规定实行有偿使用制度。
两类引用要求核对
-/
def check_3e4fb5724ef6_19 : Rule :=
  ⟨"地下综合管廊、管沟", "按照国家和省有关规定", .national, (some .provincial), "实行有偿使用制度"⟩
theorem rule_3e4fb5724ef6_19 (e : Evidence) :
    review check_3e4fb5724ef6_19 e = .conforms ↔ aligned check_3e4fb5724ef6_19 e :=
  aligned_iff check_3e4fb5724ef6_19 e
example : tests check_3e4fb5724ef6_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
