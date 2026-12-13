import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第十六条（节选）　对属于本条例第三条（一）（二）（三）项的红色资源并列入红色资源名录的，市、县（市、区）人民政府应当在红色资源保护范围和建设控制地带内，依法治理影响红色资源安全及其环境的建设项目，拆除红色资源保护范围内的违法建筑，整治与红色资源环境氛围不协调的经营活动和娱乐设施。
触发事实下的义务记录
-/
def check_fc50e20508c1_16 : Rule :=
  ⟨"对属于本条例第三条（一）（二）（三）项的红色资源并列入红色资源名录的", "市、县（市、区）人民政府", "在红色资源保护范围和建设控制地带内，依法治理影响红色资源安全及其环境的建设项目，拆除红色资源保护范围内的违法建筑，整治与红色资源环境氛围不协调的经营活动和娱乐设施", .condition, .duty⟩
theorem rule_fc50e20508c1_16 (e : Evidence) :
    review check_fc50e20508c1_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_fc50e20508c1_16.condition = .yes ∧
      e.sameSubject check_fc50e20508c1_16.subject = .yes ∧ stageFact check_fc50e20508c1_16 e = .yes ∧
      e.occurrence check_fc50e20508c1_16.action = .yes :=
  positive_iff check_fc50e20508c1_16 e
example : tests check_fc50e20508c1_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
