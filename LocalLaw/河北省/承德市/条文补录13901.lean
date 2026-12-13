import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第十九条（节选）　乡（镇）人民政府、街道办事处指导居（村）民委员会、业主委员会开展停车自治，充分利用住宅小区停车资源，推动开展错时共享。
指定主体实际经办的核对
-/
def check_7715a93d7ca0_19 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处指导居（村）民委员会、业主委员会", "乡（镇）人民政府、街道办事处指导居（村）民委员会、业主委员会", "开展停车自治，充分利用住宅小区停车资源，推动开展错时共享", .routine⟩
theorem rule_7715a93d7ca0_19 (e : Evidence) :
    completed check_7715a93d7ca0_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_7715a93d7ca0_19.scope = .yes ∧
    e.identity check_7715a93d7ca0_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7715a93d7ca0_19.office check_7715a93d7ca0_19.task = .yes ∧
    e.recorded check_7715a93d7ca0_19.office check_7715a93d7ca0_19.task = .yes ∧ routeCheck check_7715a93d7ca0_19.route e = .yes :=
  completed_iff check_7715a93d7ca0_19 e
example : tests check_7715a93d7ca0_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十三条（节选）　水行政主管部门会同有关部门及时对水资源利用状况进行调查和分析，全面反映水资源的利用结构和水平，为做好节水工作提供支撑。
指定主体共同办理的核对
-/
def check_3a026e843f07_13 : Rule :=
  ⟨"水行政主管部门", "水行政主管部门", "会同有关部门及时对水资源利用状况进行调查和分析，全面反映水资源的利用结构和水平，为做好节水工作提供支撑", .coordination⟩
theorem rule_3a026e843f07_13 (e : Evidence) :
    completed check_3a026e843f07_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_3a026e843f07_13.scope = .yes ∧
    e.identity check_3a026e843f07_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3a026e843f07_13.office check_3a026e843f07_13.task = .yes ∧
    e.recorded check_3a026e843f07_13.office check_3a026e843f07_13.task = .yes ∧ routeCheck check_3a026e843f07_13.route e = .yes :=
  completed_iff check_3a026e843f07_13 e
example : tests check_3a026e843f07_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
