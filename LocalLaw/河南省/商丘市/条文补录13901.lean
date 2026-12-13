import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十四条（节选）　市人大常委会在人大代表联络站设立基层立法联系点，实施人大代表联络站和基层立法联系点融合建设，实行一个场所两块牌子、两种职能，实现场地、人员、功能融合。
指定主体实际经办的核对
-/
def check_b7bcab7ca50f_14 : Rule :=
  ⟨"市人大常委会", "市人大常委会", "在人大代表联络站设立基层立法联系点，实施人大代表联络站和基层立法联系点融合建设，实行一个场所两块牌子、两种职能，实现场地、人员、功能融合", .routine⟩
theorem rule_b7bcab7ca50f_14 (e : Evidence) :
    completed check_b7bcab7ca50f_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7bcab7ca50f_14.scope = .yes ∧
    e.identity check_b7bcab7ca50f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7bcab7ca50f_14.office check_b7bcab7ca50f_14.task = .yes ∧
    e.recorded check_b7bcab7ca50f_14.office check_b7bcab7ca50f_14.task = .yes ∧ routeCheck check_b7bcab7ca50f_14.route e = .yes :=
  completed_iff check_b7bcab7ca50f_14 e
example : tests check_b7bcab7ca50f_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十七条（节选）　推动区域宣传、文化和旅游（文物）、教育体育等部门和文艺表演团体、演出场所经营单位等相关单位在淮海战役红色主题文艺作品的选题、培育、创作、传播等领域加强合作，共同打造有影响力的淮海战役红色文艺精品。
指定主体实际经办的核对
-/
def check_797cf8e6ff6f_37 : Rule :=
  ⟨"推动区域宣传、文化和旅游（文物）、教育体育等部门和文艺表演团体、演出场所经营单位等相关单位", "推动区域宣传、文化和旅游（文物）、教育体育等部门和文艺表演团体、演出场所经营单位等相关单位", "在淮海战役红色主题文艺作品的选题、培育、创作、传播等领域加强合作，共同打造有影响力的淮海战役红色文艺精品", .routine⟩
theorem rule_797cf8e6ff6f_37 (e : Evidence) :
    completed check_797cf8e6ff6f_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_797cf8e6ff6f_37.scope = .yes ∧
    e.identity check_797cf8e6ff6f_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_797cf8e6ff6f_37.office check_797cf8e6ff6f_37.task = .yes ∧
    e.recorded check_797cf8e6ff6f_37.office check_797cf8e6ff6f_37.task = .yes ∧ routeCheck check_797cf8e6ff6f_37.route e = .yes :=
  completed_iff check_797cf8e6ff6f_37 e
example : tests check_797cf8e6ff6f_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
