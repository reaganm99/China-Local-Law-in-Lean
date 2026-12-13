import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_75b84e53d7f9_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_75b84e53d7f9_4 (e : Evidence) :
    completed check_75b84e53d7f9_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_75b84e53d7f9_4.scope = .yes ∧
    e.identity check_75b84e53d7f9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75b84e53d7f9_4.office check_75b84e53d7f9_4.task = .yes ∧
    e.recorded check_75b84e53d7f9_4.office check_75b84e53d7f9_4.task = .yes ∧ routeCheck check_75b84e53d7f9_4.route e = .yes :=
  completed_iff check_75b84e53d7f9_4 e
example : tests check_75b84e53d7f9_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十四条（节选）　市人民政府根据城市规划合理控制燃油机动车保有量，鼓励提前报废高排放机动车和非道路移动机械，鼓励发展节能环保型和新能源、清洁能源车，加快新能源车与清洁能源车的配套设施建设。
指定主体实际经办的核对
-/
def check_65fbfef5b1cd_24 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据城市规划合理控制燃油机动车保有量，鼓励提前报废高排放机动车和非道路移动机械，鼓励发展节能环保型和新能源、清洁能源车，加快新能源车与清洁能源车的配套设施建设", .routine⟩
theorem rule_65fbfef5b1cd_24 (e : Evidence) :
    completed check_65fbfef5b1cd_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_65fbfef5b1cd_24.scope = .yes ∧
    e.identity check_65fbfef5b1cd_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65fbfef5b1cd_24.office check_65fbfef5b1cd_24.task = .yes ∧
    e.recorded check_65fbfef5b1cd_24.office check_65fbfef5b1cd_24.task = .yes ∧ routeCheck check_65fbfef5b1cd_24.route e = .yes :=
  completed_iff check_65fbfef5b1cd_24 e
example : tests check_65fbfef5b1cd_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
