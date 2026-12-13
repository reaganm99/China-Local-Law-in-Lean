import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第八条（节选）　同一行政执法主体对同一检查对象实施多项检查的，应当合并一次进行。
触发事实下的义务记录
-/
def check_d25c599932f0_8 : Rule :=
  ⟨"同一行政执法主体对同一检查对象实施多项检查的", "", "合并一次进行", .condition, .duty⟩
theorem rule_d25c599932f0_8 (e : Evidence) :
    review check_d25c599932f0_8 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d25c599932f0_8.condition = .yes ∧
      e.sameSubject check_d25c599932f0_8.subject = .yes ∧ stageFact check_d25c599932f0_8 e = .yes ∧
      e.occurrence check_d25c599932f0_8.action = .yes :=
  positive_iff check_d25c599932f0_8 e
example : tests check_d25c599932f0_8 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十五条（节选）　携带犬只等宠物外出的，应当束带牵引或者装入宠物笼、宠物袋，并及时清理其排泄物。
触发事实下的义务记录
-/
def check_5fbb5c80a713_35 : Rule :=
  ⟨"携带犬只等宠物外出的", "", "束带牵引或者装入宠物笼、宠物袋，并及时清理其排泄物", .condition, .duty⟩
theorem rule_5fbb5c80a713_35 (e : Evidence) :
    review check_5fbb5c80a713_35 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_5fbb5c80a713_35.condition = .yes ∧
      e.sameSubject check_5fbb5c80a713_35.subject = .yes ∧ stageFact check_5fbb5c80a713_35 e = .yes ∧
      e.occurrence check_5fbb5c80a713_35.action = .yes :=
  positive_iff check_5fbb5c80a713_35 e
example : tests check_5fbb5c80a713_35 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
