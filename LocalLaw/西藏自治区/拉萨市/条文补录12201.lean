import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第一条（节选）　为保障拉萨市人民代表大会代表（以下简称代表）依法履行职务，充分发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《西藏自治区实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》，结合拉萨市代表工作的实际，特制定本条例。
制定目的与依据及本地背景核对
-/
def check_fc288d91b5cd_1 : Rule :=
  ⟨["保障拉萨市人民代表大会代表（以下简称代表）依法履行职务", "充分发挥代表作用"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《西藏自治区实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》", some "结合拉萨市代表工作的实际"⟩
theorem rule_fc288d91b5cd_1 (e : Review) :
    linked check_fc288d91b5cd_1 e = true ↔ e.sameVersion = true ∧ check_fc288d91b5cd_1.goals ≠ [] ∧
      (∀ g ∈ check_fc288d91b5cd_1.goals, e.supported g = true) ∧
      (∀ s, check_fc288d91b5cd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc288d91b5cd_1.background = some s → e.identified s = true) :=
  linked_iff check_fc288d91b5cd_1 e
set_option maxRecDepth 4096 in
example : tests check_fc288d91b5cd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第一条（节选）　为了规范拉萨市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》的规定，结合我市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bf5276af94bf_1 : Rule :=
  ⟨["规范拉萨市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员的工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》的规定", some "结合我市实际"⟩
theorem rule_bf5276af94bf_1 (e : Review) :
    linked check_bf5276af94bf_1 e = true ↔ e.sameVersion = true ∧ check_bf5276af94bf_1.goals ≠ [] ∧
      (∀ g ∈ check_bf5276af94bf_1.goals, e.supported g = true) ∧
      (∀ s, check_bf5276af94bf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bf5276af94bf_1.background = some s → e.identified s = true) :=
  linked_iff check_bf5276af94bf_1 e
set_option maxRecDepth 4096 in
example : tests check_bf5276af94bf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第一条（节选）　为了加强村庄规划建设管理，改善村庄人居环境，促进城乡统筹发展，建设美丽乡村,根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《村庄和集镇规划建设管理条例》和《西藏自治区城乡规划条例》等法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b75d8a82e50c_1 : Rule :=
  ⟨["加强村庄规划建设管理", "改善村庄人居环境", "促进城乡统筹发展", "建设美丽乡村"], some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《村庄和集镇规划建设管理条例》和《西藏自治区城乡规划条例》等法律法规", some "结合本市实际"⟩
theorem rule_b75d8a82e50c_1 (e : Review) :
    linked check_b75d8a82e50c_1 e = true ↔ e.sameVersion = true ∧ check_b75d8a82e50c_1.goals ≠ [] ∧
      (∀ g ∈ check_b75d8a82e50c_1.goals, e.supported g = true) ∧
      (∀ s, check_b75d8a82e50c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b75d8a82e50c_1.background = some s → e.identified s = true) :=
  linked_iff check_b75d8a82e50c_1 e
set_option maxRecDepth 4096 in
example : tests check_b75d8a82e50c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
