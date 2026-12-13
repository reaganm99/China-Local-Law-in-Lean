import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第十一条（节选）　依据生效法律文书或者人民政府的征收决定，以及因继承、合法建造、拆迁安置等取得建筑物专有部分所有权的，应当认定为业主。
触发事实下的义务记录
-/
def check_704841aea4cf_11 : Rule :=
  ⟨"依据生效法律文书或者人民政府的征收决定，以及因继承、合法建造、拆迁安置等取得建筑物专有部分所有权的", "", "认定为业主", .condition, .duty⟩
theorem rule_704841aea4cf_11 (e : Evidence) :
    review check_704841aea4cf_11 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_704841aea4cf_11.condition = .yes ∧
      e.sameSubject check_704841aea4cf_11.subject = .yes ∧ stageFact check_704841aea4cf_11 e = .yes ∧
      e.occurrence check_704841aea4cf_11.action = .yes :=
  positive_iff check_704841aea4cf_11 e
example : tests check_704841aea4cf_11 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
