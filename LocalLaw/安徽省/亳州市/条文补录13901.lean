import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十三条（节选）　市人民政府根据历史建筑的历史文化、艺术价值、存续年限、完好程度等实行分类保护，制定分类保护技术规范，并予公布。
指定主体实际经办的核对
-/
def check_58af7047817d_23 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据历史建筑的历史文化、艺术价值、存续年限、完好程度等实行分类保护，制定分类保护技术规范，并予公布", .routine⟩
theorem rule_58af7047817d_23 (e : Evidence) :
    completed check_58af7047817d_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_58af7047817d_23.scope = .yes ∧
    e.identity check_58af7047817d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_58af7047817d_23.office check_58af7047817d_23.task = .yes ∧
    e.recorded check_58af7047817d_23.office check_58af7047817d_23.task = .yes ∧ routeCheck check_58af7047817d_23.route e = .yes :=
  completed_iff check_58af7047817d_23 e
example : tests check_58af7047817d_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第十七条（节选）　电动三轮车具体管理办法，由市、县（区）人民政府规定。
指定主体实际经办的核对
-/
def check_cec91aac5cfd_17 : Rule :=
  ⟨"电动三轮车具体管理办法，由", "市、县（区）人民政府", "规定", .routine⟩
theorem rule_cec91aac5cfd_17 (e : Evidence) :
    completed check_cec91aac5cfd_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_cec91aac5cfd_17.scope = .yes ∧
    e.identity check_cec91aac5cfd_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cec91aac5cfd_17.office check_cec91aac5cfd_17.task = .yes ∧
    e.recorded check_cec91aac5cfd_17.office check_cec91aac5cfd_17.task = .yes ∧ routeCheck check_cec91aac5cfd_17.route e = .yes :=
  completed_iff check_cec91aac5cfd_17 e
example : tests check_cec91aac5cfd_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
