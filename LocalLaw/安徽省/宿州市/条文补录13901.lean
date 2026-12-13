import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第六条（节选）　开发区、风景区的管理机构承担市、县（区）人民政府指定区域内的市容治理具体工作。
指定主体实际经办的核对
-/
def check_14f988fc7124_6 : Rule :=
  ⟨"开发区、风景区的管理机构", "开发区、风景区的管理机构", "承担市、县（区）人民政府指定区域内的市容治理具体工作", .routine⟩
theorem rule_14f988fc7124_6 (e : Evidence) :
    completed check_14f988fc7124_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_14f988fc7124_6.scope = .yes ∧
    e.identity check_14f988fc7124_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14f988fc7124_6.office check_14f988fc7124_6.task = .yes ∧
    e.recorded check_14f988fc7124_6.office check_14f988fc7124_6.task = .yes ∧ routeCheck check_14f988fc7124_6.route e = .yes :=
  completed_iff check_14f988fc7124_6 e
example : tests check_14f988fc7124_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三十七条（节选）　推动区域宣传、文化和旅游、教育等部门和文艺表演团体、演出场所经营单位等有关单位在淮海战役红色主题文艺作品的选题、培育、传播等领域加强合作，共同打造有影响力的红色文艺精品。
指定主体实际经办的核对
-/
def check_194f2de6a466_37 : Rule :=
  ⟨"推动区域宣传、文化和旅游、教育等部门和文艺表演团体、演出场所经营单位等有关单位", "推动区域宣传、文化和旅游、教育等部门和文艺表演团体、演出场所经营单位等有关单位", "在淮海战役红色主题文艺作品的选题、培育、传播等领域加强合作，共同打造有影响力的红色文艺精品", .routine⟩
theorem rule_194f2de6a466_37 (e : Evidence) :
    completed check_194f2de6a466_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_194f2de6a466_37.scope = .yes ∧
    e.identity check_194f2de6a466_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_194f2de6a466_37.office check_194f2de6a466_37.task = .yes ∧
    e.recorded check_194f2de6a466_37.office check_194f2de6a466_37.task = .yes ∧ routeCheck check_194f2de6a466_37.route e = .yes :=
  completed_iff check_194f2de6a466_37 e
example : tests check_194f2de6a466_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
