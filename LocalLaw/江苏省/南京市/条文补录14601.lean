import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第二十三条（节选）　市、区人民政府和江北新区管理机构可以通过购买服务，支持社会组织和社会工作者为贫困、空巢、失独等特殊家庭，失能、失智、高龄独居老人，家事案件当事人、未成年人犯罪案件被告人和被害人等，提供心理辅导、危机干预、情绪疏解、悲伤抚慰、家庭关系调适等心理援助服务，防范和降低社会风险。
适用语境与选择办理
-/
def check_5567adcc145b_23 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "通过购买服务，支持社会组织和社会工作者为贫困、空巢、失独等特殊家庭，失能、失智、高龄独居老人，家事案件当事人、未成年人犯罪案件被告人和被害人等，提供心理辅导、危机干预、情绪疏解、悲伤抚慰、家庭关系调适等心理援助服务，防范和降低社会风险", .choice⟩
theorem rule_5567adcc145b_23 (e : Evidence) :
    review check_5567adcc145b_23 e = outcome check_5567adcc145b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_23.context = .yes ∧ e.party check_5567adcc145b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_23.action = .yes ∧ qualification check_5567adcc145b_23 e = .yes :=
  review_iff check_5567adcc145b_23 e
example : tests check_5567adcc145b_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第十六条（节选）　人民检察院、人民法院应当依法办事，实行检务、审务公开制度，公开其职责、权限、办理各类案件的程序、期限、结果、办案纪律、诉讼参与人的权利义务以及对人民检察院、人民法院及其工作人员违法违纪行为的举报、控告的途径。
适用语境与履行义务
-/
def check_05ec6cf29c2d_16 : Rule :=
  ⟨"人民检察院、人民法院", "人民检察院、人民法院", "", "依法办事，实行检务、审务公开制度，公开其职责、权限、办理各类案件的程序、期限、结果、办案纪律、诉讼参与人的权利义务以及对人民检察院、人民法院及其工作人员违法违纪行为的举报、控告的途径", .duty⟩
theorem rule_05ec6cf29c2d_16 (e : Evidence) :
    review check_05ec6cf29c2d_16 e = outcome check_05ec6cf29c2d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_05ec6cf29c2d_16.context = .yes ∧ e.party check_05ec6cf29c2d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05ec6cf29c2d_16.action = .yes ∧ qualification check_05ec6cf29c2d_16 e = .yes :=
  review_iff check_05ec6cf29c2d_16 e
example : tests check_05ec6cf29c2d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
