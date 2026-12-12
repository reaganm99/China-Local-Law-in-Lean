import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第十条（节选）　畜禽禁止养殖区域由县级人民政府依法组织划定，并向社会公布。
依法办理主体核对
-/
def check_a80637c54d00_10 : Rule := ⟨"畜禽禁止养殖区域", "县级人民政府", .assigned, "组织划定，并向社会公布"⟩
theorem rule_a80637c54d00_10 (e : Evidence) :
    review check_a80637c54d00_10 e = .confirmed ↔ verified check_a80637c54d00_10 e :=
  verified_iff check_a80637c54d00_10 e
example : tests check_a80637c54d00_10 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
