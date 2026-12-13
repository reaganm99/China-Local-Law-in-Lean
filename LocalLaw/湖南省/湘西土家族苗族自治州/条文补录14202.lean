import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第三十五条（节选）　本条例经湖南省人民代表大会常务委员会批准，由湘西土家族苗族自治州人民代表大会常务委员会公布，自2018年3月1日起施行。
指定主体实际经办的核对
-/
def check_e88c8f675ce4_35 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准，由", "湘西土家族苗族自治州人民代表大会常务委员会", "公布，自2018年3月1日起施行", .routine⟩
theorem rule_e88c8f675ce4_35 (e : Evidence) :
    completed check_e88c8f675ce4_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_e88c8f675ce4_35.scope = .yes ∧
    e.identity check_e88c8f675ce4_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e88c8f675ce4_35.office check_e88c8f675ce4_35.task = .yes ∧
    e.recorded check_e88c8f675ce4_35.office check_e88c8f675ce4_35.task = .yes ∧ routeCheck check_e88c8f675ce4_35.route e = .yes :=
  completed_iff check_e88c8f675ce4_35 e
example : tests check_e88c8f675ce4_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第二十三条（节选）　本条例经湖南省人民代表大会常务委员会批准，由湘西土家族苗族自治州人民代表大会常务委员会公布，自2017年1月1日起施行。
指定主体实际经办的核对
-/
def check_2b25ea31b048_23 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准，由", "湘西土家族苗族自治州人民代表大会常务委员会", "公布，自2017年1月1日起施行", .routine⟩
theorem rule_2b25ea31b048_23 (e : Evidence) :
    completed check_2b25ea31b048_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b25ea31b048_23.scope = .yes ∧
    e.identity check_2b25ea31b048_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b25ea31b048_23.office check_2b25ea31b048_23.task = .yes ∧
    e.recorded check_2b25ea31b048_23.office check_2b25ea31b048_23.task = .yes ∧ routeCheck check_2b25ea31b048_23.route e = .yes :=
  completed_iff check_2b25ea31b048_23 e
example : tests check_2b25ea31b048_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
