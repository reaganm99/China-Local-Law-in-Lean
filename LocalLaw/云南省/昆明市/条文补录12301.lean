import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十五条（节选）　对有权属争议的中小学、幼儿园的场地校舍，在争议解决前，任何单位或者个人不得进行新建、改建、转让、出租。
前置时点下的禁令记录
-/
def check_2bcc2f292a39_15 : Rule :=
  ⟨"对有权属争议的中小学、幼儿园的场地校舍，在争议解决前", "任何单位或者个人", "进行新建、改建、转让、出租", .before, .ban⟩
theorem rule_2bcc2f292a39_15 (e : Evidence) :
    review check_2bcc2f292a39_15 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_2bcc2f292a39_15.condition = .yes ∧
      e.sameSubject check_2bcc2f292a39_15.subject = .yes ∧ stageFact check_2bcc2f292a39_15 e = .yes ∧
      e.occurrence check_2bcc2f292a39_15.action = .yes :=
  positive_iff check_2bcc2f292a39_15 e
example : tests check_2bcc2f292a39_15 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .prohibitedAct, .otherStage, .otherStage] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十条（节选）　核心保护范围内，新建、扩建必要的基础设施和公共服务设施，或者拆除历史建筑以外的建（构）筑物以及其他设施，所在地县（市、区）人民政府相关行政主管部门批准前，应当征求市自然资源规划行政主管部门和市文物行政主管部门、公众、专家、利害关系人的意见。
前置时点下的义务记录
-/
def check_1fb030bb8a9d_30 : Rule :=
  ⟨"核心保护范围内，新建、扩建必要的基础设施和公共服务设施，或者拆除历史建筑以外的建（构）筑物以及其他设施，所在地县（市、区）人民政府相关行政主管部门批准前", "", "征求市自然资源规划行政主管部门和市文物行政主管部门、公众、专家、利害关系人的意见", .before, .duty⟩
theorem rule_1fb030bb8a9d_30 (e : Evidence) :
    review check_1fb030bb8a9d_30 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1fb030bb8a9d_30.condition = .yes ∧
      e.sameSubject check_1fb030bb8a9d_30.subject = .yes ∧ stageFact check_1fb030bb8a9d_30 e = .yes ∧
      e.occurrence check_1fb030bb8a9d_30.action = .yes :=
  positive_iff check_1fb030bb8a9d_30 e
example : tests check_1fb030bb8a9d_30 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

end LocalLaw.Supplement
