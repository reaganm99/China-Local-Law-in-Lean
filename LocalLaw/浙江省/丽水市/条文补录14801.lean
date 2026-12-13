import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第二十三条（节选）　市、县（市）文物、知识产权等行政主管部门应当加强对大窑龙泉窑相关的名称、标识、品牌文化的建设和传播，推动其商标和域名注册，做好相关知识产权保护工作。
机构身份与应办事项记录
-/
def check_81adc6cd3826_23 : Rule :=
  ⟨"市、县（市）文物、知识产权等行政主管部门", "加强对大窑龙泉窑相关的名称、标识、品牌文化的建设和传播，推动其商标和域名注册，做好相关知识产权保护工作", .duty⟩
theorem rule_81adc6cd3826_23 (e : Evidence) :
    review check_81adc6cd3826_23 e = finding check_81adc6cd3826_23.role true ↔ e.sameCase = true ∧
    e.identity check_81adc6cd3826_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81adc6cd3826_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81adc6cd3826_23.office check_81adc6cd3826_23.remit = .yes :=
  seen_iff check_81adc6cd3826_23 e
example : tests check_81adc6cd3826_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
