import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第三十一条（节选）　自然资源和规划部门依法对养老服务机构规划用地等进行监督检查。
指定主体实际经办的核对
-/
def check_3ac151d1dd43_31 : Rule :=
  ⟨"自然资源和规划部门", "自然资源和规划部门", "依法对养老服务机构规划用地等进行监督检查", .routine⟩
theorem rule_3ac151d1dd43_31 (e : Evidence) :
    completed check_3ac151d1dd43_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_3ac151d1dd43_31.scope = .yes ∧
    e.identity check_3ac151d1dd43_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3ac151d1dd43_31.office check_3ac151d1dd43_31.task = .yes ∧
    e.recorded check_3ac151d1dd43_31.office check_3ac151d1dd43_31.task = .yes ∧ routeCheck check_3ac151d1dd43_31.route e = .yes :=
  completed_iff check_3ac151d1dd43_31 e
example : tests check_3ac151d1dd43_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第五条（节选）　建筑装饰装修行业协会依照章程规定，加强行业自律，规范行业行为，协助相关部门处理涉及装饰装修工程的投诉和举报，促进建筑装饰装修行业健康发展。
指定主体实际经办的核对
-/
def check_0ce9a52758d8_5 : Rule :=
  ⟨"建筑装饰装修行业协会", "建筑装饰装修行业协会", "依照章程规定，加强行业自律，规范行业行为，协助相关部门处理涉及装饰装修工程的投诉和举报，促进建筑装饰装修行业健康发展", .routine⟩
theorem rule_0ce9a52758d8_5 (e : Evidence) :
    completed check_0ce9a52758d8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ce9a52758d8_5.scope = .yes ∧
    e.identity check_0ce9a52758d8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ce9a52758d8_5.office check_0ce9a52758d8_5.task = .yes ∧
    e.recorded check_0ce9a52758d8_5.office check_0ce9a52758d8_5.task = .yes ∧ routeCheck check_0ce9a52758d8_5.route e = .yes :=
  completed_iff check_0ce9a52758d8_5 e
example : tests check_0ce9a52758d8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
