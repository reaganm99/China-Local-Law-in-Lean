import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十九条（节选）　市人民政府根据城市规划合理控制燃油机动车保有量，鼓励提前报废高排放机动车和非道路移动机械，鼓励发展节能环保型和新能源、清洁能源车，加快新能源车与清洁能源车的配套设施建设。
指定主体实际经办的核对
-/
def check_e7df511470a1_29 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据城市规划合理控制燃油机动车保有量，鼓励提前报废高排放机动车和非道路移动机械，鼓励发展节能环保型和新能源、清洁能源车，加快新能源车与清洁能源车的配套设施建设", .routine⟩
theorem rule_e7df511470a1_29 (e : Evidence) :
    completed check_e7df511470a1_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7df511470a1_29.scope = .yes ∧
    e.identity check_e7df511470a1_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7df511470a1_29.office check_e7df511470a1_29.task = .yes ∧
    e.recorded check_e7df511470a1_29.office check_e7df511470a1_29.task = .yes ∧ routeCheck check_e7df511470a1_29.route e = .yes :=
  completed_iff check_e7df511470a1_29 e
example : tests check_e7df511470a1_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第八条（节选）　非机动车管理的具体办法，由市人民政府制定。
指定主体实际经办的核对
-/
def check_aaa2613985c0_8 : Rule :=
  ⟨"非机动车管理的具体办法，由", "市人民政府", "制定", .routine⟩
theorem rule_aaa2613985c0_8 (e : Evidence) :
    completed check_aaa2613985c0_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_aaa2613985c0_8.scope = .yes ∧
    e.identity check_aaa2613985c0_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aaa2613985c0_8.office check_aaa2613985c0_8.task = .yes ∧
    e.recorded check_aaa2613985c0_8.office check_aaa2613985c0_8.task = .yes ∧ routeCheck check_aaa2613985c0_8.route e = .yes :=
  completed_iff check_aaa2613985c0_8 e
example : tests check_aaa2613985c0_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
