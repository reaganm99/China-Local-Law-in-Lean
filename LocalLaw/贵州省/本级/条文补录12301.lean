import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十四条（节选）　对属于上述情形的,大会秘书处或者省人大选举任免联络委员会向代表说明情况后,可以退回代表或者作为代表来信处理。
后续时点下的可选路径记录
-/
def check_50fde4d989b9_14 : Rule :=
  ⟨"对属于上述情形的,大会秘书处或者省人大选举任免联络委员会向代表说明情况后", "", "退回代表或者作为代表来信处理", .after, .option⟩
theorem rule_50fde4d989b9_14 (e : Evidence) :
    review check_50fde4d989b9_14 e = .selected ↔ e.scope = .yes ∧ e.facts check_50fde4d989b9_14.condition = .yes ∧
      e.sameSubject check_50fde4d989b9_14.subject = .yes ∧ stageFact check_50fde4d989b9_14 e = .yes ∧
      e.occurrence check_50fde4d989b9_14.action = .yes :=
  positive_iff check_50fde4d989b9_14 e
example : tests check_50fde4d989b9_14 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十九条（节选）　承办单位在办理建议时,应当为代表查询建议办理工作情况提供便利。
办理场合下的义务记录
-/
def check_50fde4d989b9_39 : Rule :=
  ⟨"承办单位在办理建议时", "", "为代表查询建议办理工作情况提供便利", .during, .duty⟩
theorem rule_50fde4d989b9_39 (e : Evidence) :
    review check_50fde4d989b9_39 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_50fde4d989b9_39.condition = .yes ∧
      e.sameSubject check_50fde4d989b9_39.subject = .yes ∧ stageFact check_50fde4d989b9_39 e = .yes ∧
      e.occurrence check_50fde4d989b9_39.action = .yes :=
  positive_iff check_50fde4d989b9_39 e
example : tests check_50fde4d989b9_39 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十五条（节选）　集体资产通过依法拍卖、转让或者由于经营方式改变而发生所有权或者使用权转移时，必须由取得评估资格的机构进行资产评估，并以评估价值作为转移所有权或者使用权资产总值的依据。
办理场合下的义务记录
-/
def check_32375b969118_15 : Rule :=
  ⟨"集体资产通过依法拍卖、转让或者由于经营方式改变而发生所有权或者使用权转移时", "", "由取得评估资格的机构进行资产评估，并以评估价值作为转移所有权或者使用权资产总值的依据", .during, .duty⟩
theorem rule_32375b969118_15 (e : Evidence) :
    review check_32375b969118_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_32375b969118_15.condition = .yes ∧
      e.sameSubject check_32375b969118_15.subject = .yes ∧ stageFact check_32375b969118_15 e = .yes ∧
      e.occurrence check_32375b969118_15.action = .yes :=
  positive_iff check_32375b969118_15 e
example : tests check_32375b969118_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第五十三条（节选）　司法鉴定人或者司法鉴定机构，因故意或者重大过失作出的鉴定意见，给当事人造成合法权益损害的，应当承担相应的法律责任。
触发事实下的义务记录
-/
def check_7c4598d5db53_53 : Rule :=
  ⟨"司法鉴定人或者司法鉴定机构，因故意或者重大过失作出的鉴定意见，给当事人造成合法权益损害的", "", "承担相应的法律责任", .condition, .duty⟩
theorem rule_7c4598d5db53_53 (e : Evidence) :
    review check_7c4598d5db53_53 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_7c4598d5db53_53.condition = .yes ∧
      e.sameSubject check_7c4598d5db53_53.subject = .yes ∧ stageFact check_7c4598d5db53_53 e = .yes ∧
      e.occurrence check_7c4598d5db53_53.action = .yes :=
  positive_iff check_7c4598d5db53_53 e
example : tests check_7c4598d5db53_53 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
