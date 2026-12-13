import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第十六条（节选）　开放式场地用地界线不明的，由自然资源和城乡建设部门依照职权进行划定。
指定主体实际经办的核对
-/
def check_eda5b6702c72_16 : Rule :=
  ⟨"开放式场地用地界线不明的，由", "自然资源和城乡建设部门", "依照职权进行划定", .routine⟩
theorem rule_eda5b6702c72_16 (e : Evidence) :
    completed check_eda5b6702c72_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_eda5b6702c72_16.scope = .yes ∧
    e.identity check_eda5b6702c72_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eda5b6702c72_16.office check_eda5b6702c72_16.task = .yes ∧
    e.recorded check_eda5b6702c72_16.office check_eda5b6702c72_16.task = .yes ∧ routeCheck check_eda5b6702c72_16.route e = .yes :=
  completed_iff check_eda5b6702c72_16 e
example : tests check_eda5b6702c72_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第七条（节选）　市和市辖区城市管理主管部门的具体管理内容、执法事项和区域由市人民政府确定。
指定主体实际经办的核对
-/
def check_43dd72750018_7 : Rule :=
  ⟨"市和市辖区城市管理主管部门的具体管理内容、执法事项和区域由", "市人民政府", "确定", .routine⟩
theorem rule_43dd72750018_7 (e : Evidence) :
    completed check_43dd72750018_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_43dd72750018_7.scope = .yes ∧
    e.identity check_43dd72750018_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43dd72750018_7.office check_43dd72750018_7.task = .yes ∧
    e.recorded check_43dd72750018_7.office check_43dd72750018_7.task = .yes ∧ routeCheck check_43dd72750018_7.route e = .yes :=
  completed_iff check_43dd72750018_7 e
example : tests check_43dd72750018_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
