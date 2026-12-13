import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第四条（节选）　市人民政府生态环境主管部门对本行政区域内扬尘污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_0fa6217eeb6c_4 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对本行政区域内扬尘污染防治实施统一监督管理", .routine⟩
theorem rule_0fa6217eeb6c_4 (e : Evidence) :
    completed check_0fa6217eeb6c_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0fa6217eeb6c_4.scope = .yes ∧
    e.identity check_0fa6217eeb6c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0fa6217eeb6c_4.office check_0fa6217eeb6c_4.task = .yes ∧
    e.recorded check_0fa6217eeb6c_4.office check_0fa6217eeb6c_4.task = .yes ∧ routeCheck check_0fa6217eeb6c_4.route e = .yes :=
  completed_iff check_0fa6217eeb6c_4 e
example : tests check_0fa6217eeb6c_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第六条（节选）　指导协调机构办公室设在城市管理主管部门，日常工作由城市管理主管部门负责。
指定主体实际经办的核对
-/
def check_6354d1eb0403_6 : Rule :=
  ⟨"指导协调机构办公室设在城市管理主管部门，日常工作由", "城市管理主管部门", "负责", .routine⟩
theorem rule_6354d1eb0403_6 (e : Evidence) :
    completed check_6354d1eb0403_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6354d1eb0403_6.scope = .yes ∧
    e.identity check_6354d1eb0403_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6354d1eb0403_6.office check_6354d1eb0403_6.task = .yes ∧
    e.recorded check_6354d1eb0403_6.office check_6354d1eb0403_6.task = .yes ∧ routeCheck check_6354d1eb0403_6.route e = .yes :=
  completed_iff check_6354d1eb0403_6 e
example : tests check_6354d1eb0403_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第二十六条（节选）　实行市场调节价的，由停车设施经营者依法自主制定合理的收费标准。
指定主体实际经办的核对
-/
def check_6354d1eb0403_26 : Rule :=
  ⟨"实行市场调节价的，由", "停车设施经营者", "依法自主制定合理的收费标准", .routine⟩
theorem rule_6354d1eb0403_26 (e : Evidence) :
    completed check_6354d1eb0403_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_6354d1eb0403_26.scope = .yes ∧
    e.identity check_6354d1eb0403_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6354d1eb0403_26.office check_6354d1eb0403_26.task = .yes ∧
    e.recorded check_6354d1eb0403_26.office check_6354d1eb0403_26.task = .yes ∧ routeCheck check_6354d1eb0403_26.route e = .yes :=
  completed_iff check_6354d1eb0403_26 e
example : tests check_6354d1eb0403_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
