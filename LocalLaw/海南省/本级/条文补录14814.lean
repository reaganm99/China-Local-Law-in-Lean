import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十二条（节选）　县级以上地方总工会离休、退休人员的待遇，与国家机关离休、退休人员同等对待，所需费用由同级财政负担。
指定主体实际经办的核对
-/
def check_b30070b3e33a_32 : Rule :=
  ⟨"县级以上地方总工会离休、退休人员的待遇，与国家机关离休、退休人员同等对待，所需费用由", "同级财政", "负担", .routine⟩
theorem rule_b30070b3e33a_32 (e : Evidence) :
    completed check_b30070b3e33a_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_b30070b3e33a_32.scope = .yes ∧
    e.identity check_b30070b3e33a_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b30070b3e33a_32.office check_b30070b3e33a_32.task = .yes ∧
    e.recorded check_b30070b3e33a_32.office check_b30070b3e33a_32.task = .yes ∧ routeCheck check_b30070b3e33a_32.route e = .yes :=
  completed_iff check_b30070b3e33a_32 e
example : tests check_b30070b3e33a_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十条（节选）　气象主管机构负责雷电灾害防御工作的组织管理。
指定主体实际经办的核对
-/
def check_39ea35ecfdcb_20 : Rule :=
  ⟨"气象主管机构", "气象主管机构", "负责雷电灾害防御工作的组织管理", .routine⟩
theorem rule_39ea35ecfdcb_20 (e : Evidence) :
    completed check_39ea35ecfdcb_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_39ea35ecfdcb_20.scope = .yes ∧
    e.identity check_39ea35ecfdcb_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39ea35ecfdcb_20.office check_39ea35ecfdcb_20.task = .yes ∧
    e.recorded check_39ea35ecfdcb_20.office check_39ea35ecfdcb_20.task = .yes ∧ routeCheck check_39ea35ecfdcb_20.route e = .yes :=
  completed_iff check_39ea35ecfdcb_20 e
example : tests check_39ea35ecfdcb_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第三十一条（节选）　本办法具体应用问题由省人民政府负责解释。
指定主体实际经办的核对
-/
def check_39ea35ecfdcb_31 : Rule :=
  ⟨"本办法具体应用问题由", "省人民政府", "负责解释", .routine⟩
theorem rule_39ea35ecfdcb_31 (e : Evidence) :
    completed check_39ea35ecfdcb_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_39ea35ecfdcb_31.scope = .yes ∧
    e.identity check_39ea35ecfdcb_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39ea35ecfdcb_31.office check_39ea35ecfdcb_31.task = .yes ∧
    e.recorded check_39ea35ecfdcb_31.office check_39ea35ecfdcb_31.task = .yes ∧ routeCheck check_39ea35ecfdcb_31.route e = .yes :=
  completed_iff check_39ea35ecfdcb_31 e
example : tests check_39ea35ecfdcb_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
