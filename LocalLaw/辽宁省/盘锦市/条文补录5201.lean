import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十一条（节选）　根据国家和省有关规定，逐步推行重点大气污染物排污权交易和碳排放权交易。
两类引用要求核对
-/
def check_cd7a6bbd4b11_11 : Rule :=
  ⟨"", "根据国家和省有关规定", .national, (some .provincial), "逐步推行重点大气污染物排污权交易和碳排放权交易"⟩
theorem rule_cd7a6bbd4b11_11 (e : Evidence) :
    review check_cd7a6bbd4b11_11 e = .conforms ↔ aligned check_cd7a6bbd4b11_11 e :=
  aligned_iff check_cd7a6bbd4b11_11 e
example : tests check_cd7a6bbd4b11_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第二十条（节选）　对现有水泥、化工、石化等重点行业项目，按照国家和省有关规定开展清洁生产审核。
两类引用要求核对
-/
def check_cd7a6bbd4b11_20 : Rule :=
  ⟨"对现有水泥、化工、石化等重点行业项目，", "按照国家和省有关规定", .national, (some .provincial), "开展清洁生产审核"⟩
theorem rule_cd7a6bbd4b11_20 (e : Evidence) :
    review check_cd7a6bbd4b11_20 e = .conforms ↔ aligned check_cd7a6bbd4b11_20 e :=
  aligned_iff check_cd7a6bbd4b11_20 e
example : tests check_cd7a6bbd4b11_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第二十四条（节选）　需要出境或者入境运输遗体、骸骨的，按照国家有关规定执行。
单类引用要求核对
-/
def check_dad7e0fe9aa0_24 : Rule :=
  ⟨"需要出境或者入境运输遗体、骸骨的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_dad7e0fe9aa0_24 (e : Evidence) :
    review check_dad7e0fe9aa0_24 e = .conforms ↔ aligned check_dad7e0fe9aa0_24 e :=
  aligned_iff check_dad7e0fe9aa0_24 e
example : tests check_dad7e0fe9aa0_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
