import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第二十二条（节选）　因工程建设需要挖掘城市道路的，应当持规划行政主管部门批准签发的文件和有关设计文件，到市政设施行政主管部门办理道路挖掘审批手续，并按照规定缴纳城市道路挖掘修复费，领取《挖掘道路许可证》，方可实施。
触发事实下的义务记录
-/
def check_8cac99031325_22 : Rule :=
  ⟨"因工程建设需要挖掘城市道路的", "", "持规划行政主管部门批准签发的文件和有关设计文件，到市政设施行政主管部门办理道路挖掘审批手续，并按照规定缴纳城市道路挖掘修复费，领取《挖掘道路许可证》，方可实施", .condition, .duty⟩
theorem rule_8cac99031325_22 (e : Evidence) :
    review check_8cac99031325_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_8cac99031325_22.condition = .yes ∧
      e.sameSubject check_8cac99031325_22.subject = .yes ∧ stageFact check_8cac99031325_22 e = .yes ∧
      e.occurrence check_8cac99031325_22.action = .yes :=
  positive_iff check_8cac99031325_22 e
example : tests check_8cac99031325_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
