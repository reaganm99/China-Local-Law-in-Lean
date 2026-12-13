import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第二十八条（节选）　有关专门委员会对列入市人民代表大会会议议程的地方性法规案进行审议，向主席团提出审议意见，并印发会议。
明示公共机构与工作事项核对
-/
def check_293e5007a7be_28 : Rule :=
  ⟨"有关专门委员会", "对列入市人民代表大会会议议程的地方性法规案进行审议，向主席团提出审议意见，并印发会议", .responsible⟩
theorem rule_293e5007a7be_28 (e : Evidence) :
    review check_293e5007a7be_28 e = finding check_293e5007a7be_28.role true ↔ e.sameCase = true ∧
    e.identity check_293e5007a7be_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_293e5007a7be_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_293e5007a7be_28.office check_293e5007a7be_28.remit = .yes :=
  seen_iff check_293e5007a7be_28 e
example : tests check_293e5007a7be_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第四条（节选）　市、有关县（区）人民政府对本行政区域内古黄河、马陵河、西民便河的水环境质量负责，依法落实生态环境保护目标责任制和和考核评价制度。
明示公共机构与工作事项核对
-/
def check_5dc8c9ed18b2_4 : Rule :=
  ⟨"市、有关县（区）人民政府", "对本行政区域内古黄河、马陵河、西民便河的水环境质量负责，依法落实生态环境保护目标责任制和和考核评价制度", .responsible⟩
theorem rule_5dc8c9ed18b2_4 (e : Evidence) :
    review check_5dc8c9ed18b2_4 e = finding check_5dc8c9ed18b2_4.role true ↔ e.sameCase = true ∧
    e.identity check_5dc8c9ed18b2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dc8c9ed18b2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dc8c9ed18b2_4.office check_5dc8c9ed18b2_4.remit = .yes :=
  seen_iff check_5dc8c9ed18b2_4 e
example : tests check_5dc8c9ed18b2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
