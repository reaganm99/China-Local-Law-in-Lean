import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十条（节选）　充分发挥人民政协、民主党派、工商联、人民团体监督以及新闻媒体、社会公众监督的作用，多渠道加强对营商环境的监督。
指定主体实际经办的核对
-/
def check_3f81740941e3_60 : Rule :=
  ⟨"充分发挥人民政协、民主党派、工商联、人民团体", "充分发挥人民政协、民主党派、工商联、人民团体", "监督以及新闻媒体、社会公众监督的作用，多渠道加强对营商环境的监督", .routine⟩
theorem rule_3f81740941e3_60 (e : Evidence) :
    completed check_3f81740941e3_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f81740941e3_60.scope = .yes ∧
    e.identity check_3f81740941e3_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f81740941e3_60.office check_3f81740941e3_60.task = .yes ∧
    e.recorded check_3f81740941e3_60.office check_3f81740941e3_60.task = .yes ∧ routeCheck check_3f81740941e3_60.route e = .yes :=
  completed_iff check_3f81740941e3_60 e
example : tests check_3f81740941e3_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第五条（节选）　各级人民政府按照统一规划、合理布局、适当集中、节约用地、保护环境的原则,制定优惠政策,引导和鼓励乡镇企业向小城镇、工业园区集中发展。
指定主体实际经办的核对
-/
def check_e36ff1fd41be_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "按照统一规划、合理布局、适当集中、节约用地、保护环境的原则,制定优惠政策,引导和鼓励乡镇企业向小城镇、工业园区集中发展", .routine⟩
theorem rule_e36ff1fd41be_5 (e : Evidence) :
    completed check_e36ff1fd41be_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e36ff1fd41be_5.scope = .yes ∧
    e.identity check_e36ff1fd41be_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e36ff1fd41be_5.office check_e36ff1fd41be_5.task = .yes ∧
    e.recorded check_e36ff1fd41be_5.office check_e36ff1fd41be_5.task = .yes ∧ routeCheck check_e36ff1fd41be_5.route e = .yes :=
  completed_iff check_e36ff1fd41be_5 e
example : tests check_e36ff1fd41be_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
