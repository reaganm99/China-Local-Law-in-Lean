import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第六条（节选）　嘎查村集体经济组织或者嘎查村民委员会发包的，不得改变嘎查村内各集体经济组织农牧民集体所有的土地所有权。
触发事实下的禁令记录
-/
def check_b4e427d19eb2_6 : Rule :=
  ⟨"嘎查村集体经济组织或者嘎查村民委员会发包的", "", "改变嘎查村内各集体经济组织农牧民集体所有的土地所有权", .condition, .ban⟩
theorem rule_b4e427d19eb2_6 (e : Evidence) :
    review check_b4e427d19eb2_6 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_b4e427d19eb2_6.condition = .yes ∧
      e.sameSubject check_b4e427d19eb2_6.subject = .yes ∧ stageFact check_b4e427d19eb2_6 e = .yes ∧
      e.occurrence check_b4e427d19eb2_6.action = .yes :=
  positive_iff check_b4e427d19eb2_6 e
example : tests check_b4e427d19eb2_6 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第七十六条（节选）　（二）数据资源，是指以电子化形式记录、保存的，可以通过云计算、大数据、人工智能等技术分析处理，并可供社会化再利用的各类信息资源的集合，包括公共数据和非公共数据。
触发事实下的可选路径记录
-/
def check_dcd531c30732_76 : Rule :=
  ⟨"（二）数据资源，是指以电子化形式记录、保存的", "", "通过云计算、大数据、人工智能等技术分析处理，并可供社会化再利用的各类信息资源的集合，包括公共数据和非公共数据", .condition, .option⟩
theorem rule_dcd531c30732_76 (e : Evidence) :
    review check_dcd531c30732_76 e = .selected ↔ e.scope = .yes ∧ e.facts check_dcd531c30732_76.condition = .yes ∧
      e.sameSubject check_dcd531c30732_76.subject = .yes ∧ stageFact check_dcd531c30732_76 e = .yes ∧
      e.occurrence check_dcd531c30732_76.action = .yes :=
  positive_iff check_dcd531c30732_76 e
example : tests check_dcd531c30732_76 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
