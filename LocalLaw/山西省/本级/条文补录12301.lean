import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二十八条（节选）　以约定土地使用年限的房地产设定抵押权的，所担保债务的履行期限不得超过原出让或者转让合同约定的使用年限减去已经使用年限的剩余年限。
触发事实下的禁令记录
-/
def check_f9c337ff9d6b_28 : Rule :=
  ⟨"以约定土地使用年限的房地产设定抵押权的", "所担保债务的履行期限", "超过原出让或者转让合同约定的使用年限减去已经使用年限的剩余年限", .condition, .ban⟩
theorem rule_f9c337ff9d6b_28 (e : Evidence) :
    review check_f9c337ff9d6b_28 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_f9c337ff9d6b_28.condition = .yes ∧
      e.sameSubject check_f9c337ff9d6b_28.subject = .yes ∧ stageFact check_f9c337ff9d6b_28 e = .yes ∧
      e.occurrence check_f9c337ff9d6b_28.action = .yes :=
  positive_iff check_f9c337ff9d6b_28 e
example : tests check_f9c337ff9d6b_28 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第十八条（节选）　承包方因家庭成员年龄、身体、就业等原因无法耕种的，发包方可以引导承包方通过农业生产托管、土地经营权依法流转等方式进行耕种。
触发事实下的可选路径记录
-/
def check_75338733373c_18 : Rule :=
  ⟨"承包方因家庭成员年龄、身体、就业等原因无法耕种的", "发包方", "引导承包方通过农业生产托管、土地经营权依法流转等方式进行耕种", .condition, .option⟩
theorem rule_75338733373c_18 (e : Evidence) :
    review check_75338733373c_18 e = .selected ↔ e.scope = .yes ∧ e.facts check_75338733373c_18.condition = .yes ∧
      e.sameSubject check_75338733373c_18.subject = .yes ∧ stageFact check_75338733373c_18 e = .yes ∧
      e.occurrence check_75338733373c_18.action = .yes :=
  positive_iff check_75338733373c_18 e
example : tests check_75338733373c_18 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第四十一条（节选）　既有民用建筑所有权人或者使用权人安装使用可再生能源设施设备的，建设单位、物业服务企业应当为其提供便利条件。
触发事实下的义务记录
-/
def check_fe8bf1208709_41 : Rule :=
  ⟨"既有民用建筑所有权人或者使用权人安装使用可再生能源设施设备的", "建设单位、物业服务企业", "为其提供便利条件", .condition, .duty⟩
theorem rule_fe8bf1208709_41 (e : Evidence) :
    review check_fe8bf1208709_41 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_fe8bf1208709_41.condition = .yes ∧
      e.sameSubject check_fe8bf1208709_41.subject = .yes ∧ stageFact check_fe8bf1208709_41 e = .yes ∧
      e.occurrence check_fe8bf1208709_41.action = .yes :=
  positive_iff check_fe8bf1208709_41 e
example : tests check_fe8bf1208709_41 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
