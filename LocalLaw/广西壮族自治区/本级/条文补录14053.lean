import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第六十一条（节选）　获取经济利益的，由有关部门依法追回；
依法办理主体核对
-/
def check_cc06983fe49c_61 : Rule := ⟨"获取经济利益的，", "有关部门", .assigned, "追回"⟩
theorem rule_cc06983fe49c_61 (e : Evidence) :
    review check_cc06983fe49c_61 e = .confirmed ↔ verified check_cc06983fe49c_61 e :=
  verified_iff check_cc06983fe49c_61 e
example : tests check_cc06983fe49c_61 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十二条（节选）　属于重点治理清单的不文明行为，行政执法部门可以依法委托相应的管理公共事务的事业组织实施行政处罚。
依法许可事项核对
-/
def check_641e3d33b94c_52 : Rule := ⟨"属于重点治理清单的不文明行为，", "行政执法部门", .permission, "委托相应的管理公共事务的事业组织实施行政处罚"⟩
theorem rule_641e3d33b94c_52 (e : Evidence) :
    review check_641e3d33b94c_52 e = .confirmed ↔ verified check_641e3d33b94c_52 e :=
  verified_iff check_641e3d33b94c_52 e
example : tests check_641e3d33b94c_52 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
