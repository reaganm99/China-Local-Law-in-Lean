import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十八条（节选）　对有权属争议的中小学校、幼儿园用地，在争议解决前，任何单位和个人不得改变土地利用现状。
前置时点下的禁令记录
-/
def check_913ff38b5243_18 : Rule :=
  ⟨"对有权属争议的中小学校、幼儿园用地，在争议解决前", "任何单位和个人", "改变土地利用现状", .before, .ban⟩
theorem rule_913ff38b5243_18 (e : Evidence) :
    review check_913ff38b5243_18 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_913ff38b5243_18.condition = .yes ∧
      e.sameSubject check_913ff38b5243_18.subject = .yes ∧ stageFact check_913ff38b5243_18 e = .yes ∧
      e.occurrence check_913ff38b5243_18.action = .yes :=
  positive_iff check_913ff38b5243_18 e
example : tests check_913ff38b5243_18 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .prohibitedAct, .otherStage, .otherStage] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第二十八条（节选）　在户外广告设施设置许可期限内因城市规划调整、公共基础设施建设等涉及公共利益需要拆除户外广告设施，给户外广告设置者造成经济损失的，应当依法给予补偿。
触发事实下的义务记录
-/
def check_eb1a1ed4a351_28 : Rule :=
  ⟨"在户外广告设施设置许可期限内因城市规划调整、公共基础设施建设等涉及公共利益需要拆除户外广告设施，给户外广告设置者造成经济损失的", "", "依法给予补偿", .condition, .duty⟩
theorem rule_eb1a1ed4a351_28 (e : Evidence) :
    review check_eb1a1ed4a351_28 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_eb1a1ed4a351_28.condition = .yes ∧
      e.sameSubject check_eb1a1ed4a351_28.subject = .yes ∧ stageFact check_eb1a1ed4a351_28 e = .yes ∧
      e.occurrence check_eb1a1ed4a351_28.action = .yes :=
  positive_iff check_eb1a1ed4a351_28 e
example : tests check_eb1a1ed4a351_28 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十八条（节选）　各级人民政府在收到同级人民代表大会常务委员会或乡(镇)人民代表大会关于实行行政执法责任制情况的决定、决议或责成自行复查、纠正的违法执法案件后，应当在规定的期限内将决定、决议的落实情况和自行复查及处理结果，向同级人民代表大会常务委员会或乡(镇)人民代表大会报告。
后续时点下的义务记录
-/
def check_2ce60144cea6_28 : Rule :=
  ⟨"各级人民政府在收到同级人民代表大会常务委员会或乡(镇)人民代表大会关于实行行政执法责任制情况的决定、决议或责成自行复查、纠正的违法执法案件后", "", "在规定的期限内将决定、决议的落实情况和自行复查及处理结果，向同级人民代表大会常务委员会或乡(镇)人民代表大会报告", .after, .duty⟩
theorem rule_2ce60144cea6_28 (e : Evidence) :
    review check_2ce60144cea6_28 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2ce60144cea6_28.condition = .yes ∧
      e.sameSubject check_2ce60144cea6_28.subject = .yes ∧ stageFact check_2ce60144cea6_28 e = .yes ∧
      e.occurrence check_2ce60144cea6_28.action = .yes :=
  positive_iff check_2ce60144cea6_28 e
example : tests check_2ce60144cea6_28 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

end LocalLaw.Supplement
