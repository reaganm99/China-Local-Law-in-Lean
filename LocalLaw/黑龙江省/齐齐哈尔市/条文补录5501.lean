import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十五条（节选）　以出让或者划拨方式取得国有土地使用权的建设项目，建设单位或者个人应当依法向城乡规划行政主管部门申请核发建设用地规划许可证。
依法履行事项核对
-/
def check_50564963874a_35 : Rule := ⟨"以出让或者划拨方式取得国有土地使用权的建设项目，", "建设单位或者个人", .duty, "向城乡规划行政主管部门申请核发建设用地规划许可证"⟩
theorem rule_50564963874a_35 (e : Evidence) :
    review check_50564963874a_35 e = .confirmed ↔ verified check_50564963874a_35 e :=
  verified_iff check_50564963874a_35 e
example : tests check_50564963874a_35 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第二十一条（节选）　逾期未改正的，由供热主管部门依法吊销其《供热许可证》。
依法办理主体核对
-/
def check_8f69590cdc44_21 : Rule := ⟨"逾期未改正的，", "供热主管部门", .assigned, "吊销其《供热许可证》"⟩
theorem rule_8f69590cdc44_21 (e : Evidence) :
    review check_8f69590cdc44_21 e = .confirmed ↔ verified check_8f69590cdc44_21 e :=
  verified_iff check_8f69590cdc44_21 e
example : tests check_8f69590cdc44_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
