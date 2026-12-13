import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第七条（节选）　市文化主管部门应当建立汉调二黄艺术资源数据库和信息共享交流平台，采用文字、录音、录像、数字化多媒体等多种形式，对汉调二黄艺术进行真实、系统、全面的记录、展示和传播，并妥善保存相关实物和资料。
机构身份与应办事项记录
-/
def check_5b9ac36e4944_7 : Rule :=
  ⟨"市文化主管部门", "建立汉调二黄艺术资源数据库和信息共享交流平台，采用文字、录音、录像、数字化多媒体等多种形式，对汉调二黄艺术进行真实、系统、全面的记录、展示和传播，并妥善保存相关实物和资料", .duty⟩
theorem rule_5b9ac36e4944_7 (e : Evidence) :
    review check_5b9ac36e4944_7 e = finding check_5b9ac36e4944_7.role true ↔ e.sameCase = true ∧
    e.identity check_5b9ac36e4944_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b9ac36e4944_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b9ac36e4944_7.office check_5b9ac36e4944_7.remit = .yes :=
  seen_iff check_5b9ac36e4944_7 e
example : tests check_5b9ac36e4944_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
