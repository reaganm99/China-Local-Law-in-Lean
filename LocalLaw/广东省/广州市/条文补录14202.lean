import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第三十四条（节选）　白云山风景名胜区的保护范围，在白云山风景名胜区总体规划批准公布前，依照1996年3月1日起施行的《广州市白云山风景名胜区保护条例》第二条的规定执行。
指定事件之前的办理记录
-/
def check_3eb914793bf4_34 : Rule :=
  ⟨"白云山风景名胜区的保护范围，在白云山风景名胜区总体规划批准公布", "依照1996年3月1日起施行的《广州市白云山风景名胜区保护条例》第二条的规定执行", .before⟩
theorem rule_3eb914793bf4_34 (e : Evidence) :
    recordedInPhase check_3eb914793bf4_34 e = true ↔ e.sameCase = true ∧
    e.context check_3eb914793bf4_34.anchor = .yes ∧ e.occurrence check_3eb914793bf4_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3eb914793bf4_34.mode e = true :=
  timing_iff check_3eb914793bf4_34 e
example : tests check_3eb914793bf4_34 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
