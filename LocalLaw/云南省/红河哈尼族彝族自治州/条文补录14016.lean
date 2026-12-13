import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十六条（节选）　禁渔期、开湖日期和禁用的渔具、捕捞方法、网具种类由州人民政府决定并公告。
指定主体作出决定的核对
-/
def check_edd8197f25fa_26 : Rule :=
  ⟨"禁渔期、开湖日期和禁用的渔具、捕捞方法、网具种类由", "州人民政府", "决定并公告", .decision⟩
theorem rule_edd8197f25fa_26 (e : Evidence) :
    completed check_edd8197f25fa_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_edd8197f25fa_26.scope = .yes ∧
    e.identity check_edd8197f25fa_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_edd8197f25fa_26.office check_edd8197f25fa_26.task = .yes ∧
    e.recorded check_edd8197f25fa_26.office check_edd8197f25fa_26.task = .yes ∧ routeCheck check_edd8197f25fa_26.route e = .yes :=
  completed_iff check_edd8197f25fa_26 e
example : tests check_edd8197f25fa_26 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第五条（节选）　市城市规划区内的街道办事处在职责范围内做好城市管理工作。
指定主体实际经办的核对
-/
def check_e574ee3bd24c_5 : Rule :=
  ⟨"市城市规划区内的街道办事处", "市城市规划区内的街道办事处", "在职责范围内做好城市管理工作", .routine⟩
theorem rule_e574ee3bd24c_5 (e : Evidence) :
    completed check_e574ee3bd24c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e574ee3bd24c_5.scope = .yes ∧
    e.identity check_e574ee3bd24c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e574ee3bd24c_5.office check_e574ee3bd24c_5.task = .yes ∧
    e.recorded check_e574ee3bd24c_5.office check_e574ee3bd24c_5.task = .yes ∧ routeCheck check_e574ee3bd24c_5.route e = .yes :=
  completed_iff check_e574ee3bd24c_5 e
example : tests check_e574ee3bd24c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十七条（节选）　市人民政府根据本条例制定具体实施办法。
指定主体实际经办的核对
-/
def check_e574ee3bd24c_47 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据本条例制定具体实施办法", .routine⟩
theorem rule_e574ee3bd24c_47 (e : Evidence) :
    completed check_e574ee3bd24c_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_e574ee3bd24c_47.scope = .yes ∧
    e.identity check_e574ee3bd24c_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e574ee3bd24c_47.office check_e574ee3bd24c_47.task = .yes ∧
    e.recorded check_e574ee3bd24c_47.office check_e574ee3bd24c_47.task = .yes ∧ routeCheck check_e574ee3bd24c_47.route e = .yes :=
  completed_iff check_e574ee3bd24c_47 e
example : tests check_e574ee3bd24c_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第六条（节选）　州、县（市）级非遗代表性传承人的申报认定，由同级人民政府文化行政主管部门组织实施。
指定主体实际经办的核对
-/
def check_9cd403870e4a_6 : Rule :=
  ⟨"州、县（市）级非遗代表性传承人的申报认定，由", "同级人民政府文化行政主管部门", "组织实施", .routine⟩
theorem rule_9cd403870e4a_6 (e : Evidence) :
    completed check_9cd403870e4a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_9cd403870e4a_6.scope = .yes ∧
    e.identity check_9cd403870e4a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9cd403870e4a_6.office check_9cd403870e4a_6.task = .yes ∧
    e.recorded check_9cd403870e4a_6.office check_9cd403870e4a_6.task = .yes ∧ routeCheck check_9cd403870e4a_6.route e = .yes :=
  completed_iff check_9cd403870e4a_6 e
example : tests check_9cd403870e4a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
