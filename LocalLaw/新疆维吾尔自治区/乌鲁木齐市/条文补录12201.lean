import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第一条（节选）　为了依法办理乌鲁木齐市人民代表大会代表提出的建议、批评、意见（以下简称代表建议），根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》等有关法律法规规定，结合我市实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_03b132b1d4ce_1 : Rule :=
  ⟨["依法办理乌鲁木齐市人民代表大会代表提出的建议、批评、意见（以下简称代表建议）"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》等有关法律法规规定", some "结合我市实际"⟩
theorem rule_03b132b1d4ce_1 (e : Review) :
    linked check_03b132b1d4ce_1 e = true ↔ e.sameVersion = true ∧ check_03b132b1d4ce_1.goals ≠ [] ∧
      (∀ g ∈ check_03b132b1d4ce_1.goals, e.supported g = true) ∧
      (∀ s, check_03b132b1d4ce_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_03b132b1d4ce_1.background = some s → e.identified s = true) :=
  linked_iff check_03b132b1d4ce_1 e
set_option maxRecDepth 4096 in
example : tests check_03b132b1d4ce_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第一条（节选）　为了依法处理乌鲁木齐市人民代表大会代表提出的议案，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《新疆维吾尔自治区人民代表大会代表议案处理办法》等有关法律法规规定，制定本办法。
制定目的与明列依据核对
-/
def check_6c0ccca11d67_1 : Rule :=
  ⟨["依法处理乌鲁木齐市人民代表大会代表提出的议案"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《新疆维吾尔自治区人民代表大会代表议案处理办法》等有关法律法规规定", none⟩
theorem rule_6c0ccca11d67_1 (e : Review) :
    linked check_6c0ccca11d67_1 e = true ↔ e.sameVersion = true ∧ check_6c0ccca11d67_1.goals ≠ [] ∧
      (∀ g ∈ check_6c0ccca11d67_1.goals, e.supported g = true) ∧
      (∀ s, check_6c0ccca11d67_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6c0ccca11d67_1.background = some s → e.identified s = true) :=
  linked_iff check_6c0ccca11d67_1 e
set_option maxRecDepth 4096 in
example : tests check_6c0ccca11d67_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第一条（节选）　为加强城市道路照明设施的管理和保护，根据国务院《城市道路管理条例》及有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8486c41c8afe_1 : Rule :=
  ⟨["加强城市道路照明设施的管理和保护"], some "根据国务院《城市道路管理条例》及有关法律法规", some "结合本市实际"⟩
theorem rule_8486c41c8afe_1 (e : Review) :
    linked check_8486c41c8afe_1 e = true ↔ e.sameVersion = true ∧ check_8486c41c8afe_1.goals ≠ [] ∧
      (∀ g ∈ check_8486c41c8afe_1.goals, e.supported g = true) ∧
      (∀ s, check_8486c41c8afe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8486c41c8afe_1.background = some s → e.identified s = true) :=
  linked_iff check_8486c41c8afe_1 e
set_option maxRecDepth 4096 in
example : tests check_8486c41c8afe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第一条（节选）　为了加强建筑节能管理，降低建筑能耗，提高能源利用效率，保护和改善环境，根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》和《新疆维吾尔自治区促进新型墙体材料发展应用条例》及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fcff33f0bec0_1 : Rule :=
  ⟨["加强建筑节能管理", "降低建筑能耗", "提高能源利用效率", "保护和改善环境"], some "根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》和《新疆维吾尔自治区促进新型墙体材料发展应用条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_fcff33f0bec0_1 (e : Review) :
    linked check_fcff33f0bec0_1 e = true ↔ e.sameVersion = true ∧ check_fcff33f0bec0_1.goals ≠ [] ∧
      (∀ g ∈ check_fcff33f0bec0_1.goals, e.supported g = true) ∧
      (∀ s, check_fcff33f0bec0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fcff33f0bec0_1.background = some s → e.identified s = true) :=
  linked_iff check_fcff33f0bec0_1 e
set_option maxRecDepth 4096 in
example : tests check_fcff33f0bec0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第一条（节选）　为了加强户外广告设施设置管理，规范户外广告设施设置行为，根据《中华人民共和国广告法》和国务院《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b8a3b682fcd5_1 : Rule :=
  ⟨["加强户外广告设施设置管理", "规范户外广告设施设置行为"], some "根据《中华人民共和国广告法》和国务院《城市市容和环境卫生管理条例》等法律法规", some "结合本市实际"⟩
theorem rule_b8a3b682fcd5_1 (e : Review) :
    linked check_b8a3b682fcd5_1 e = true ↔ e.sameVersion = true ∧ check_b8a3b682fcd5_1.goals ≠ [] ∧
      (∀ g ∈ check_b8a3b682fcd5_1.goals, e.supported g = true) ∧
      (∀ s, check_b8a3b682fcd5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8a3b682fcd5_1.background = some s → e.identified s = true) :=
  linked_iff check_b8a3b682fcd5_1 e
set_option maxRecDepth 4096 in
example : tests check_b8a3b682fcd5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
