import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第一条（节选）　为了规范包头市人民代表大会的议事制度，保障依照法定程序行使职权，提高议事质量和效率，根据《中华人民共和国民族区域自治法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规的规定，结合工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_d46332588422_1 : Rule :=
  ⟨["规范包头市人民代表大会的议事制度", "保障依照法定程序行使职权", "提高议事质量和效率"], some "根据《中华人民共和国民族区域自治法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规的规定", some "结合工作实际"⟩
theorem rule_d46332588422_1 (e : Review) :
    linked check_d46332588422_1 e = true ↔ e.sameVersion = true ∧ check_d46332588422_1.goals ≠ [] ∧
      (∀ g ∈ check_d46332588422_1.goals, e.supported g = true) ∧
      (∀ s, check_d46332588422_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d46332588422_1.background = some s → e.identified s = true) :=
  linked_iff check_d46332588422_1 e
set_option maxRecDepth 4096 in
example : tests check_d46332588422_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，打造“包你满意、包你放心”一流营商环境品牌，推进治理体系和治理能力现代化，加快发展新质生产力，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bdab6769688f_1 : Rule :=
  ⟨["持续优化营商环境", "激发市场主体活力", "打造“包你满意、包你放心”一流营商环境品牌", "推进治理体系和治理能力现代化", "加快发展新质生产力", "推动高质量发展"], some "根据国务院《优化营商环境条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_bdab6769688f_1 (e : Review) :
    linked check_bdab6769688f_1 e = true ↔ e.sameVersion = true ∧ check_bdab6769688f_1.goals ≠ [] ∧
      (∀ g ∈ check_bdab6769688f_1.goals, e.supported g = true) ∧
      (∀ s, check_bdab6769688f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bdab6769688f_1.background = some s → e.identified s = true) :=
  linked_iff check_bdab6769688f_1 e
set_option maxRecDepth 4096 in
example : tests check_bdab6769688f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第一条（节选）　为了保护永久基本农田，根据国务院《基本农田保护条例》和国家、自治区有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e86f86c458f6_1 : Rule :=
  ⟨["保护永久基本农田"], some "根据国务院《基本农田保护条例》和国家、自治区有关法律、法规", some "结合本市实际"⟩
theorem rule_e86f86c458f6_1 (e : Review) :
    linked check_e86f86c458f6_1 e = true ↔ e.sameVersion = true ∧ check_e86f86c458f6_1.goals ≠ [] ∧
      (∀ g ∈ check_e86f86c458f6_1.goals, e.supported g = true) ∧
      (∀ s, check_e86f86c458f6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e86f86c458f6_1.background = some s → e.identified s = true) :=
  linked_iff check_e86f86c458f6_1 e
set_option maxRecDepth 4096 in
example : tests check_e86f86c458f6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
