import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十九条（节选）　卡山自然保护区内已经设置的商业探矿权、采矿权和取水权，由自治区人民政府组织有关主管部门制定退出方案。
指定主体实际经办的核对
-/
def check_0741402ce39f_19 : Rule :=
  ⟨"卡山自然保护区内已经设置的商业探矿权、采矿权和取水权，由", "自治区人民政府", "组织有关主管部门制定退出方案", .routine⟩
theorem rule_0741402ce39f_19 (e : Evidence) :
    completed check_0741402ce39f_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_0741402ce39f_19.scope = .yes ∧
    e.identity check_0741402ce39f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0741402ce39f_19.office check_0741402ce39f_19.task = .yes ∧
    e.recorded check_0741402ce39f_19.office check_0741402ce39f_19.task = .yes ∧ routeCheck check_0741402ce39f_19.route e = .yes :=
  completed_iff check_0741402ce39f_19 e
example : tests check_0741402ce39f_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十二条（节选）　对涉及多个单位职责范围的，由首先接到的单位会同其他单位共同处理。
指定主体共同办理的核对
-/
def check_52977c5b15ff_12 : Rule :=
  ⟨"对涉及多个单位职责范围的，由", "首先接到的单位", "会同其他单位共同处理", .coordination⟩
theorem rule_52977c5b15ff_12 (e : Evidence) :
    completed check_52977c5b15ff_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_52977c5b15ff_12.scope = .yes ∧
    e.identity check_52977c5b15ff_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_52977c5b15ff_12.office check_52977c5b15ff_12.task = .yes ∧
    e.recorded check_52977c5b15ff_12.office check_52977c5b15ff_12.task = .yes ∧ routeCheck check_52977c5b15ff_12.route e = .yes :=
  completed_iff check_52977c5b15ff_12 e
example : tests check_52977c5b15ff_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十七条（节选）　人身安全保护令由人民法院以裁定形式作出，分为一般人身安全保护令和紧急人身安全保护令。
指定主体实际经办的核对
-/
def check_52977c5b15ff_27 : Rule :=
  ⟨"人身安全保护令由", "人民法院", "以裁定形式作出，分为一般人身安全保护令和紧急人身安全保护令", .routine⟩
theorem rule_52977c5b15ff_27 (e : Evidence) :
    completed check_52977c5b15ff_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_52977c5b15ff_27.scope = .yes ∧
    e.identity check_52977c5b15ff_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_52977c5b15ff_27.office check_52977c5b15ff_27.task = .yes ∧
    e.recorded check_52977c5b15ff_27.office check_52977c5b15ff_27.task = .yes ∧ routeCheck check_52977c5b15ff_27.route e = .yes :=
  completed_iff check_52977c5b15ff_27 e
example : tests check_52977c5b15ff_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十七条（节选）　本级人民政府组织相关部门实施。
指定主体实际经办的核对
-/
def check_a2e0db76f97d_77 : Rule :=
  ⟨"本级人民政府", "本级人民政府", "组织相关部门实施", .routine⟩
theorem rule_a2e0db76f97d_77 (e : Evidence) :
    completed check_a2e0db76f97d_77 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2e0db76f97d_77.scope = .yes ∧
    e.identity check_a2e0db76f97d_77.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2e0db76f97d_77.office check_a2e0db76f97d_77.task = .yes ∧
    e.recorded check_a2e0db76f97d_77.office check_a2e0db76f97d_77.task = .yes ∧ routeCheck check_a2e0db76f97d_77.route e = .yes :=
  completed_iff check_a2e0db76f97d_77 e
example : tests check_a2e0db76f97d_77 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
