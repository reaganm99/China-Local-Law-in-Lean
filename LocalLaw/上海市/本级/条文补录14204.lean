import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第一条（节选）　为了进一步规范备案审查工作，更好地履行宪法、法律赋予地方各级人民代表大会常务委员会的监督职权，充分发挥备案审查制度保障宪法和法律法规实施、维护国家法制统一的重要作用，提高备案审查能力和质量，坚决纠正和撤销违反宪法和法律法规的规范性文件，根据《中华人民共和国宪法》以及《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5b5b877011dc_1 : Rule :=
  ⟨["进一步规范备案审查工作", "更好地履行宪法、法律赋予地方各级人民代表大会常务委员会的监督职权", "充分发挥备案审查制度保障宪法和法律法规实施、维护国家法制统一的重要作用", "提高备案审查能力和质量", "坚决纠正和撤销违反宪法和法律法规的规范性文件"], some "根据《中华人民共和国宪法》以及《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》", some "结合本市实际"⟩
theorem rule_5b5b877011dc_1 (e : Review) :
    linked check_5b5b877011dc_1 e = true ↔ e.sameVersion = true ∧ check_5b5b877011dc_1.goals ≠ [] ∧
      (∀ g ∈ check_5b5b877011dc_1.goals, e.supported g = true) ∧
      (∀ s, check_5b5b877011dc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5b5b877011dc_1.background = some s → e.identified s = true) :=
  linked_iff check_5b5b877011dc_1 e
set_option maxRecDepth 4096 in
example : tests check_5b5b877011dc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
