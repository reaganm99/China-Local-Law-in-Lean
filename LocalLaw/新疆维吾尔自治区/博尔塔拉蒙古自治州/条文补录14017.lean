import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十九条（节选）　赛里木湖范围内已建成的建筑物和构筑物，与资源保护无关、与资源景观不协调的，应当予以搬迁、拆除。
触发事实下的义务记录
-/
def check_3f5eb158991d_29 : Rule :=
  ⟨"赛里木湖范围内已建成的建筑物和构筑物，与资源保护无关、与资源景观不协调的", "", "予以搬迁、拆除", .condition, .duty⟩
theorem rule_3f5eb158991d_29 (e : Evidence) :
    review check_3f5eb158991d_29 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_3f5eb158991d_29.condition = .yes ∧
      e.sameSubject check_3f5eb158991d_29.subject = .yes ∧ stageFact check_3f5eb158991d_29 e = .yes ∧
      e.occurrence check_3f5eb158991d_29.action = .yes :=
  positive_iff check_3f5eb158991d_29 e
example : tests check_3f5eb158991d_29 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
