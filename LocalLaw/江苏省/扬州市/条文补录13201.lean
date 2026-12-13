import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第三十五条（节选）　负有农贸市场监督管理职责的行政管理部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对主要责任人和其他直接责任人依法给予处分。
完整前件与指定办理分支
-/
def check_033bdbfc7ceb_35 : Rule :=
  ⟨"负有农贸市场监督管理职责的行政管理部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的", "由有权机关对主要责任人和其他直接责任人依法给予处分", .assignment⟩
theorem rule_033bdbfc7ceb_35 (e : Evidence) :
    applyRule check_033bdbfc7ceb_35 e = result check_033bdbfc7ceb_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_033bdbfc7ceb_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_033bdbfc7ceb_35.response = .yes :=
  triggered_iff check_033bdbfc7ceb_35 e
example : tests check_033bdbfc7ceb_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四十五条（节选）　负有大运河文化遗产保护职责的行政机关、有关组织及其工作人员不履行监督管理职责，发现违法行为不予查处造成严重后果，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分。
完整前件与指定办理分支
-/
def check_cf5176a3d232_45 : Rule :=
  ⟨"负有大运河文化遗产保护职责的行政机关、有关组织及其工作人员不履行监督管理职责，发现违法行为不予查处造成严重后果，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_cf5176a3d232_45 (e : Evidence) :
    applyRule check_cf5176a3d232_45 e = result check_cf5176a3d232_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf5176a3d232_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf5176a3d232_45.response = .yes :=
  triggered_iff check_cf5176a3d232_45 e
example : tests check_cf5176a3d232_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四十七条（节选）　与大运河相关的非物质文化遗产的保护、传承和利用，本条例未规定的，依照《扬州市非物质文化遗产保护条例》执行。
完整前件与适用依据分支
-/
def check_cf5176a3d232_47 : Rule :=
  ⟨"与大运河相关的非物质文化遗产的保护、传承和利用，本条例未规定的", "依照《扬州市非物质文化遗产保护条例》执行", .referral⟩
theorem rule_cf5176a3d232_47 (e : Evidence) :
    applyRule check_cf5176a3d232_47 e = result check_cf5176a3d232_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf5176a3d232_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf5176a3d232_47.response = .yes :=
  triggered_iff check_cf5176a3d232_47 e
example : tests check_cf5176a3d232_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
