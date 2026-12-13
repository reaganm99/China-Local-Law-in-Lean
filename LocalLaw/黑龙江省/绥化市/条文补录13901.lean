import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第三条（节选）　本市中小学校校园周边环境管理工作坚持政府负责、社会协同、公众参与、属地管理、综合治理的原则，实行严格的中小学校校园周边安全区域管理制度。
指定主体实际经办的核对
-/
def check_3b7ebb80b7b3_3 : Rule :=
  ⟨"本市中小学校校园周边环境管理工作坚持政府", "本市中小学校校园周边环境管理工作坚持政府", "负责、社会协同、公众参与、属地管理、综合治理的原则，实行严格的中小学校校园周边安全区域管理制度", .routine⟩
theorem rule_3b7ebb80b7b3_3 (e : Evidence) :
    completed check_3b7ebb80b7b3_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_3b7ebb80b7b3_3.scope = .yes ∧
    e.identity check_3b7ebb80b7b3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3b7ebb80b7b3_3.office check_3b7ebb80b7b3_3.task = .yes ∧
    e.recorded check_3b7ebb80b7b3_3.office check_3b7ebb80b7b3_3.task = .yes ∧ routeCheck check_3b7ebb80b7b3_3.route e = .yes :=
  completed_iff check_3b7ebb80b7b3_3 e
example : tests check_3b7ebb80b7b3_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第五条（节选）　市人民政府生态环境主管部门对本市行政区域内安肇新河流域水污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_3807ba8aef1f_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对本市行政区域内安肇新河流域水污染防治实施统一监督管理", .routine⟩
theorem rule_3807ba8aef1f_5 (e : Evidence) :
    completed check_3807ba8aef1f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3807ba8aef1f_5.scope = .yes ∧
    e.identity check_3807ba8aef1f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3807ba8aef1f_5.office check_3807ba8aef1f_5.task = .yes ∧
    e.recorded check_3807ba8aef1f_5.office check_3807ba8aef1f_5.task = .yes ∧ routeCheck check_3807ba8aef1f_5.route e = .yes :=
  completed_iff check_3807ba8aef1f_5 e
example : tests check_3807ba8aef1f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第五条（节选）　街道办事处和城市化管理区域内的经济开发区管委会、乡镇人民政府依法做好辖区内停车管理和服务工作。
指定主体实际经办的核对
-/
def check_ccd3b0747a7a_5 : Rule :=
  ⟨"街道办事处和城市化管理区域内的经济开发区管委会、乡镇人民政府", "街道办事处和城市化管理区域内的经济开发区管委会、乡镇人民政府", "依法做好辖区内停车管理和服务工作", .routine⟩
theorem rule_ccd3b0747a7a_5 (e : Evidence) :
    completed check_ccd3b0747a7a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ccd3b0747a7a_5.scope = .yes ∧
    e.identity check_ccd3b0747a7a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ccd3b0747a7a_5.office check_ccd3b0747a7a_5.task = .yes ∧
    e.recorded check_ccd3b0747a7a_5.office check_ccd3b0747a7a_5.task = .yes ∧ routeCheck check_ccd3b0747a7a_5.route e = .yes :=
  completed_iff check_ccd3b0747a7a_5 e
example : tests check_ccd3b0747a7a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
