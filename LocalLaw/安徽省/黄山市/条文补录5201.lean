import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第二十二条（节选）　在屯溪老街核心保护范围内开展民俗文化或者组织影视摄制、文艺表演等大型群众性活动，组织者或者主办单位应当制订活动实施方案，征求屯溪老街管理委员会意见，并依照有关法律、法规的规定办理相关手续。
两类引用要求核对
-/
def check_0a4f9a15755d_22 : Rule :=
  ⟨"在屯溪老街核心保护范围内开展民俗文化或者组织影视摄制、文艺表演等大型群众性活动，组织者或者主办单位应当制订活动实施方案，征求屯溪老街管理委员会意见，并", "依照有关法律、法规的规定", .laws, (some .regulations), "办理相关手续"⟩
theorem rule_0a4f9a15755d_22 (e : Evidence) :
    review check_0a4f9a15755d_22 e = .conforms ↔ aligned check_0a4f9a15755d_22 e :=
  aligned_iff check_0a4f9a15755d_22 e
example : tests check_0a4f9a15755d_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
