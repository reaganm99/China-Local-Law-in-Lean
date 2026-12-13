import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第五条（节选）　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，逐步建立和完善生活垃圾处置的社会服务体系。
明示公共机构与工作事项核对
-/
def check_2ca310dfe2c6_5 : Rule :=
  ⟨"生活垃圾分类坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行的原则，逐步建立和完善生活垃圾处置的社会服务体系", .responsible⟩
theorem rule_2ca310dfe2c6_5 (e : Evidence) :
    review check_2ca310dfe2c6_5 e = finding check_2ca310dfe2c6_5.role true ↔ e.sameCase = true ∧
    e.identity check_2ca310dfe2c6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ca310dfe2c6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ca310dfe2c6_5.office check_2ca310dfe2c6_5.remit = .yes :=
  seen_iff check_2ca310dfe2c6_5 e
example : tests check_2ca310dfe2c6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十五条（节选）　各级行政监察机关依法对本级及以下级行政执法主体及其行政执法人员的执法活动行使行政监察权，及时查处违法执法行为。
明示公共机构与工作事项核对
-/
def check_2ce60144cea6_25 : Rule :=
  ⟨"各级行政监察机关", "依法对本级及以下级行政执法主体及其行政执法人员的执法活动行使行政监察权，及时查处违法执法行为", .responsible⟩
theorem rule_2ce60144cea6_25 (e : Evidence) :
    review check_2ce60144cea6_25 e = finding check_2ce60144cea6_25.role true ↔ e.sameCase = true ∧
    e.identity check_2ce60144cea6_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ce60144cea6_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ce60144cea6_25.office check_2ce60144cea6_25.remit = .yes :=
  seen_iff check_2ce60144cea6_25 e
example : tests check_2ce60144cea6_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十六条（节选）　各级审计机关依法定期对行政执法主体的罚款、没收财物等情况进行审计检查，对罚款、没收财物活动中的违法行为及时作出审计决定，对责任人提出处理建议。
明示公共机构与工作事项核对
-/
def check_2ce60144cea6_26 : Rule :=
  ⟨"各级审计机关", "依法定期对行政执法主体的罚款、没收财物等情况进行审计检查，对罚款、没收财物活动中的违法行为及时作出审计决定，对责任人提出处理建议", .responsible⟩
theorem rule_2ce60144cea6_26 (e : Evidence) :
    review check_2ce60144cea6_26 e = finding check_2ce60144cea6_26.role true ↔ e.sameCase = true ∧
    e.identity check_2ce60144cea6_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ce60144cea6_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ce60144cea6_26.office check_2ce60144cea6_26.remit = .yes :=
  seen_iff check_2ce60144cea6_26 e
example : tests check_2ce60144cea6_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
