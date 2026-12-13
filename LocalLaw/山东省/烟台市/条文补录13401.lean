import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第七条（节选）　市、沿海县(市、区)人民政府应当建立并实施湾长制，分级分区组织、协调、监督海洋空间资源管控、污染综合防治、生态保护修复、环境风险防范等工作，实现管辖区域内重要海域全覆盖。
机构身份与应办事项记录
-/
def check_3b89890049c7_7 : Rule :=
  ⟨"市、沿海县(市、区)人民政府", "建立并实施湾长制，分级分区组织、协调、监督海洋空间资源管控、污染综合防治、生态保护修复、环境风险防范等工作，实现管辖区域内重要海域全覆盖", .duty⟩
theorem rule_3b89890049c7_7 (e : Evidence) :
    review check_3b89890049c7_7 e = finding check_3b89890049c7_7.role true ↔ e.sameCase = true ∧
    e.identity check_3b89890049c7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3b89890049c7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3b89890049c7_7.office check_3b89890049c7_7.remit = .yes :=
  seen_iff check_3b89890049c7_7 e
example : tests check_3b89890049c7_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
