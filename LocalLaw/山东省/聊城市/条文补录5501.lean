import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十一条（节选）　国家机关、企业事业组织和社会组织应当依法对本单位在文明行为方面表现特别突出的工作人员予以表彰奖励。
依法履行事项核对
-/
def check_fe26c23acc48_31 : Rule := ⟨"", "国家机关、企业事业组织和社会组织", .duty, "对本单位在文明行为方面表现特别突出的工作人员予以表彰奖励"⟩
theorem rule_fe26c23acc48_31 (e : Evidence) :
    review check_fe26c23acc48_31 e = .confirmed ↔ verified check_fe26c23acc48_31 e :=
  verified_iff check_fe26c23acc48_31 e
example : tests check_fe26c23acc48_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
