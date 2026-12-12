import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第十一条（节选）　因畜牧业发展规划、土地利用总体规划、城乡规划调整纳入禁止养殖区域，确需关闭或者搬迁现有畜禽养殖场所，致使畜禽养殖者遭受经济损失的，由县级以上人民政府依法予以补偿。
依法办理主体核对
-/
def check_bbfb52fcf1b7_11 : Rule := ⟨"因畜牧业发展规划、土地利用总体规划、城乡规划调整纳入禁止养殖区域，确需关闭或者搬迁现有畜禽养殖场所，致使畜禽养殖者遭受经济损失的，", "县级以上人民政府", .assigned, "予以补偿"⟩
theorem rule_bbfb52fcf1b7_11 (e : Evidence) :
    review check_bbfb52fcf1b7_11 e = .confirmed ↔ verified check_bbfb52fcf1b7_11 e :=
  verified_iff check_bbfb52fcf1b7_11 e
example : tests check_bbfb52fcf1b7_11 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
