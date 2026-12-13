import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第二十一条（节选）　（三）常住城镇或在异地做工、经商、办企业的居民，有居住证的，可以在现居住地登记。
触发事实下的可选路径记录
-/
def check_8cc259167bfe_21 : Rule :=
  ⟨"（三）常住城镇或在异地做工、经商、办企业的居民，有居住证的", "", "在现居住地登记", .condition, .option⟩
theorem rule_8cc259167bfe_21 (e : Evidence) :
    review check_8cc259167bfe_21 e = .selected ↔ e.scope = .yes ∧ e.facts check_8cc259167bfe_21.condition = .yes ∧
      e.sameSubject check_8cc259167bfe_21.subject = .yes ∧ stageFact check_8cc259167bfe_21 e = .yes ∧
      e.occurrence check_8cc259167bfe_21.action = .yes :=
  positive_iff check_8cc259167bfe_21 e
example : tests check_8cc259167bfe_21 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第三十五条（节选）　县级以上人民政府确定征地补偿安置方案后，应当组织有关部门与拟征收土地的所有权人、使用权人签订征地补偿安置协议。
后续时点下的义务记录
-/
def check_ee9f3207d4c1_35 : Rule :=
  ⟨"县级以上人民政府确定征地补偿安置方案后", "", "组织有关部门与拟征收土地的所有权人、使用权人签订征地补偿安置协议", .after, .duty⟩
theorem rule_ee9f3207d4c1_35 (e : Evidence) :
    review check_ee9f3207d4c1_35 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ee9f3207d4c1_35.condition = .yes ∧
      e.sameSubject check_ee9f3207d4c1_35.subject = .yes ∧ stageFact check_ee9f3207d4c1_35 e = .yes ∧
      e.occurrence check_ee9f3207d4c1_35.action = .yes :=
  positive_iff check_ee9f3207d4c1_35 e
example : tests check_ee9f3207d4c1_35 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

end LocalLaw.Supplement
