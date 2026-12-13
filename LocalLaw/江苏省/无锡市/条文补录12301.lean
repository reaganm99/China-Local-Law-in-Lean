import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十七条（节选）　房屋等建筑物、构筑物所有权与其占用范围内的国有土地使用权权利主体不一致的，再次转移不动产申请登记时，应当保持权利主体一致。
办理场合下的义务记录
-/
def check_adf5ac18c003_27 : Rule :=
  ⟨"房屋等建筑物、构筑物所有权与其占用范围内的国有土地使用权权利主体不一致的，再次转移不动产申请登记时", "", "保持权利主体一致", .during, .duty⟩
theorem rule_adf5ac18c003_27 (e : Evidence) :
    review check_adf5ac18c003_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_adf5ac18c003_27.condition = .yes ∧
      e.sameSubject check_adf5ac18c003_27.subject = .yes ∧ stageFact check_adf5ac18c003_27 e = .yes ∧
      e.occurrence check_adf5ac18c003_27.action = .yes :=
  positive_iff check_adf5ac18c003_27 e
example : tests check_adf5ac18c003_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第十一条（节选）　企业确因不可抗力或者经营困难无力维持现有工资水平的，协商双方可以通过工资集体协商适度调整工资水平。
触发事实下的可选路径记录
-/
def check_6678eb062d16_11 : Rule :=
  ⟨"企业确因不可抗力或者经营困难无力维持现有工资水平的", "协商双方", "通过工资集体协商适度调整工资水平", .condition, .option⟩
theorem rule_6678eb062d16_11 (e : Evidence) :
    review check_6678eb062d16_11 e = .selected ↔ e.scope = .yes ∧ e.facts check_6678eb062d16_11.condition = .yes ∧
      e.sameSubject check_6678eb062d16_11.subject = .yes ∧ stageFact check_6678eb062d16_11 e = .yes ∧
      e.occurrence check_6678eb062d16_11.action = .yes :=
  positive_iff check_6678eb062d16_11 e
example : tests check_6678eb062d16_11 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十九条（节选）　未被认定为市级以上重要湿地的，可以认定为一般湿地。
触发事实下的可选路径记录
-/
def check_11af47361a40_19 : Rule :=
  ⟨"未被认定为市级以上重要湿地的", "", "认定为一般湿地", .condition, .option⟩
theorem rule_11af47361a40_19 (e : Evidence) :
    review check_11af47361a40_19 e = .selected ↔ e.scope = .yes ∧ e.facts check_11af47361a40_19.condition = .yes ∧
      e.sameSubject check_11af47361a40_19.subject = .yes ∧ stageFact check_11af47361a40_19 e = .yes ∧
      e.occurrence check_11af47361a40_19.action = .yes :=
  positive_iff check_11af47361a40_19 e
example : tests check_11af47361a40_19 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
