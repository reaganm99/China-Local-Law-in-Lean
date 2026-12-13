import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当根据论证、征求意见、听证、社会稳定风险评估等情况，在修改完善征收补偿方案后，按照国家和省的有关规定作出房屋征收决定。
机构身份与应办事项记录
-/
def check_054605e2efb7_22 : Rule :=
  ⟨"市和区、县（市）人民政府", "根据论证、征求意见、听证、社会稳定风险评估等情况，在修改完善征收补偿方案后，按照国家和省的有关规定作出房屋征收决定", .duty⟩
theorem rule_054605e2efb7_22 (e : Evidence) :
    review check_054605e2efb7_22 e = finding check_054605e2efb7_22.role true ↔ e.sameCase = true ∧
    e.identity check_054605e2efb7_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_054605e2efb7_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_054605e2efb7_22.office check_054605e2efb7_22.remit = .yes :=
  seen_iff check_054605e2efb7_22 e
example : tests check_054605e2efb7_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第四条（节选）　杭州市总工会负责本市工会劳动法律监督工作。
机构身份与职责记录
-/
def check_b19ab68d1b0c_4 : Rule :=
  ⟨"杭州市总工会", "本市工会劳动法律监督工作", .responsible⟩
theorem rule_b19ab68d1b0c_4 (e : Evidence) :
    review check_b19ab68d1b0c_4 e = finding check_b19ab68d1b0c_4.role true ↔ e.sameCase = true ∧
    e.identity check_b19ab68d1b0c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b19ab68d1b0c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b19ab68d1b0c_4.office check_b19ab68d1b0c_4.remit = .yes :=
  seen_iff check_b19ab68d1b0c_4 e
example : tests check_b19ab68d1b0c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第八条（节选）　各级工会应当鼓励和支持劳动者对用人单位违反劳动法律、法规、规章的行为依法投诉、举报。
机构身份与应办事项记录
-/
def check_b19ab68d1b0c_8 : Rule :=
  ⟨"各级工会", "鼓励和支持劳动者对用人单位违反劳动法律、法规、规章的行为依法投诉、举报", .duty⟩
theorem rule_b19ab68d1b0c_8 (e : Evidence) :
    review check_b19ab68d1b0c_8 e = finding check_b19ab68d1b0c_8.role true ↔ e.sameCase = true ∧
    e.identity check_b19ab68d1b0c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b19ab68d1b0c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b19ab68d1b0c_8.office check_b19ab68d1b0c_8.remit = .yes :=
  seen_iff check_b19ab68d1b0c_8 e
example : tests check_b19ab68d1b0c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
