import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十八条（节选）　州级、县级传统村落保护发展规划编制完成后，应当报本级人民政府批准。
指定事件之后的办理记录
-/
def check_2523b0ec3d4b_18 : Rule :=
  ⟨"州级、县级传统村落保护发展规划编制完成", "应当报本级人民政府批准", .after⟩
theorem rule_2523b0ec3d4b_18 (e : Evidence) :
    recordedInPhase check_2523b0ec3d4b_18 e = true ↔ e.sameCase = true ∧
    e.context check_2523b0ec3d4b_18.anchor = .yes ∧ e.occurrence check_2523b0ec3d4b_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2523b0ec3d4b_18.mode e = true :=
  timing_iff check_2523b0ec3d4b_18 e
example : tests check_2523b0ec3d4b_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十四条（节选）　供水企业和自建供水设施的单位应当加强供水设施的维护管理，定期对供水管网进行巡查，发现漏损或者接到漏损报告后，应当及时赶赴现场处理。
指定事件之后的办理记录
-/
def check_5548bee23828_34 : Rule :=
  ⟨"供水企业和自建供水设施的单位应当加强供水设施的维护管理，定期对供水管网进行巡查，发现漏损或者接到漏损报告", "应当及时赶赴现场处理", .after⟩
theorem rule_5548bee23828_34 (e : Evidence) :
    recordedInPhase check_5548bee23828_34 e = true ↔ e.sameCase = true ∧
    e.context check_5548bee23828_34.anchor = .yes ∧ e.occurrence check_5548bee23828_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5548bee23828_34.mode e = true :=
  timing_iff check_5548bee23828_34 e
example : tests check_5548bee23828_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
