import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第六十条（节选）　建筑物及其附属设施的维修资金的具体管理办法，由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_a557d4ea7abe_60 : Rule :=
  ⟨"建筑物及其附属设施的维修资金的具体管理办法，由", "市人民政府", "另行制定", .routine⟩
theorem rule_a557d4ea7abe_60 (e : Evidence) :
    completed check_a557d4ea7abe_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_a557d4ea7abe_60.scope = .yes ∧
    e.identity check_a557d4ea7abe_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a557d4ea7abe_60.office check_a557d4ea7abe_60.task = .yes ∧
    e.recorded check_a557d4ea7abe_60.office check_a557d4ea7abe_60.task = .yes ∧ routeCheck check_a557d4ea7abe_60.route e = .yes :=
  completed_iff check_a557d4ea7abe_60 e
example : tests check_a557d4ea7abe_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第二十一条（节选）　身份不明的遗体火化后，骨灰保留三年，超过三年仍无人认领的，骨灰由殡葬服务机构采取生态安葬方式安置。
指定主体实际经办的核对
-/
def check_2015f1aeed8e_21 : Rule :=
  ⟨"身份不明的遗体火化后，骨灰保留三年，超过三年仍无人认领的，骨灰由", "殡葬服务机构", "采取生态安葬方式安置", .routine⟩
theorem rule_2015f1aeed8e_21 (e : Evidence) :
    completed check_2015f1aeed8e_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_2015f1aeed8e_21.scope = .yes ∧
    e.identity check_2015f1aeed8e_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2015f1aeed8e_21.office check_2015f1aeed8e_21.task = .yes ∧
    e.recorded check_2015f1aeed8e_21.office check_2015f1aeed8e_21.task = .yes ∧ routeCheck check_2015f1aeed8e_21.route e = .yes :=
  completed_iff check_2015f1aeed8e_21 e
example : tests check_2015f1aeed8e_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
