import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十条（节选）　在乡村规划范围内使用集体所有土地建设乡镇企业、公共服务设施、公益事业、农村一二三产融合发展项目以及其他符合使用集体所有土地法定条件的新建、改建、扩建行为，建设单位或者个人应当向乡镇人民政府提出申请，由乡镇人民政府提出初审意见后，报县（市）自然资源和规划主管部门核发乡村建设规划许可证。
指定事件之后的办理记录
-/
def check_ad3f4c51018f_30 : Rule :=
  ⟨"在乡村规划范围内使用集体所有土地建设乡镇企业、公共服务设施、公益事业、农村一二三产融合发展项目以及其他符合使用集体所有土地法定条件的新建、改建、扩建行为，建设单位或者个人应当向乡镇人民政府提出申请，由乡镇人民政府提出初审意见", "报县（市）自然资源和规划主管部门核发乡村建设规划许可证", .after⟩
theorem rule_ad3f4c51018f_30 (e : Evidence) :
    recordedInPhase check_ad3f4c51018f_30 e = true ↔ e.sameCase = true ∧
    e.context check_ad3f4c51018f_30.anchor = .yes ∧ e.occurrence check_ad3f4c51018f_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ad3f4c51018f_30.mode e = true :=
  timing_iff check_ad3f4c51018f_30 e
example : tests check_ad3f4c51018f_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
