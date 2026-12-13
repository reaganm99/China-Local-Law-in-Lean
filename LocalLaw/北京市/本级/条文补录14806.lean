import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第六十二条（节选）　对未按规定履行按比例安排残疾人就业和缴纳残疾人就业保障金义务的，由市人民政府残疾人工作机构建立用人单位信用信息系统，并根据规定向社会公示。
完整前件与指定办理分支
-/
def check_d4c0b22ca88a_62 : Rule :=
  ⟨"对未按规定履行按比例安排残疾人就业和缴纳残疾人就业保障金义务的", "由市人民政府残疾人工作机构建立用人单位信用信息系统，并根据规定向社会公示", .assignment⟩
theorem rule_d4c0b22ca88a_62 (e : Evidence) :
    applyRule check_d4c0b22ca88a_62 e = result check_d4c0b22ca88a_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4c0b22ca88a_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4c0b22ca88a_62.response = .yes :=
  triggered_iff check_d4c0b22ca88a_62 e
example : tests check_d4c0b22ca88a_62 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十三条（节选）　未履行报告义务的，任何组织或者个人都有权督促其履行，或者直接向有关部门报告。
完整前件与行权分支
-/
def check_1885527c062b_13 : Rule :=
  ⟨"未履行报告义务的", "任何组织或者个人都有权督促其履行，或者直接向有关部门报告", .right⟩
theorem rule_1885527c062b_13 (e : Evidence) :
    applyRule check_1885527c062b_13 e = result check_1885527c062b_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1885527c062b_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1885527c062b_13.response = .yes :=
  triggered_iff check_1885527c062b_13 e
example : tests check_1885527c062b_13 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
