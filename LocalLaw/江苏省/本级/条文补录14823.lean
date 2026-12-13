import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第七条（节选）　省、设区的市人民政府应当依照国家产业政策和技术政策的规定，发布技术改造投资和新技术、新产品推广应用指南。
机构身份与应办事项记录
-/
def check_7dea78ae7455_7 : Rule :=
  ⟨"省、设区的市人民政府", "依照国家产业政策和技术政策的规定，发布技术改造投资和新技术、新产品推广应用指南", .duty⟩
theorem rule_7dea78ae7455_7 (e : Evidence) :
    review check_7dea78ae7455_7 e = finding check_7dea78ae7455_7.role true ↔ e.sameCase = true ∧
    e.identity check_7dea78ae7455_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7dea78ae7455_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7dea78ae7455_7.office check_7dea78ae7455_7.remit = .yes :=
  seen_iff check_7dea78ae7455_7 e
example : tests check_7dea78ae7455_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第十二条（节选）　广告的经营者不得代理、设计、制作、发布违法有奖销售广告。
机构身份与禁止事项记录
-/
def check_25d9b6c42f86_12 : Rule :=
  ⟨"广告的经营者", "代理、设计、制作、发布违法有奖销售广告", .prohibition⟩
theorem rule_25d9b6c42f86_12 (e : Evidence) :
    review check_25d9b6c42f86_12 e = finding check_25d9b6c42f86_12.role true ↔ e.sameCase = true ∧
    e.identity check_25d9b6c42f86_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d9b6c42f86_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d9b6c42f86_12.office check_25d9b6c42f86_12.remit = .yes :=
  seen_iff check_25d9b6c42f86_12 e
example : tests check_25d9b6c42f86_12 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第十条（节选）　公共场所的经营者应当配合有关部门开展艾滋病防治宣传教育活动，在经营场所张贴或者摆放艾滋病防治宣传品。
机构身份与应办事项记录
-/
def check_bad29c58b597_10 : Rule :=
  ⟨"公共场所的经营者", "配合有关部门开展艾滋病防治宣传教育活动，在经营场所张贴或者摆放艾滋病防治宣传品", .duty⟩
theorem rule_bad29c58b597_10 (e : Evidence) :
    review check_bad29c58b597_10 e = finding check_bad29c58b597_10.role true ↔ e.sameCase = true ∧
    e.identity check_bad29c58b597_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bad29c58b597_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bad29c58b597_10.office check_bad29c58b597_10.remit = .yes :=
  seen_iff check_bad29c58b597_10 e
example : tests check_bad29c58b597_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
