import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十九条（节选）　已经建成的公共供水自备水源，由区（县级市）人民政府城乡供水主管部门依法分类处置。
依法办理主体核对
-/
def check_0aad0ee87cbc_19 : Rule := ⟨"已经建成的公共供水自备水源，", "区（县级市）人民政府城乡供水主管部门", .assigned, "分类处置"⟩
theorem rule_0aad0ee87cbc_19 (e : Evidence) :
    review check_0aad0ee87cbc_19 e = .confirmed ↔ verified check_0aad0ee87cbc_19 e :=
  verified_iff check_0aad0ee87cbc_19 e
example : tests check_0aad0ee87cbc_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
