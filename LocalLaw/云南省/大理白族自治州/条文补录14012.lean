import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第六条（节选）　经同意后，方可修改，并按照原审批程序报送审批。
指定事件之后的办理记录
-/
def check_5fc6dee5a2ec_6 : Rule :=
  ⟨"经同意", "方可修改，并按照原审批程序报送审批", .after⟩
theorem rule_5fc6dee5a2ec_6 (e : Evidence) :
    recordedInPhase check_5fc6dee5a2ec_6 e = true ↔ e.sameCase = true ∧
    e.context check_5fc6dee5a2ec_6.anchor = .yes ∧ e.occurrence check_5fc6dee5a2ec_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5fc6dee5a2ec_6.mode e = true :=
  timing_iff check_5fc6dee5a2ec_6 e
example : tests check_5fc6dee5a2ec_6 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十五条（节选）　单位和个人征得被推荐人的同意后，可以向自治州、县（市）人民政府文化行政主管部门推荐代表性传承人。
指定事件之后的办理记录
-/
def check_c2540e3171f2_15 : Rule :=
  ⟨"单位和个人征得被推荐人的同意", "可以向自治州、县（市）人民政府文化行政主管部门推荐代表性传承人", .after⟩
theorem rule_c2540e3171f2_15 (e : Evidence) :
    recordedInPhase check_c2540e3171f2_15 e = true ↔ e.sameCase = true ∧
    e.context check_c2540e3171f2_15.anchor = .yes ∧ e.occurrence check_c2540e3171f2_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c2540e3171f2_15.mode e = true :=
  timing_iff check_c2540e3171f2_15 e
example : tests check_c2540e3171f2_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
