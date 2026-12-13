import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十九条（节选）　期限届满后，应当及时拆除搭建物和设施，清除废弃物，及时恢复原貌。
指定事件之后的办理记录
-/
def check_5fbb5c80a713_19 : Rule :=
  ⟨"期限届满", "应当及时拆除搭建物和设施，清除废弃物，及时恢复原貌", .after⟩
theorem rule_5fbb5c80a713_19 (e : Evidence) :
    recordedInPhase check_5fbb5c80a713_19 e = true ↔ e.sameCase = true ∧
    e.context check_5fbb5c80a713_19.anchor = .yes ∧ e.occurrence check_5fbb5c80a713_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5fbb5c80a713_19.mode e = true :=
  timing_iff check_5fbb5c80a713_19 e
example : tests check_5fbb5c80a713_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
