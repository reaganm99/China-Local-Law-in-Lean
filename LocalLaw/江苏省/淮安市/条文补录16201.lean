import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二十七条（节选）　农业农村部门负责农药生产者、经营者、使用者履行农药包装废弃物回收处理义务的监督管理工作，负责调查监测农药包装废弃物产生情况，指导建立农药包装废弃物回收体系，合理设置县（区）、镇（街）、村农药包装废弃物回收站（点），明确管理责任。
分句明示机构与承办事项
-/
def check_cea68238e033_27 : Rule :=
  ⟨"农业农村部门", "负责农药生产者、经营者、使用者履行农药包装废弃物回收处理义务的监督管理工作，负责调查监测农药包装废弃物产生情况，指导建立农药包装废弃物回收体系，合理设置县（区）、镇（街）、村农药包装废弃物回收站（点），明确管理责任", .responsible⟩
theorem rule_cea68238e033_27 (e : Evidence) :
    review check_cea68238e033_27 e = finding check_cea68238e033_27.role true ↔ e.sameCase = true ∧
    e.identity check_cea68238e033_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cea68238e033_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cea68238e033_27.office check_cea68238e033_27.remit = .yes :=
  seen_iff check_cea68238e033_27 e
example : tests check_cea68238e033_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第五条（节选）　城市管理部门负责查处违法占道售犬，养犬影响市容、污染环境，携犬进入禁入公共场所、乘坐公共交通工具、外出不使用牵引带（链）牵引等违法行为，并做好流浪犬捕捉工作。
分句明示机构与承办事项
-/
def check_325438a1a8eb_5 : Rule :=
  ⟨"城市管理部门", "负责查处违法占道售犬，养犬影响市容、污染环境，携犬进入禁入公共场所、乘坐公共交通工具、外出不使用牵引带（链）牵引等违法行为，并做好流浪犬捕捉工作", .responsible⟩
theorem rule_325438a1a8eb_5 (e : Evidence) :
    review check_325438a1a8eb_5 e = finding check_325438a1a8eb_5.role true ↔ e.sameCase = true ∧
    e.identity check_325438a1a8eb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_325438a1a8eb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_325438a1a8eb_5.office check_325438a1a8eb_5.remit = .yes :=
  seen_iff check_325438a1a8eb_5 e
example : tests check_325438a1a8eb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第六条（节选）　商务部门负责会同相关部门编制农贸市场专项规划，制定农贸市场建设规范，指导农贸市场建设和升级改造工作。
分句明示机构与承办事项
-/
def check_be9b66173cfc_6 : Rule :=
  ⟨"商务部门", "负责会同相关部门编制农贸市场专项规划，制定农贸市场建设规范，指导农贸市场建设和升级改造工作", .responsible⟩
theorem rule_be9b66173cfc_6 (e : Evidence) :
    review check_be9b66173cfc_6 e = finding check_be9b66173cfc_6.role true ↔ e.sameCase = true ∧
    e.identity check_be9b66173cfc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be9b66173cfc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be9b66173cfc_6.office check_be9b66173cfc_6.remit = .yes :=
  seen_iff check_be9b66173cfc_6 e
example : tests check_be9b66173cfc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
