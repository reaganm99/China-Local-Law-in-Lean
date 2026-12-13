import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第九条（节选）　州、县（市）人民政府水行政主管部门编制本行政区域水资源保护规划，征求有关部门意见后，报本级人民政府批准，并报上一级水行政主管部门备案。
指定事件之后的办理记录
-/
def check_77c69c4c8cf1_9 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门编制本行政区域水资源保护规划，征求有关部门意见", "报本级人民政府批准，并报上一级水行政主管部门备案", .after⟩
theorem rule_77c69c4c8cf1_9 (e : Evidence) :
    recordedInPhase check_77c69c4c8cf1_9 e = true ↔ e.sameCase = true ∧
    e.context check_77c69c4c8cf1_9.anchor = .yes ∧ e.occurrence check_77c69c4c8cf1_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_77c69c4c8cf1_9.mode e = true :=
  timing_iff check_77c69c4c8cf1_9 e
example : tests check_77c69c4c8cf1_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十六条（节选）　需要取用矿泉水、地热水的单位和个人，应当在依法取得取水许可证并办理相关手续后，按照取水许可规定取水。
指定事件之后的办理记录
-/
def check_77c69c4c8cf1_26 : Rule :=
  ⟨"需要取用矿泉水、地热水的单位和个人，应当在依法取得取水许可证并办理相关手续", "按照取水许可规定取水", .after⟩
theorem rule_77c69c4c8cf1_26 (e : Evidence) :
    recordedInPhase check_77c69c4c8cf1_26 e = true ↔ e.sameCase = true ∧
    e.context check_77c69c4c8cf1_26.anchor = .yes ∧ e.occurrence check_77c69c4c8cf1_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_77c69c4c8cf1_26.mode e = true :=
  timing_iff check_77c69c4c8cf1_26 e
example : tests check_77c69c4c8cf1_26 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
