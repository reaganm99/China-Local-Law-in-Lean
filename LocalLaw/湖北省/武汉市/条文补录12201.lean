import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第一条（节选）　为保障市人民代表大会代表（以下简称代表）依法行使提出议案，建议、批评和意见（以下简称建议）的权利，做好议案、建议的办理工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和湖北省人民代表大会及其常务委员会的有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_17f5b6d06518_1 : Rule :=
  ⟨["保障市人民代表大会代表（以下简称代表）依法行使提出议案", "建议、批评和意见（以下简称建议）的权利", "做好议案、建议的办理工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和湖北省人民代表大会及其常务委员会的有关规定", some "结合本市实际"⟩
theorem rule_17f5b6d06518_1 (e : Review) :
    linked check_17f5b6d06518_1 e = true ↔ e.sameVersion = true ∧ check_17f5b6d06518_1.goals ≠ [] ∧
      (∀ g ∈ check_17f5b6d06518_1.goals, e.supported g = true) ∧
      (∀ s, check_17f5b6d06518_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_17f5b6d06518_1.background = some s → e.identified s = true) :=
  linked_iff check_17f5b6d06518_1 e
set_option maxRecDepth 4096 in
example : tests check_17f5b6d06518_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第一条（节选）　为了加强和规范区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e756dbbe1a81_1 : Rule :=
  ⟨["加强和规范区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律", some "结合本市实际"⟩
theorem rule_e756dbbe1a81_1 (e : Review) :
    linked check_e756dbbe1a81_1 e = true ↔ e.sameVersion = true ∧ check_e756dbbe1a81_1.goals ≠ [] ∧
      (∀ g ∈ check_e756dbbe1a81_1.goals, e.supported g = true) ∧
      (∀ s, check_e756dbbe1a81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e756dbbe1a81_1.background = some s → e.identified s = true) :=
  linked_iff check_e756dbbe1a81_1 e
set_option maxRecDepth 4096 in
example : tests check_e756dbbe1a81_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善生态环境，彰显山水园林特色，根据国务院《城市绿化条例》和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_141d63126827_1 : Rule :=
  ⟨["促进城市绿化事业的发展", "保护和改善生态环境", "彰显山水园林特色"], some "根据国务院《城市绿化条例》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_141d63126827_1 (e : Review) :
    linked check_141d63126827_1 e = true ↔ e.sameVersion = true ∧ check_141d63126827_1.goals ≠ [] ∧
      (∀ g ∈ check_141d63126827_1.goals, e.supported g = true) ∧
      (∀ s, check_141d63126827_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_141d63126827_1.background = some s → e.identified s = true) :=
  linked_iff check_141d63126827_1 e
set_option maxRecDepth 4096 in
example : tests check_141d63126827_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第一条（节选）　为了保障《中华人民共和国工会法》和《湖北省实施〈中华人民共和国工会法〉办法》的实施，结合本市实际，制定本条例。
制定目的与本地前提核对
-/
def check_045fd4103b9f_1 : Rule :=
  ⟨["保障《中华人民共和国工会法》和《湖北省实施〈中华人民共和国工会法〉办法》的实施"], none, some "结合本市实际"⟩
theorem rule_045fd4103b9f_1 (e : Review) :
    linked check_045fd4103b9f_1 e = true ↔ e.sameVersion = true ∧ check_045fd4103b9f_1.goals ≠ [] ∧
      (∀ g ∈ check_045fd4103b9f_1.goals, e.supported g = true) ∧
      (∀ s, check_045fd4103b9f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_045fd4103b9f_1.background = some s → e.identified s = true) :=
  linked_iff check_045fd4103b9f_1 e
set_option maxRecDepth 4096 in
example : tests check_045fd4103b9f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
