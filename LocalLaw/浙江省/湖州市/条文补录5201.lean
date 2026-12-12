import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二十五条（节选）　发展和改革、生态环境部门应当按照国家和省的有关规定,推进用能权、排污权、碳排放权等环境权益市场化交易,支持金融机构创新环境权益质押金融产品。
两类引用要求核对
-/
def check_27125dec9468_25 : Rule :=
  ⟨"发展和改革、生态环境部门应当", "按照国家和省的有关规定", .national, (some .provincial), ",推进用能权、排污权、碳排放权等环境权益市场化交易,支持金融机构创新环境权益质押金融产品"⟩
theorem rule_27125dec9468_25 (e : Evidence) :
    review check_27125dec9468_25 e = .conforms ↔ aligned check_27125dec9468_25 e :=
  aligned_iff check_27125dec9468_25 e
example : tests check_27125dec9468_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
