import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第九条（节选）　因城市建设改造而占用学校用地的，应就地就近补偿同等面积，需要学校动迁的，建设改造单位必须先建校后拆迁，保证学校正常教学活动不受影响。
触发事实下的义务记录
-/
def check_ee55bc2ed5d7_9 : Rule :=
  ⟨"因城市建设改造而占用学校用地的，应就地就近补偿同等面积，需要学校动迁的", "建设改造单位", "先建校后拆迁，保证学校正常教学活动不受影响", .condition, .duty⟩
theorem rule_ee55bc2ed5d7_9 (e : Evidence) :
    review check_ee55bc2ed5d7_9 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ee55bc2ed5d7_9.condition = .yes ∧
      e.sameSubject check_ee55bc2ed5d7_9.subject = .yes ∧ stageFact check_ee55bc2ed5d7_9 e = .yes ∧
      e.occurrence check_ee55bc2ed5d7_9.action = .yes :=
  positive_iff check_ee55bc2ed5d7_9 e
example : tests check_ee55bc2ed5d7_9 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十一条（节选）　市级工业遗产所有权人申请退出市级工业遗产名单的，或者市级工业遗产核心物项损毁且无法修复，经专家评估不再符合认定条件的，市人民政府工业和信息化主管部门应当将其从市级工业遗产名单中移出。
触发事实下的义务记录
-/
def check_a215fae0fbd1_21 : Rule :=
  ⟨"市级工业遗产所有权人申请退出市级工业遗产名单的，或者市级工业遗产核心物项损毁且无法修复，经专家评估不再符合认定条件的", "市人民政府工业和信息化主管部门", "将其从市级工业遗产名单中移出", .condition, .duty⟩
theorem rule_a215fae0fbd1_21 (e : Evidence) :
    review check_a215fae0fbd1_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a215fae0fbd1_21.condition = .yes ∧
      e.sameSubject check_a215fae0fbd1_21.subject = .yes ∧ stageFact check_a215fae0fbd1_21 e = .yes ∧
      e.occurrence check_a215fae0fbd1_21.action = .yes :=
  positive_iff check_a215fae0fbd1_21 e
example : tests check_a215fae0fbd1_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第九条（节选）　在林木、林地所有权或者使用权争议解决以前，任何一方不得砍伐有争议的林木和从事改变林地自然形态的生产经营活动。
前置时点下的禁令记录
-/
def check_ccb04b3dc651_9 : Rule :=
  ⟨"在林木、林地所有权或者使用权争议解决以前", "任何一方", "砍伐有争议的林木和从事改变林地自然形态的生产经营活动", .before, .ban⟩
theorem rule_ccb04b3dc651_9 (e : Evidence) :
    review check_ccb04b3dc651_9 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_ccb04b3dc651_9.condition = .yes ∧
      e.sameSubject check_ccb04b3dc651_9.subject = .yes ∧ stageFact check_ccb04b3dc651_9 e = .yes ∧
      e.occurrence check_ccb04b3dc651_9.action = .yes :=
  positive_iff check_ccb04b3dc651_9 e
example : tests check_ccb04b3dc651_9 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .prohibitedAct, .otherStage, .otherStage] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十条（节选）　物业所有权转移时，业主或者物业使用人应当结清物业服务费用。
办理场合下的义务记录
-/
def check_eb7a7c354e0f_60 : Rule :=
  ⟨"物业所有权转移时", "业主或者物业使用人", "结清物业服务费用", .during, .duty⟩
theorem rule_eb7a7c354e0f_60 (e : Evidence) :
    review check_eb7a7c354e0f_60 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_eb7a7c354e0f_60.condition = .yes ∧
      e.sameSubject check_eb7a7c354e0f_60.subject = .yes ∧ stageFact check_eb7a7c354e0f_60 e = .yes ∧
      e.occurrence check_eb7a7c354e0f_60.action = .yes :=
  positive_iff check_eb7a7c354e0f_60 e
example : tests check_eb7a7c354e0f_60 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
