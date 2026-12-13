import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十二条（节选）　农村审计人员办理审计事项，与被审计单位及其工作人员或者审计事项有利害关系的，应当回避。
触发事实下的义务记录
-/
def check_533c0384460f_22 : Rule :=
  ⟨"农村审计人员办理审计事项，与被审计单位及其工作人员或者审计事项有利害关系的", "", "回避", .condition, .duty⟩
theorem rule_533c0384460f_22 (e : Evidence) :
    review check_533c0384460f_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_533c0384460f_22.condition = .yes ∧
      e.sameSubject check_533c0384460f_22.subject = .yes ∧ stageFact check_533c0384460f_22 e = .yes ∧
      e.occurrence check_533c0384460f_22.action = .yes :=
  positive_iff check_533c0384460f_22 e
example : tests check_533c0384460f_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第十九条（节选）　机动车所有权转移后，现机动车所有人应当按照规定时限办理转移登记。
后续时点下的义务记录
-/
def check_cf489207f45e_19 : Rule :=
  ⟨"机动车所有权转移后", "现机动车所有人", "按照规定时限办理转移登记", .after, .duty⟩
theorem rule_cf489207f45e_19 (e : Evidence) :
    review check_cf489207f45e_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_cf489207f45e_19.condition = .yes ∧
      e.sameSubject check_cf489207f45e_19.subject = .yes ∧ stageFact check_cf489207f45e_19 e = .yes ∧
      e.occurrence check_cf489207f45e_19.action = .yes :=
  positive_iff check_cf489207f45e_19 e
example : tests check_cf489207f45e_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十八条（节选）　给对岸或者上、下游造成危害的排水、阻水、引水、蓄水工程及河道整治工程，由原建设单位负责采取补救措施，不能采取补救措施的，应当限期拆除。
触发事实下的义务记录
-/
def check_01dab53e3469_28 : Rule :=
  ⟨"给对岸或者上、下游造成危害的排水、阻水、引水、蓄水工程及河道整治工程，由原建设单位负责采取补救措施，不能采取补救措施的", "", "限期拆除", .condition, .duty⟩
theorem rule_01dab53e3469_28 (e : Evidence) :
    review check_01dab53e3469_28 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_01dab53e3469_28.condition = .yes ∧
      e.sameSubject check_01dab53e3469_28.subject = .yes ∧ stageFact check_01dab53e3469_28 e = .yes ∧
      e.occurrence check_01dab53e3469_28.action = .yes :=
  positive_iff check_01dab53e3469_28 e
example : tests check_01dab53e3469_28 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十七条（节选）　共有住房被征收、出租、出售或者改建的，应当保障老年人依法享有相应份额的所有权、使用权和收益权。
触发事实下的义务记录
-/
def check_d20e77ef9e0b_17 : Rule :=
  ⟨"共有住房被征收、出租、出售或者改建的", "", "保障老年人依法享有相应份额的所有权、使用权和收益权", .condition, .duty⟩
theorem rule_d20e77ef9e0b_17 (e : Evidence) :
    review check_d20e77ef9e0b_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d20e77ef9e0b_17.condition = .yes ∧
      e.sameSubject check_d20e77ef9e0b_17.subject = .yes ∧ stageFact check_d20e77ef9e0b_17 e = .yes ∧
      e.occurrence check_d20e77ef9e0b_17.action = .yes :=
  positive_iff check_d20e77ef9e0b_17 e
example : tests check_d20e77ef9e0b_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
