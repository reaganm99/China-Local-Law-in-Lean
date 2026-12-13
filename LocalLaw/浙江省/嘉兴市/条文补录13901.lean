import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第二十七条（节选）　本条例施行前由综合行政执法部门核发的养犬准养登记证明，继续有效。
指定主体实际经办的核对
-/
def check_9afbb6882797_27 : Rule :=
  ⟨"本条例施行前由", "综合行政执法部门", "核发的养犬准养登记证明，继续有效", .routine⟩
theorem rule_9afbb6882797_27 (e : Evidence) :
    completed check_9afbb6882797_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_9afbb6882797_27.scope = .yes ∧
    e.identity check_9afbb6882797_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9afbb6882797_27.office check_9afbb6882797_27.task = .yes ∧
    e.recorded check_9afbb6882797_27.office check_9afbb6882797_27.task = .yes ∧ routeCheck check_9afbb6882797_27.route e = .yes :=
  completed_iff check_9afbb6882797_27 e
example : tests check_9afbb6882797_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十二条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构会同市有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
指定主体共同办理的核对
-/
def check_75f964af02f9_52 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", "市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", "会同市有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .coordination⟩
theorem rule_75f964af02f9_52 (e : Evidence) :
    completed check_75f964af02f9_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_75f964af02f9_52.scope = .yes ∧
    e.identity check_75f964af02f9_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75f964af02f9_52.office check_75f964af02f9_52.task = .yes ∧
    e.recorded check_75f964af02f9_52.office check_75f964af02f9_52.task = .yes ∧ routeCheck check_75f964af02f9_52.route e = .yes :=
  completed_iff check_75f964af02f9_52 e
example : tests check_75f964af02f9_52 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
