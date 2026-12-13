import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第八条（节选）　业主不能参加业主大会会议的，可以书面委托代理人参加或者在业主身份确认的前提下，采用视频等信息化技术手段参与业主大会表决方式参与投票。
触发事实下的可选路径记录
-/
def check_964f80f2700f_8 : Rule :=
  ⟨"业主不能参加业主大会会议的", "", "书面委托代理人参加或者在业主身份确认的前提下，采用视频等信息化技术手段参与业主大会表决方式参与投票", .condition, .option⟩
theorem rule_964f80f2700f_8 (e : Evidence) :
    review check_964f80f2700f_8 e = .selected ↔ e.scope = .yes ∧ e.facts check_964f80f2700f_8.condition = .yes ∧
      e.sameSubject check_964f80f2700f_8.subject = .yes ∧ stageFact check_964f80f2700f_8 e = .yes ∧
      e.occurrence check_964f80f2700f_8.action = .yes :=
  positive_iff check_964f80f2700f_8 e
example : tests check_964f80f2700f_8 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
