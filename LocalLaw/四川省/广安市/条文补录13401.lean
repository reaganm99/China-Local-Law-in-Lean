import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第六条（节选）　专家委员会应当由宣传、党史、军史、文化、文物、旅游、档案、法律、规划、建设、地方志等领域专家组成，对红色资源的调查认定、保护管理、传承弘扬等事项提供咨询、论证、评审意见或者专业指导。
机构身份与应办事项记录
-/
def check_f9e301db3516_6 : Rule :=
  ⟨"专家委员会", "由宣传、党史、军史、文化、文物、旅游、档案、法律、规划、建设、地方志等领域专家组成，对红色资源的调查认定、保护管理、传承弘扬等事项提供咨询、论证、评审意见或者专业指导", .duty⟩
theorem rule_f9e301db3516_6 (e : Evidence) :
    review check_f9e301db3516_6 e = finding check_f9e301db3516_6.role true ↔ e.sameCase = true ∧
    e.identity check_f9e301db3516_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9e301db3516_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9e301db3516_6.office check_f9e301db3516_6.remit = .yes :=
  seen_iff check_f9e301db3516_6 e
example : tests check_f9e301db3516_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第十六条（节选）　邓小平故里管理局负责拟定邓小平故里历史文化遗存保护名录草案，报市人民政府确定。
机构身份与职责记录
-/
def check_23d23624f703_16 : Rule :=
  ⟨"邓小平故里管理局", "拟定邓小平故里历史文化遗存保护名录草案，报市人民政府确定", .responsible⟩
theorem rule_23d23624f703_16 (e : Evidence) :
    review check_23d23624f703_16 e = finding check_23d23624f703_16.role true ↔ e.sameCase = true ∧
    e.identity check_23d23624f703_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23d23624f703_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23d23624f703_16.office check_23d23624f703_16.remit = .yes :=
  seen_iff check_23d23624f703_16 e
example : tests check_23d23624f703_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
