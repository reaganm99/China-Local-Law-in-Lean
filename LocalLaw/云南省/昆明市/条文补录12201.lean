import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第一条（节选）　为了保障市人民代表大会依照法定的、民主的程序行使职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合本市人民代表大会的工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_2a43a59234a9_1 : Rule :=
  ⟨["保障市人民代表大会依照法定的、民主的程序行使职权"], some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律", some "结合本市人民代表大会的工作实际"⟩
theorem rule_2a43a59234a9_1 (e : Review) :
    linked check_2a43a59234a9_1 e = true ↔ e.sameVersion = true ∧ check_2a43a59234a9_1.goals ≠ [] ∧
      (∀ g ∈ check_2a43a59234a9_1.goals, e.supported g = true) ∧
      (∀ s, check_2a43a59234a9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a43a59234a9_1.background = some s → e.identified s = true) :=
  linked_iff check_2a43a59234a9_1 e
set_option maxRecDepth 4096 in
example : tests check_2a43a59234a9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第一条（节选）　为了规范和加强区（市）人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_40cac6144dfc_1 : Rule :=
  ⟨["规范和加强区（市）人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定", some "结合本市实际"⟩
theorem rule_40cac6144dfc_1 (e : Review) :
    linked check_40cac6144dfc_1 e = true ↔ e.sameVersion = true ∧ check_40cac6144dfc_1.goals ≠ [] ∧
      (∀ g ∈ check_40cac6144dfc_1.goals, e.supported g = true) ∧
      (∀ s, check_40cac6144dfc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_40cac6144dfc_1.background = some s → e.identified s = true) :=
  linked_iff check_40cac6144dfc_1 e
set_option maxRecDepth 4096 in
example : tests check_40cac6144dfc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第一条（节选）　为了加强城镇绿化管理，保护和改善生态环境，美化生活环境，增进人民身心健康，打造世界春城花都，建设和谐美丽昆明，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9068056a7dfd_1 : Rule :=
  ⟨["加强城镇绿化管理", "保护和改善生态环境", "美化生活环境", "增进人民身心健康", "打造世界春城花都", "建设和谐美丽昆明"], some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_9068056a7dfd_1 (e : Review) :
    linked check_9068056a7dfd_1 e = true ↔ e.sameVersion = true ∧ check_9068056a7dfd_1.goals ≠ [] ∧
      (∀ g ∈ check_9068056a7dfd_1.goals, e.supported g = true) ∧
      (∀ s, check_9068056a7dfd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9068056a7dfd_1.background = some s → e.identified s = true) :=
  linked_iff check_9068056a7dfd_1 e
set_option maxRecDepth 4096 in
example : tests check_9068056a7dfd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第一条（节选）　为了加强对本市文物的保护，根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》等有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_1205c19a06f3_1 : Rule :=
  ⟨["加强对本市文物的保护"], some "根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》等有关法律、法规", none⟩
theorem rule_1205c19a06f3_1 (e : Review) :
    linked check_1205c19a06f3_1 e = true ↔ e.sameVersion = true ∧ check_1205c19a06f3_1.goals ≠ [] ∧
      (∀ g ∈ check_1205c19a06f3_1.goals, e.supported g = true) ∧
      (∀ s, check_1205c19a06f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1205c19a06f3_1.background = some s → e.identified s = true) :=
  linked_iff check_1205c19a06f3_1 e
set_option maxRecDepth 4096 in
example : tests check_1205c19a06f3_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第一条（节选）　为了有效保护和合理利用石林风景名胜区的自然资源、人文资源，根据《中华人民共和国生态环境法典》、国务院《风景名胜区条例》和有关法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_55771e4f3040_1 : Rule :=
  ⟨["有效保护和合理利用石林风景名胜区的自然资源、人文资源"], some "根据《中华人民共和国生态环境法典》、国务院《风景名胜区条例》和有关法律、法规", some "结合实际"⟩
theorem rule_55771e4f3040_1 (e : Review) :
    linked check_55771e4f3040_1 e = true ↔ e.sameVersion = true ∧ check_55771e4f3040_1.goals ≠ [] ∧
      (∀ g ∈ check_55771e4f3040_1.goals, e.supported g = true) ∧
      (∀ s, check_55771e4f3040_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_55771e4f3040_1.background = some s → e.identified s = true) :=
  linked_iff check_55771e4f3040_1 e
set_option maxRecDepth 4096 in
example : tests check_55771e4f3040_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第一条（节选）　为了推动全市节约能源，提高能源利用效率，促进经济社会全面协调可持续发展，据《中华人民共和国节约能源法》《云南省节约能源条例》等法律、法规，结合本市实际，制定本条例。
制定目的与本地前提核对
-/
def check_961704906fb9_1 : Rule :=
  ⟨["推动全市节约能源", "提高能源利用效率", "促进经济社会全面协调可持续发展", "据《中华人民共和国节约能源法》《云南省节约能源条例》等法律、法规"], none, some "结合本市实际"⟩
theorem rule_961704906fb9_1 (e : Review) :
    linked check_961704906fb9_1 e = true ↔ e.sameVersion = true ∧ check_961704906fb9_1.goals ≠ [] ∧
      (∀ g ∈ check_961704906fb9_1.goals, e.supported g = true) ∧
      (∀ s, check_961704906fb9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_961704906fb9_1.background = some s → e.identified s = true) :=
  linked_iff check_961704906fb9_1 e
set_option maxRecDepth 4096 in
example : tests check_961704906fb9_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
