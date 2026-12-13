import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第一条（节选）　为了加强中山陵园风景区的保护和管理，永续利用风景名胜资源，根据国务院《风景名胜区条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_df2e58e35d50_1 : Rule :=
  ⟨["加强中山陵园风景区的保护和管理", "永续利用风景名胜资源"], some "根据国务院《风景名胜区条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_df2e58e35d50_1 (e : Review) :
    linked check_df2e58e35d50_1 e = true ↔ e.sameVersion = true ∧ check_df2e58e35d50_1.goals ≠ [] ∧
      (∀ g ∈ check_df2e58e35d50_1.goals, e.supported g = true) ∧
      (∀ s, check_df2e58e35d50_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df2e58e35d50_1.background = some s → e.identified s = true) :=
  linked_iff check_df2e58e35d50_1 e
set_option maxRecDepth 4096 in
example : tests check_df2e58e35d50_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第一条（节选）　为了保障和规范市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_e6828a162da1_1 : Rule :=
  ⟨["保障和规范市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定", some "结合本市实际"⟩
theorem rule_e6828a162da1_1 (e : Review) :
    linked check_e6828a162da1_1 e = true ↔ e.sameVersion = true ∧ check_e6828a162da1_1.goals ≠ [] ∧
      (∀ g ∈ check_e6828a162da1_1.goals, e.supported g = true) ∧
      (∀ s, check_e6828a162da1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6828a162da1_1.background = some s → e.identified s = true) :=
  linked_iff check_e6828a162da1_1 e
set_option maxRecDepth 4096 in
example : tests check_e6828a162da1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第一条（节选）　为了保护华侨合法权益，根据宪法和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1e1b99f27bb0_1 : Rule :=
  ⟨["保护华侨合法权益"], some "根据宪法和有关法律、法规", some "结合本市实际"⟩
theorem rule_1e1b99f27bb0_1 (e : Review) :
    linked check_1e1b99f27bb0_1 e = true ↔ e.sameVersion = true ∧ check_1e1b99f27bb0_1.goals ≠ [] ∧
      (∀ g ∈ check_1e1b99f27bb0_1.goals, e.supported g = true) ∧
      (∀ s, check_1e1b99f27bb0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e1b99f27bb0_1.background = some s → e.identified s = true) :=
  linked_iff check_1e1b99f27bb0_1 e
set_option maxRecDepth 4096 in
example : tests check_1e1b99f27bb0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第一条（节选）　为了保障国家公祭活动顺利进行，加强对国家公祭设施的保护和管理，凝聚民族精神，激发爱国热情，弘扬社会主义核心价值观，根据《全国人民代表大会常务委员会关于设立南京大屠杀死难者国家公祭日的决定》《中华人民共和国英雄烈士保护法》和国家有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b818cb4a569f_1 : Rule :=
  ⟨["保障国家公祭活动顺利进行", "加强对国家公祭设施的保护和管理", "凝聚民族精神", "激发爱国热情", "弘扬社会主义核心价值观"], some "根据《全国人民代表大会常务委员会关于设立南京大屠杀死难者国家公祭日的决定》《中华人民共和国英雄烈士保护法》和国家有关规定", some "结合本市实际"⟩
theorem rule_b818cb4a569f_1 (e : Review) :
    linked check_b818cb4a569f_1 e = true ↔ e.sameVersion = true ∧ check_b818cb4a569f_1.goals ≠ [] ∧
      (∀ g ∈ check_b818cb4a569f_1.goals, e.supported g = true) ∧
      (∀ s, check_b818cb4a569f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b818cb4a569f_1.background = some s → e.identified s = true) :=
  linked_iff check_b818cb4a569f_1 e
set_option maxRecDepth 4096 in
example : tests check_b818cb4a569f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第一条（节选）　为了加强城市绿化管理，改善城市生态环境，彰显人文绿都特色，促进经济社会可持续发展，根据国务院《城市绿化条例》、《江苏省城市绿化管理条例》等有关法律、法规规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6b6011b9f5ed_1 : Rule :=
  ⟨["加强城市绿化管理", "改善城市生态环境", "彰显人文绿都特色", "促进经济社会可持续发展"], some "根据国务院《城市绿化条例》、《江苏省城市绿化管理条例》等有关法律、法规规定", some "结合本市实际"⟩
theorem rule_6b6011b9f5ed_1 (e : Review) :
    linked check_6b6011b9f5ed_1 e = true ↔ e.sameVersion = true ∧ check_6b6011b9f5ed_1.goals ≠ [] ∧
      (∀ g ∈ check_6b6011b9f5ed_1.goals, e.supported g = true) ∧
      (∀ s, check_6b6011b9f5ed_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6b6011b9f5ed_1.background = some s → e.identified s = true) :=
  linked_iff check_6b6011b9f5ed_1 e
set_option maxRecDepth 4096 in
example : tests check_6b6011b9f5ed_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第一条（节选）　为了加强民用建筑节能管理，降低使用能耗，提高能源利用效率，根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》和《公共机构节能条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4ac63fd6c002_1 : Rule :=
  ⟨["加强民用建筑节能管理", "降低使用能耗", "提高能源利用效率"], some "根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》和《公共机构节能条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_4ac63fd6c002_1 (e : Review) :
    linked check_4ac63fd6c002_1 e = true ↔ e.sameVersion = true ∧ check_4ac63fd6c002_1.goals ≠ [] ∧
      (∀ g ∈ check_4ac63fd6c002_1.goals, e.supported g = true) ∧
      (∀ s, check_4ac63fd6c002_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4ac63fd6c002_1.background = some s → e.identified s = true) :=
  linked_iff check_4ac63fd6c002_1 e
set_option maxRecDepth 4096 in
example : tests check_4ac63fd6c002_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
