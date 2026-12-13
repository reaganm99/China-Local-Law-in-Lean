import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第一条（节选）　为了保证宪法、法律、法规的正确实施，为了保证全国和本省、市人民代表大会及其常务委员会决议、决定的遵守和执行，规范市人民代表大会常务委员会行使讨论、决定本行政区域内重大事项职权的行为，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《山西省市县区人民代表大会组织通则》的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_3a216cf20964_1 : Rule :=
  ⟨["保证宪法、法律、法规的正确实施", "为了保证全国和本省、市人民代表大会及其常务委员会决议、决定的遵守和执行", "规范市人民代表大会常务委员会行使讨论、决定本行政区域内重大事项职权的行为"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《山西省市县区人民代表大会组织通则》的规定", some "结合本市实际"⟩
theorem rule_3a216cf20964_1 (e : Review) :
    linked check_3a216cf20964_1 e = true ↔ e.sameVersion = true ∧ check_3a216cf20964_1.goals ≠ [] ∧
      (∀ g ∈ check_3a216cf20964_1.goals, e.supported g = true) ∧
      (∀ s, check_3a216cf20964_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a216cf20964_1.background = some s → e.identified s = true) :=
  linked_iff check_3a216cf20964_1 e
set_option maxRecDepth 4096 in
example : tests check_3a216cf20964_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第一条（节选）　为了规范市人民代表大会常务委员会（以下简称“常务委员会”）的议事程序，提高议事质量和效率，保障和规范其行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》的有关规定，结合工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_37b178b023ed_1 : Rule :=
  ⟨["规范市人民代表大会常务委员会（以下简称“常务委员会”）的议事程序", "提高议事质量和效率", "保障和规范其行使职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》的有关规定", some "结合工作实际"⟩
theorem rule_37b178b023ed_1 (e : Review) :
    linked check_37b178b023ed_1 e = true ↔ e.sameVersion = true ∧ check_37b178b023ed_1.goals ≠ [] ∧
      (∀ g ∈ check_37b178b023ed_1.goals, e.supported g = true) ∧
      (∀ s, check_37b178b023ed_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_37b178b023ed_1.background = some s → e.identified s = true) :=
  linked_iff check_37b178b023ed_1 e
set_option maxRecDepth 4096 in
example : tests check_37b178b023ed_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙危害，改善生态环境，促进生态文明，保障经济社会可持续发展，依据《中华人民共和国水土保持法》和《山西省实施〈中华人民共和国水土保持法〉办法》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_361576ddd06d_1 : Rule :=
  ⟨["预防和治理水土流失", "保护和合理利用水土资源", "减轻水、旱、风沙危害", "改善生态环境", "促进生态文明", "保障经济社会可持续发展"], some "依据《中华人民共和国水土保持法》和《山西省实施〈中华人民共和国水土保持法〉办法》等法律、法规", some "结合本市实际"⟩
theorem rule_361576ddd06d_1 (e : Review) :
    linked check_361576ddd06d_1 e = true ↔ e.sameVersion = true ∧ check_361576ddd06d_1.goals ≠ [] ∧
      (∀ g ∈ check_361576ddd06d_1.goals, e.supported g = true) ∧
      (∀ s, check_361576ddd06d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_361576ddd06d_1.background = some s → e.identified s = true) :=
  linked_iff check_361576ddd06d_1 e
set_option maxRecDepth 4096 in
example : tests check_361576ddd06d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
