import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第十四条（节选）　江西阳际峰保护区区域内受损自然生态系统修复、生态廊道连通、重要栖息地恢复等应当坚持自然恢复为主，确有必要开展种群调控、树种更新等人工修复活动的，应当充分听取有关方面意见，按照国家和省有关规定制定科学合理的修复方案，由保护区管理机构组织实施。
两类引用要求核对
-/
def check_af16bb8c4a13_14 : Rule :=
  ⟨"江西阳际峰保护区区域内受损自然生态系统修复、生态廊道连通、重要栖息地恢复等应当坚持自然恢复为主，确有必要开展种群调控、树种更新等人工修复活动的，应当充分听取有关方面意见，", "按照国家和省有关规定", .national, (some .provincial), "制定科学合理的修复方案，由保护区管理机构组织实施"⟩
theorem rule_af16bb8c4a13_14 (e : Evidence) :
    review check_af16bb8c4a13_14 e = .conforms ↔ aligned check_af16bb8c4a13_14 e :=
  aligned_iff check_af16bb8c4a13_14 e
example : tests check_af16bb8c4a13_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
