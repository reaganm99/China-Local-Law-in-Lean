import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责本行政区域内农村人居环境治理综合协调，统筹推进治理工作。
指定主体实际经办的核对
-/
def check_863980df5f08_5 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门", "市、县（市、区）人民政府农业农村主管部门", "负责本行政区域内农村人居环境治理综合协调，统筹推进治理工作", .routine⟩
theorem rule_863980df5f08_5 (e : Evidence) :
    completed check_863980df5f08_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_863980df5f08_5.scope = .yes ∧
    e.identity check_863980df5f08_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_863980df5f08_5.office check_863980df5f08_5.task = .yes ∧
    e.recorded check_863980df5f08_5.office check_863980df5f08_5.task = .yes ∧ routeCheck check_863980df5f08_5.route e = .yes :=
  completed_iff check_863980df5f08_5 e
example : tests check_863980df5f08_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第十一条（节选）　邮政管理部门会同自然资源和规划等部门支持住宅小区、商业楼宇、高等学校、交通枢纽等区域同步规划快递末端服务设施。
指定主体共同办理的核对
-/
def check_f974640b952f_11 : Rule :=
  ⟨"邮政管理部门", "邮政管理部门", "会同自然资源和规划等部门支持住宅小区、商业楼宇、高等学校、交通枢纽等区域同步规划快递末端服务设施", .coordination⟩
theorem rule_f974640b952f_11 (e : Evidence) :
    completed check_f974640b952f_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_f974640b952f_11.scope = .yes ∧
    e.identity check_f974640b952f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f974640b952f_11.office check_f974640b952f_11.task = .yes ∧
    e.recorded check_f974640b952f_11.office check_f974640b952f_11.task = .yes ∧ routeCheck check_f974640b952f_11.route e = .yes :=
  completed_iff check_f974640b952f_11 e
example : tests check_f974640b952f_11 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第十条（节选）　市容和环境卫生主管部门会同当地乡（镇）人民政府、街道办事处合理确定小餐饮集中区域的餐厨废弃物收集容器投放地点。
指定主体共同办理的核对
-/
def check_c3fdeebea18a_10 : Rule :=
  ⟨"市容和环境卫生主管部门", "市容和环境卫生主管部门", "会同当地乡（镇）人民政府、街道办事处合理确定小餐饮集中区域的餐厨废弃物收集容器投放地点", .coordination⟩
theorem rule_c3fdeebea18a_10 (e : Evidence) :
    completed check_c3fdeebea18a_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3fdeebea18a_10.scope = .yes ∧
    e.identity check_c3fdeebea18a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3fdeebea18a_10.office check_c3fdeebea18a_10.task = .yes ∧
    e.recorded check_c3fdeebea18a_10.office check_c3fdeebea18a_10.task = .yes ∧ routeCheck check_c3fdeebea18a_10.route e = .yes :=
  completed_iff check_c3fdeebea18a_10 e
example : tests check_c3fdeebea18a_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
