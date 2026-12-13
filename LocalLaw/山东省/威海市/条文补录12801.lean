import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第六条（节选）　本市与胶东经济圈其他四个设区的市协同推进下列海洋牧场管理工作：（一）编制海洋牧场规划时相互衔接；（二）建立海洋牧场管理信息沟通和重大事件通报制度，实现海洋牧场管理信息共享；（三）建立执法联动响应和协作机制；（四）其他协商确定的合作事项。
列举事项的分项归属
-/
def check_d5cae19aab85_6 : Rule :=
  ⟨"本市与胶东经济圈其他四个设区的市协同推进下列海洋牧场管理工作：", .candidate, ["编制海洋牧场规划时相互衔接", "建立海洋牧场管理信息沟通和重大事件通报制度，实现海洋牧场管理信息共享", "建立执法联动响应和协作机制", "其他协商确定的合作事项"]⟩
theorem rule_d5cae19aab85_6 (e : Evidence) :
    confirmed check_d5cae19aab85_6 e = true ↔ e.sameCase = true ∧ e.common check_d5cae19aab85_6.head = .yes ∧
      (∃ s ∈ check_d5cae19aab85_6.items, matched check_d5cae19aab85_6 e s = true) ∧
      (requiresAll check_d5cae19aab85_6.mode = true → ∀ s ∈ check_d5cae19aab85_6.items, accounted check_d5cae19aab85_6 e s = true) :=
  confirmed_iff check_d5cae19aab85_6 e
set_option maxRecDepth 4096 in
example : tests check_d5cae19aab85_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
