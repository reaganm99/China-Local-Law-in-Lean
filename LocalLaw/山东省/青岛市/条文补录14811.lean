import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十三条（节选）　房管机关对公有房产的维修养护，负有监督的责任。
指定主体实际经办的核对
-/
def check_4b8f453a6c21_33 : Rule :=
  ⟨"房管机关", "房管机关", "对公有房产的维修养护，负有监督的责任", .routine⟩
theorem rule_4b8f453a6c21_33 (e : Evidence) :
    completed check_4b8f453a6c21_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b8f453a6c21_33.scope = .yes ∧
    e.identity check_4b8f453a6c21_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b8f453a6c21_33.office check_4b8f453a6c21_33.task = .yes ∧
    e.recorded check_4b8f453a6c21_33.office check_4b8f453a6c21_33.task = .yes ∧ routeCheck check_4b8f453a6c21_33.route e = .yes :=
  completed_iff check_4b8f453a6c21_33 e
example : tests check_4b8f453a6c21_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第十一条（节选）　主要经营、服务活动难以确定的，由市、区（市）人民政府确定一个部门进行监督管理。
指定主体实际经办的核对
-/
def check_21266bedeb7d_11 : Rule :=
  ⟨"主要经营、服务活动难以确定的，由", "市、区（市）人民政府", "确定一个部门进行监督管理", .routine⟩
theorem rule_21266bedeb7d_11 (e : Evidence) :
    completed check_21266bedeb7d_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_21266bedeb7d_11.scope = .yes ∧
    e.identity check_21266bedeb7d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_21266bedeb7d_11.office check_21266bedeb7d_11.task = .yes ∧
    e.recorded check_21266bedeb7d_11.office check_21266bedeb7d_11.task = .yes ∧ routeCheck check_21266bedeb7d_11.route e = .yes :=
  completed_iff check_21266bedeb7d_11 e
example : tests check_21266bedeb7d_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
