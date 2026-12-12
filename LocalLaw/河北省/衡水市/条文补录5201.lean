import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十条（节选）　安装、使用和维护固定电话、有线（数字）电视、宽带互联网，按照国家和省有关规定减免收费。
两类引用要求核对
-/
def check_43f60a68e5f4_40 : Rule :=
  ⟨"安装、使用和维护固定电话、有线（数字）电视、宽带互联网，", "按照国家和省有关规定", .national, (some .provincial), "减免收费"⟩
theorem rule_43f60a68e5f4_40 (e : Evidence) :
    review check_43f60a68e5f4_40 e = .conforms ↔ aligned check_43f60a68e5f4_40 e :=
  aligned_iff check_43f60a68e5f4_40 e
example : tests check_43f60a68e5f4_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
