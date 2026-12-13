import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十七条（节选）　市、县（区）人民政府应当发挥本地红色资源优势，将红色文化纳入公共文化服务体系，推动老西藏精神、“两路”精神等传承弘扬，深化红色资源挖掘、阐释和传播，打造具有影响力和本地特色的红色文化品牌。
机构身份与应办事项记录
-/
def check_4524668c2df9_27 : Rule :=
  ⟨"市、县（区）人民政府", "发挥本地红色资源优势，将红色文化纳入公共文化服务体系，推动老西藏精神、“两路”精神等传承弘扬，深化红色资源挖掘、阐释和传播，打造具有影响力和本地特色的红色文化品牌", .duty⟩
theorem rule_4524668c2df9_27 (e : Evidence) :
    review check_4524668c2df9_27 e = finding check_4524668c2df9_27.role true ↔ e.sameCase = true ∧
    e.identity check_4524668c2df9_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4524668c2df9_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4524668c2df9_27.office check_4524668c2df9_27.remit = .yes :=
  seen_iff check_4524668c2df9_27 e
example : tests check_4524668c2df9_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第八条（节选）　市、县（区）人民政府应当建立健全“谁受益、谁补偿，谁保护、谁受偿”的饮用水水源地生态保护补偿机制。
机构身份与应办事项记录
-/
def check_a12d7e6b2700_8 : Rule :=
  ⟨"市、县（区）人民政府", "建立健全“谁受益、谁补偿，谁保护、谁受偿”的饮用水水源地生态保护补偿机制", .duty⟩
theorem rule_a12d7e6b2700_8 (e : Evidence) :
    review check_a12d7e6b2700_8 e = finding check_a12d7e6b2700_8.role true ↔ e.sameCase = true ∧
    e.identity check_a12d7e6b2700_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a12d7e6b2700_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a12d7e6b2700_8.office check_a12d7e6b2700_8.remit = .yes :=
  seen_iff check_a12d7e6b2700_8 e
example : tests check_a12d7e6b2700_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
