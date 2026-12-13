import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十一条（节选）　居民委员会的工作经费和来源，居民委员会成员的生活补贴费的范围、标准和来源，以及对长期担任居民委员会主要领导成员，离开工作岗位后无固定收入者的补贴，由设区的市人民政府或县（市、区）人民政府根据当地居民生活水平，作出相应的规定。
指定主体实际经办的核对
-/
def check_01a905e14c02_21 : Rule :=
  ⟨"居民委员会的工作经费和来源，居民委员会成员的生活补贴费的范围、标准和来源，以及对长期担任居民委员会主要领导成员，离开工作岗位后无固定收入者的补贴，由", "设区的市人民政府或县（市、区）人民政府", "根据当地居民生活水平，作出相应的规定", .routine⟩
theorem rule_01a905e14c02_21 (e : Evidence) :
    completed check_01a905e14c02_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_01a905e14c02_21.scope = .yes ∧
    e.identity check_01a905e14c02_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01a905e14c02_21.office check_01a905e14c02_21.task = .yes ∧
    e.recorded check_01a905e14c02_21.office check_01a905e14c02_21.task = .yes ∧ routeCheck check_01a905e14c02_21.route e = .yes :=
  completed_iff check_01a905e14c02_21 e
example : tests check_01a905e14c02_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第十五条（节选）　鼓励煤炭生产和经营企业在矿区、主要煤炭消费地建设配煤中心，实现煤炭精细化加工配送。
指定主体实际经办的核对
-/
def check_0606e41092f9_15 : Rule :=
  ⟨"鼓励煤炭生产和经营企业", "鼓励煤炭生产和经营企业", "在矿区、主要煤炭消费地建设配煤中心，实现煤炭精细化加工配送", .routine⟩
theorem rule_0606e41092f9_15 (e : Evidence) :
    completed check_0606e41092f9_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_0606e41092f9_15.scope = .yes ∧
    e.identity check_0606e41092f9_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0606e41092f9_15.office check_0606e41092f9_15.task = .yes ∧
    e.recorded check_0606e41092f9_15.office check_0606e41092f9_15.task = .yes ∧ routeCheck check_0606e41092f9_15.route e = .yes :=
  completed_iff check_0606e41092f9_15 e
example : tests check_0606e41092f9_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
