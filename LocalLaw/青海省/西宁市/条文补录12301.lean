import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第十八条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当向自然资源规划主管部门申请核发选址意见书。
前置时点下的义务记录
-/
def check_162beafa22b5_18 : Rule :=
  ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前", "", "向自然资源规划主管部门申请核发选址意见书", .before, .duty⟩
theorem rule_162beafa22b5_18 (e : Evidence) :
    review check_162beafa22b5_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_162beafa22b5_18.condition = .yes ∧
      e.sameSubject check_162beafa22b5_18.subject = .yes ∧ stageFact check_162beafa22b5_18 e = .yes ∧
      e.occurrence check_162beafa22b5_18.action = .yes :=
  positive_iff check_162beafa22b5_18 e
example : tests check_162beafa22b5_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

end LocalLaw.Supplement
