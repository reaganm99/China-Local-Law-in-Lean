import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十二条（节选）　赋予职务科技成果所有权或者长期使用权的，所在单位应当与科技成果完成人书面约定所有权份额、使用权期限、收益分配比例及方式、转化时限、转化成本分担、转化情况报告、离职后的权利义务以及纠纷解决等重要事项。
触发事实下的义务记录
-/
def check_dffa907e08c8_12 : Rule :=
  ⟨"赋予职务科技成果所有权或者长期使用权的", "所在单位", "与科技成果完成人书面约定所有权份额、使用权期限、收益分配比例及方式、转化时限、转化成本分担、转化情况报告、离职后的权利义务以及纠纷解决等重要事项", .condition, .duty⟩
theorem rule_dffa907e08c8_12 (e : Evidence) :
    review check_dffa907e08c8_12 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_dffa907e08c8_12.condition = .yes ∧
      e.sameSubject check_dffa907e08c8_12.subject = .yes ∧ stageFact check_dffa907e08c8_12 e = .yes ∧
      e.occurrence check_dffa907e08c8_12.action = .yes :=
  positive_iff check_dffa907e08c8_12 e
example : tests check_dffa907e08c8_12 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四条（节选）　村民委员会代行农村集体资产管理职能的，应当根据集体土地所有权归属和集体资产产权归属情况，尊重和体现集体成员意愿，保障和维护其合法权益。
触发事实下的义务记录
-/
def check_59d375b99fa9_4 : Rule :=
  ⟨"村民委员会代行农村集体资产管理职能的", "", "根据集体土地所有权归属和集体资产产权归属情况，尊重和体现集体成员意愿，保障和维护其合法权益", .condition, .duty⟩
theorem rule_59d375b99fa9_4 (e : Evidence) :
    review check_59d375b99fa9_4 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_59d375b99fa9_4.condition = .yes ∧
      e.sameSubject check_59d375b99fa9_4.subject = .yes ∧ stageFact check_59d375b99fa9_4 e = .yes ∧
      e.occurrence check_59d375b99fa9_4.action = .yes :=
  positive_iff check_59d375b99fa9_4 e
example : tests check_59d375b99fa9_4 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十八条（节选）　基层工会主席、副主席任期未满确需变更其工作单位、工作岗位，或者被所在单位认定需要解除劳动合同的，应当事先书面征得本级和上一级工会同意。
触发事实下的义务记录
-/
def check_7c677d2a6b44_28 : Rule :=
  ⟨"基层工会主席、副主席任期未满确需变更其工作单位、工作岗位，或者被所在单位认定需要解除劳动合同的", "", "事先书面征得本级和上一级工会同意", .condition, .duty⟩
theorem rule_7c677d2a6b44_28 (e : Evidence) :
    review check_7c677d2a6b44_28 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_7c677d2a6b44_28.condition = .yes ∧
      e.sameSubject check_7c677d2a6b44_28.subject = .yes ∧ stageFact check_7c677d2a6b44_28 e = .yes ∧
      e.occurrence check_7c677d2a6b44_28.action = .yes :=
  positive_iff check_7c677d2a6b44_28 e
example : tests check_7c677d2a6b44_28 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第二十八条（节选）　电梯使用单位无法确定的，电梯所在地的乡镇人民政府、街道办事处、园区管委会应当督促所有权人确定使用单位，或者指定使用单位。
触发事实下的义务记录
-/
def check_0f7841316b79_28 : Rule :=
  ⟨"电梯使用单位无法确定的", "电梯所在地的乡镇人民政府、街道办事处、园区管委会", "督促所有权人确定使用单位，或者指定使用单位", .condition, .duty⟩
theorem rule_0f7841316b79_28 (e : Evidence) :
    review check_0f7841316b79_28 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0f7841316b79_28.condition = .yes ∧
      e.sameSubject check_0f7841316b79_28.subject = .yes ∧ stageFact check_0f7841316b79_28 e = .yes ∧
      e.occurrence check_0f7841316b79_28.action = .yes :=
  positive_iff check_0f7841316b79_28 e
example : tests check_0f7841316b79_28 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
