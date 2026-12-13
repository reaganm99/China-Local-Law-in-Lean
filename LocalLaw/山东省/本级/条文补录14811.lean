import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十六条（节选）　国家、省重点港口建设项目和非经营性的航道、锚地、防波堤、航标、陆岛交通码头等港口公共基础设施建设用海，按照国家和省有关规定免缴或者减缴海域使用金。
两类引用要求核对
-/
def check_4d5da570eeed_26 : Rule :=
  ⟨"国家、省重点港口建设项目和非经营性的航道、锚地、防波堤、航标、陆岛交通码头等港口公共基础设施建设用海，", "按照国家和省有关规定", .national, (some .provincial), "免缴或者减缴海域使用金"⟩
theorem rule_4d5da570eeed_26 (e : Evidence) :
    review check_4d5da570eeed_26 e = .conforms ↔ aligned check_4d5da570eeed_26 e :=
  aligned_iff check_4d5da570eeed_26 e
example : tests check_4d5da570eeed_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
