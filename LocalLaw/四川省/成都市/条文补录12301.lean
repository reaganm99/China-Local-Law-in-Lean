import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第九条（节选）　未经依法公布的，不得作为城乡规划管理的依据。
触发事实下的禁令记录
-/
def check_4c9598dcd48e_9 : Rule :=
  ⟨"未经依法公布的", "", "作为城乡规划管理的依据", .condition, .ban⟩
theorem rule_4c9598dcd48e_9 (e : Evidence) :
    review check_4c9598dcd48e_9 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_4c9598dcd48e_9.condition = .yes ∧
      e.sameSubject check_4c9598dcd48e_9.subject = .yes ∧ stageFact check_4c9598dcd48e_9 e = .yes ∧
      e.occurrence check_4c9598dcd48e_9.action = .yes :=
  positive_iff check_4c9598dcd48e_9 e
example : tests check_4c9598dcd48e_9 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十一条（节选）　本市行政区域内的全国重点、省级、市级、县级文物保护单位，符合大遗址申报条件的，其所在地区（市）县人民政府可以申报大遗址。
触发事实下的可选路径记录
-/
def check_0dc2fec6ae05_11 : Rule :=
  ⟨"本市行政区域内的全国重点、省级、市级、县级文物保护单位，符合大遗址申报条件的", "其所在地区（市）县人民政府", "申报大遗址", .condition, .option⟩
theorem rule_0dc2fec6ae05_11 (e : Evidence) :
    review check_0dc2fec6ae05_11 e = .selected ↔ e.scope = .yes ∧ e.facts check_0dc2fec6ae05_11.condition = .yes ∧
      e.sameSubject check_0dc2fec6ae05_11.subject = .yes ∧ stageFact check_0dc2fec6ae05_11 e = .yes ∧
      e.occurrence check_0dc2fec6ae05_11.action = .yes :=
  positive_iff check_0dc2fec6ae05_11 e
example : tests check_0dc2fec6ae05_11 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
