import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十三条（节选）　自治州、县（市）承担红色资源保护传承指导工作的机构会同有关主管部门，按照红色资源的认定标准和认定办法，根据专项调查结果，拟订本级红色资源名录，向社会公示征求意见后，由本级人民政府核定公布。
指定事件之后的办理记录
-/
def check_2f393b72f51d_13 : Rule :=
  ⟨"自治州、县（市）承担红色资源保护传承指导工作的机构会同有关主管部门，按照红色资源的认定标准和认定办法，根据专项调查结果，拟订本级红色资源名录，向社会公示征求意见", "由本级人民政府核定公布", .after⟩
theorem rule_2f393b72f51d_13 (e : Evidence) :
    recordedInPhase check_2f393b72f51d_13 e = true ↔ e.sameCase = true ∧
    e.context check_2f393b72f51d_13.anchor = .yes ∧ e.occurrence check_2f393b72f51d_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2f393b72f51d_13.mode e = true :=
  timing_iff check_2f393b72f51d_13 e
example : tests check_2f393b72f51d_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十四条（节选）　有关主管部门在受理红色资源认定申请后，应当组织召开专家论证会进行论证，必要时可开展实地调查或者现场勘查，形成综合意见后提交县（市）红色资源保护传承联席会议审议认定。
指定事件之后的办理记录
-/
def check_2f393b72f51d_14 : Rule :=
  ⟨"有关主管部门在受理红色资源认定申请", "应当组织召开专家论证会进行论证，必要时可开展实地调查或者现场勘查，形成综合意见后提交县（市）红色资源保护传承联席会议审议认定", .after⟩
theorem rule_2f393b72f51d_14 (e : Evidence) :
    recordedInPhase check_2f393b72f51d_14 e = true ↔ e.sameCase = true ∧
    e.context check_2f393b72f51d_14.anchor = .yes ∧ e.occurrence check_2f393b72f51d_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2f393b72f51d_14.mode e = true :=
  timing_iff check_2f393b72f51d_14 e
example : tests check_2f393b72f51d_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
