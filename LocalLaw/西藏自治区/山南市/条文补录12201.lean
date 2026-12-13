import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第一条（节选）　为了深入贯彻习近平新时代中国特色社会主义思想，培育和践行社会主义核心价值观，铸牢中华民族共同体意识，引导和促进文明行为，提升公民道德素养和社会文明水平，根据宪法和有关法律法规规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7e072be06668_1 : Rule :=
  ⟨["深入贯彻习近平新时代中国特色社会主义思想", "培育和践行社会主义核心价值观", "铸牢中华民族共同体意识", "引导和促进文明行为", "提升公民道德素养和社会文明水平"], some "根据宪法和有关法律法规规定", some "结合本市实际"⟩
theorem rule_7e072be06668_1 (e : Review) :
    linked check_7e072be06668_1 e = true ↔ e.sameVersion = true ∧ check_7e072be06668_1.goals ≠ [] ∧
      (∀ g ∈ check_7e072be06668_1.goals, e.supported g = true) ∧
      (∀ s, check_7e072be06668_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7e072be06668_1.background = some s → e.identified s = true) :=
  linked_iff check_7e072be06668_1 e
set_option maxRecDepth 4096 in
example : tests check_7e072be06668_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
