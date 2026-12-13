import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第八条（节选）　对文物保护事业做出突出贡献的单位和个人，由市、县（区）人民政府或者文物行政主管部门给予表彰或者奖励。
指定主体实际经办的核对
-/
def check_fa2ed1f8c149_8 : Rule :=
  ⟨"对文物保护事业做出突出贡献的单位和个人，由", "市、县（区）人民政府或者文物行政主管部门", "给予表彰或者奖励", .routine⟩
theorem rule_fa2ed1f8c149_8 (e : Evidence) :
    completed check_fa2ed1f8c149_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa2ed1f8c149_8.scope = .yes ∧
    e.identity check_fa2ed1f8c149_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa2ed1f8c149_8.office check_fa2ed1f8c149_8.task = .yes ∧
    e.recorded check_fa2ed1f8c149_8.office check_fa2ed1f8c149_8.task = .yes ∧ routeCheck check_fa2ed1f8c149_8.route e = .yes :=
  completed_iff check_fa2ed1f8c149_8 e
example : tests check_fa2ed1f8c149_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二十六条（节选）　基本建设和生产建设需要进行考古调查、勘探、发掘的，所需费用列入建设工程预算,由建设单位支付。
指定主体实际经办的核对
-/
def check_fa2ed1f8c149_26 : Rule :=
  ⟨"基本建设和生产建设需要进行考古调查、勘探、发掘的，所需费用列入建设工程预算,由", "建设单位", "支付", .routine⟩
theorem rule_fa2ed1f8c149_26 (e : Evidence) :
    completed check_fa2ed1f8c149_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa2ed1f8c149_26.scope = .yes ∧
    e.identity check_fa2ed1f8c149_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa2ed1f8c149_26.office check_fa2ed1f8c149_26.task = .yes ∧
    e.recorded check_fa2ed1f8c149_26.office check_fa2ed1f8c149_26.task = .yes ∧ routeCheck check_fa2ed1f8c149_26.route e = .yes :=
  completed_iff check_fa2ed1f8c149_26 e
example : tests check_fa2ed1f8c149_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
