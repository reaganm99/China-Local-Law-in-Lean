import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第十五条（节选）　老旧城区、社区全民健身场地设施未达到国家有关标准的，县（市、区）人民政府应当在保障安全、合法利用的前提下，结合城市更新、老旧居民住宅区整治改造，通过多种方式，逐步补建全民健身场地设施。
触发事实下的义务记录
-/
def check_01a8c92a13f5_15 : Rule :=
  ⟨"老旧城区、社区全民健身场地设施未达到国家有关标准的", "县（市、区）人民政府", "在保障安全、合法利用的前提下，结合城市更新、老旧居民住宅区整治改造，通过多种方式，逐步补建全民健身场地设施", .condition, .duty⟩
theorem rule_01a8c92a13f5_15 (e : Evidence) :
    review check_01a8c92a13f5_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_01a8c92a13f5_15.condition = .yes ∧
      e.sameSubject check_01a8c92a13f5_15.subject = .yes ∧ stageFact check_01a8c92a13f5_15 e = .yes ∧
      e.occurrence check_01a8c92a13f5_15.action = .yes :=
  positive_iff check_01a8c92a13f5_15 e
example : tests check_01a8c92a13f5_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
