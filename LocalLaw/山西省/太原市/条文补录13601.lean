import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第十二条（节选）　利用自有或者他人所有阵地设置的经营性户外广告设施阵地，经阵地所有人同意并与规划行政部门签订协议后，其使用权公开出让，有偿使用。
指定事件之后的办理记录
-/
def check_ade98f2ce3fb_12 : Rule :=
  ⟨"利用自有或者他人所有阵地设置的经营性户外广告设施阵地，经阵地所有人同意并与规划行政部门签订协议", "其使用权公开出让，有偿使用", .after⟩
theorem rule_ade98f2ce3fb_12 (e : Evidence) :
    recordedInPhase check_ade98f2ce3fb_12 e = true ↔ e.sameCase = true ∧
    e.context check_ade98f2ce3fb_12.anchor = .yes ∧ e.occurrence check_ade98f2ce3fb_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ade98f2ce3fb_12.mode e = true :=
  timing_iff check_ade98f2ce3fb_12 e
example : tests check_ade98f2ce3fb_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
