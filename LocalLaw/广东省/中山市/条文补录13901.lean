import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第八条（节选）　市人民政府及有关部门根据行业共性特点，会同珠海市、江门市人民政府及有关部门研究固体废物分行业污染防治政策措施，共同推动有关行业源头减量和资源化利用。
指定主体实际经办的核对
-/
def check_aaae104b5097_8 : Rule :=
  ⟨"市人民政府及有关部门", "市人民政府及有关部门", "根据行业共性特点，会同珠海市、江门市人民政府及有关部门研究固体废物分行业污染防治政策措施，共同推动有关行业源头减量和资源化利用", .routine⟩
theorem rule_aaae104b5097_8 (e : Evidence) :
    completed check_aaae104b5097_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_aaae104b5097_8.scope = .yes ∧
    e.identity check_aaae104b5097_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aaae104b5097_8.office check_aaae104b5097_8.task = .yes ∧
    e.recorded check_aaae104b5097_8.office check_aaae104b5097_8.task = .yes ∧ routeCheck check_aaae104b5097_8.route e = .yes :=
  completed_iff check_aaae104b5097_8 e
example : tests check_aaae104b5097_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第十二条（节选）　市人民政府会同珠海市、江门市人民政府开展固体废物综合利用合作，支持采用先进适用技术，完善固体废物综合利用方式，提高综合利用水平，降低固体废物填埋处置量。
指定主体共同办理的核对
-/
def check_aaae104b5097_12 : Rule :=
  ⟨"市人民政府", "市人民政府", "会同珠海市、江门市人民政府开展固体废物综合利用合作，支持采用先进适用技术，完善固体废物综合利用方式，提高综合利用水平，降低固体废物填埋处置量", .coordination⟩
theorem rule_aaae104b5097_12 (e : Evidence) :
    completed check_aaae104b5097_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_aaae104b5097_12.scope = .yes ∧
    e.identity check_aaae104b5097_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aaae104b5097_12.office check_aaae104b5097_12.task = .yes ∧
    e.recorded check_aaae104b5097_12.office check_aaae104b5097_12.task = .yes ∧ routeCheck check_aaae104b5097_12.route e = .yes :=
  completed_iff check_aaae104b5097_12 e
example : tests check_aaae104b5097_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第五条（节选）　市排水主管部门负责统筹和指导全市排水及排水设施规划、建设、运行、维护、内涝防治等工作，并负责组织实施本条例。
指定主体实际经办的核对
-/
def check_90f6773ccffc_5 : Rule :=
  ⟨"市排水主管部门", "市排水主管部门", "负责统筹和指导全市排水及排水设施规划、建设、运行、维护、内涝防治等工作，并负责组织实施本条例", .routine⟩
theorem rule_90f6773ccffc_5 (e : Evidence) :
    completed check_90f6773ccffc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_90f6773ccffc_5.scope = .yes ∧
    e.identity check_90f6773ccffc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_90f6773ccffc_5.office check_90f6773ccffc_5.task = .yes ∧
    e.recorded check_90f6773ccffc_5.office check_90f6773ccffc_5.task = .yes ∧ routeCheck check_90f6773ccffc_5.route e = .yes :=
  completed_iff check_90f6773ccffc_5 e
example : tests check_90f6773ccffc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
