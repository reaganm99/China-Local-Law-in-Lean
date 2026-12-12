import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十七条（节选）　属于重点治理清单的不文明行为，行政执法部门可以依法委托相应的管理公共事务的事业组织实施行政处罚。
依法许可事项核对
-/
def check_6e514d429798_37 : Rule := ⟨"属于重点治理清单的不文明行为，", "行政执法部门", .permission, "委托相应的管理公共事务的事业组织实施行政处罚"⟩
theorem rule_6e514d429798_37 (e : Evidence) :
    review check_6e514d429798_37 e = .confirmed ↔ verified check_6e514d429798_37 e :=
  verified_iff check_6e514d429798_37 e
example : tests check_6e514d429798_37 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
