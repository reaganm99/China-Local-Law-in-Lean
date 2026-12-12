import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第十六条（节选）　强制拆除决定作出后，防控查处机关应当依法送达，并在违法建设所在地显著位置、本级人民政府官方网站发布强制拆除公告，限定当事人在规定期限内自行拆除。
依法履行事项核对
-/
def check_feb7e2f8412a_16 : Rule := ⟨"强制拆除决定作出后，", "防控查处机关", .duty, "送达，并在违法建设所在地显著位置、本级人民政府官方网站发布强制拆除公告，限定当事人在规定期限内自行拆除"⟩
theorem rule_feb7e2f8412a_16 (e : Evidence) :
    review check_feb7e2f8412a_16 e = .confirmed ↔ verified check_feb7e2f8412a_16 e :=
  verified_iff check_feb7e2f8412a_16 e
example : tests check_feb7e2f8412a_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
