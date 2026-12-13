import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第一条（节选）　为了加强历史文化名城保护，继承优秀历史文化遗产，延续城市文脉，持续提升城市文化软实力,根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《浙江省历史文化名城名镇名村保护条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f480ea87c881_1 : Rule :=
  ⟨["加强历史文化名城保护", "继承优秀历史文化遗产", "延续城市文脉", "持续提升城市文化软实力"], some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《浙江省历史文化名城名镇名村保护条例》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_f480ea87c881_1 (e : Review) :
    linked check_f480ea87c881_1 e = true ↔ e.sameVersion = true ∧ check_f480ea87c881_1.goals ≠ [] ∧
      (∀ g ∈ check_f480ea87c881_1.goals, e.supported g = true) ∧
      (∀ s, check_f480ea87c881_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f480ea87c881_1.background = some s → e.identified s = true) :=
  linked_iff check_f480ea87c881_1 e
set_option maxRecDepth 4096 in
example : tests check_f480ea87c881_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第一条（节选）　为了规范房地产开发经营行为，促进房地产业健康发展，根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》等有关法律、法规，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_77ddcffda703_1 : Rule :=
  ⟨["规范房地产开发经营行为", "促进房地产业健康发展"], some "根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_77ddcffda703_1 (e : Review) :
    linked check_77ddcffda703_1 e = true ↔ e.sameVersion = true ∧ check_77ddcffda703_1.goals ≠ [] ∧
      (∀ g ∈ check_77ddcffda703_1.goals, e.supported g = true) ∧
      (∀ s, check_77ddcffda703_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77ddcffda703_1.background = some s → e.identified s = true) :=
  linked_iff check_77ddcffda703_1 e
set_option maxRecDepth 4096 in
example : tests check_77ddcffda703_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第一条（节选）　为加强档案事业建设,有效地保护和利用档案,为我市经济建设和社会发展服务,根据《中华人民共和国档案法》和《浙江省实施〈中华人民共和国档案法〉办法》,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_36b6f5904303_1 : Rule :=
  ⟨["加强档案事业建设", "有效地保护和利用档案", "为我市经济建设和社会发展服务"], some "根据《中华人民共和国档案法》和《浙江省实施〈中华人民共和国档案法〉办法》", some "结合本市实际"⟩
theorem rule_36b6f5904303_1 (e : Review) :
    linked check_36b6f5904303_1 e = true ↔ e.sameVersion = true ∧ check_36b6f5904303_1.goals ≠ [] ∧
      (∀ g ∈ check_36b6f5904303_1.goals, e.supported g = true) ∧
      (∀ s, check_36b6f5904303_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_36b6f5904303_1.background = some s → e.identified s = true) :=
  linked_iff check_36b6f5904303_1 e
set_option maxRecDepth 4096 in
example : tests check_36b6f5904303_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第一条（节选）　为了加强民用建筑节能管理，降低建筑能耗，提高能源利用效率，根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》、《公共机构节能条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_847d4b1e5572_1 : Rule :=
  ⟨["加强民用建筑节能管理", "降低建筑能耗", "提高能源利用效率"], some "根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》、《公共机构节能条例》等法律、法规", some "结合本市实际"⟩
theorem rule_847d4b1e5572_1 (e : Review) :
    linked check_847d4b1e5572_1 e = true ↔ e.sameVersion = true ∧ check_847d4b1e5572_1.goals ≠ [] ∧
      (∀ g ∈ check_847d4b1e5572_1.goals, e.supported g = true) ∧
      (∀ s, check_847d4b1e5572_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_847d4b1e5572_1.background = some s → e.identified s = true) :=
  linked_iff check_847d4b1e5572_1 e
set_option maxRecDepth 4096 in
example : tests check_847d4b1e5572_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第一条（节选）　为了推进淳安特别生态功能区保护与发展，贯彻“绿水青山就是金山银山”理念，建设生态文明，持续保障和改善民生，促进共同富裕，根据相关法律、法规和有关规定，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a1529ebaba4b_1 : Rule :=
  ⟨["推进淳安特别生态功能区保护与发展", "贯彻“绿水青山就是金山银山”理念", "建设生态文明", "持续保障和改善民生", "促进共同富裕"], some "根据相关法律、法规和有关规定", some "结合实际"⟩
theorem rule_a1529ebaba4b_1 (e : Review) :
    linked check_a1529ebaba4b_1 e = true ↔ e.sameVersion = true ∧ check_a1529ebaba4b_1.goals ≠ [] ∧
      (∀ g ∈ check_a1529ebaba4b_1.goals, e.supported g = true) ∧
      (∀ s, check_a1529ebaba4b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a1529ebaba4b_1.background = some s → e.identified s = true) :=
  linked_iff check_a1529ebaba4b_1 e
set_option maxRecDepth 4096 in
example : tests check_a1529ebaba4b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第一条（节选）　为了加强良渚古城遗址世界文化遗产的保护和管理，履行《保护世界文化和自然遗产公约》规定的责任和义务，推进中华优秀传统文化的传承和发展，根据《中华人民共和国文物保护法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_89cebb83f849_1 : Rule :=
  ⟨["加强良渚古城遗址世界文化遗产的保护和管理", "履行《保护世界文化和自然遗产公约》规定的责任和义务", "推进中华优秀传统文化的传承和发展"], some "根据《中华人民共和国文物保护法》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_89cebb83f849_1 (e : Review) :
    linked check_89cebb83f849_1 e = true ↔ e.sameVersion = true ∧ check_89cebb83f849_1.goals ≠ [] ∧
      (∀ g ∈ check_89cebb83f849_1.goals, e.supported g = true) ∧
      (∀ s, check_89cebb83f849_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89cebb83f849_1.background = some s → e.identified s = true) :=
  linked_iff check_89cebb83f849_1 e
set_option maxRecDepth 4096 in
example : tests check_89cebb83f849_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第一条（节选）　为了加强杭州市萧山湘湖旅游度假区（以下简称湘湖度假区）的保护、建设和管理，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_88206e577cde_1 : Rule :=
  ⟨["加强杭州市萧山湘湖旅游度假区（以下简称湘湖度假区）的保护、建设和管理"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_88206e577cde_1 (e : Review) :
    linked check_88206e577cde_1 e = true ↔ e.sameVersion = true ∧ check_88206e577cde_1.goals ≠ [] ∧
      (∀ g ∈ check_88206e577cde_1.goals, e.supported g = true) ∧
      (∀ s, check_88206e577cde_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_88206e577cde_1.background = some s → e.identified s = true) :=
  linked_iff check_88206e577cde_1 e
set_option maxRecDepth 4096 in
example : tests check_88206e577cde_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第一条（节选）　为加强对西湖水域的保护和管理，改善西湖水域的水质，美化西湖景观，促进西湖风景资源的科学、合理开发利用，根据有关法律、法规，结合西湖水域的实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e397102dc86f_1 : Rule :=
  ⟨["加强对西湖水域的保护和管理", "改善西湖水域的水质", "美化西湖景观", "促进西湖风景资源的科学、合理开发利用"], some "根据有关法律、法规", some "结合西湖水域的实际情况"⟩
theorem rule_e397102dc86f_1 (e : Review) :
    linked check_e397102dc86f_1 e = true ↔ e.sameVersion = true ∧ check_e397102dc86f_1.goals ≠ [] ∧
      (∀ g ∈ check_e397102dc86f_1.goals, e.supported g = true) ∧
      (∀ s, check_e397102dc86f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e397102dc86f_1.background = some s → e.identified s = true) :=
  linked_iff check_e397102dc86f_1 e
set_option maxRecDepth 4096 in
example : tests check_e397102dc86f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第一条（节选）　为了加强杭州西湖文化景观的保护和管理，根据《中华人民共和国文物保护法》、国务院《风景名胜区条例》等法律、法规的规定，制定本条例。
制定目的与明列依据核对
-/
def check_e0a9b96423fb_1 : Rule :=
  ⟨["加强杭州西湖文化景观的保护和管理"], some "根据《中华人民共和国文物保护法》、国务院《风景名胜区条例》等法律、法规的规定", none⟩
theorem rule_e0a9b96423fb_1 (e : Review) :
    linked check_e0a9b96423fb_1 e = true ↔ e.sameVersion = true ∧ check_e0a9b96423fb_1.goals ≠ [] ∧
      (∀ g ∈ check_e0a9b96423fb_1.goals, e.supported g = true) ∧
      (∀ s, check_e0a9b96423fb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e0a9b96423fb_1.background = some s → e.identified s = true) :=
  linked_iff check_e0a9b96423fb_1 e
set_option maxRecDepth 4096 in
example : tests check_e0a9b96423fb_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
