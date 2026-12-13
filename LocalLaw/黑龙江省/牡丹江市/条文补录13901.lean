import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_10f051256158_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_10f051256158_4 (e : Evidence) :
    completed check_10f051256158_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_10f051256158_4.scope = .yes ∧
    e.identity check_10f051256158_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_10f051256158_4.office check_10f051256158_4.task = .yes ∧
    e.recorded check_10f051256158_4.office check_10f051256158_4.task = .yes ∧ routeCheck check_10f051256158_4.route e = .yes :=
  completed_iff check_10f051256158_4 e
example : tests check_10f051256158_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第六十四条（节选）　市人民代表大会选举产生的市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的市人民代表大会专门委员会组成人员，由主席团发布市人民代表大会公告予以公布。
指定主体实际经办的核对
-/
def check_4644d65bf309_64 : Rule :=
  ⟨"市人民代表大会选举产生的市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的市人民代表大会专门委员会组成人员，由", "主席团发布市人民代表大会", "公告予以公布", .routine⟩
theorem rule_4644d65bf309_64 (e : Evidence) :
    completed check_4644d65bf309_64 e = true ↔ e.sameMatter = true ∧ e.conditions check_4644d65bf309_64.scope = .yes ∧
    e.identity check_4644d65bf309_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4644d65bf309_64.office check_4644d65bf309_64.task = .yes ∧
    e.recorded check_4644d65bf309_64.office check_4644d65bf309_64.task = .yes ∧ routeCheck check_4644d65bf309_64.route e = .yes :=
  completed_iff check_4644d65bf309_64 e
example : tests check_4644d65bf309_64 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第六条（节选）　牡丹江市人民政府生态环境主管部门对镜泊湖水生态环境保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_7621443fc67e_6 : Rule :=
  ⟨"牡丹江市人民政府生态环境主管部门", "牡丹江市人民政府生态环境主管部门", "对镜泊湖水生态环境保护工作实施统一监督管理", .routine⟩
theorem rule_7621443fc67e_6 (e : Evidence) :
    completed check_7621443fc67e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7621443fc67e_6.scope = .yes ∧
    e.identity check_7621443fc67e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7621443fc67e_6.office check_7621443fc67e_6.task = .yes ∧
    e.recorded check_7621443fc67e_6.office check_7621443fc67e_6.task = .yes ∧ routeCheck check_7621443fc67e_6.route e = .yes :=
  completed_iff check_7621443fc67e_6 e
example : tests check_7621443fc67e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
