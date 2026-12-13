import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬和践行社会主义核心价值观，根据《中华人民共和国反家庭暴力法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_861fa29a8974_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬和践行社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_861fa29a8974_1 (e : Review) :
    linked check_861fa29a8974_1 e = true ↔ e.sameVersion = true ∧ check_861fa29a8974_1.goals ≠ [] ∧
      (∀ g ∈ check_861fa29a8974_1.goals, e.supported g = true) ∧
      (∀ s, check_861fa29a8974_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_861fa29a8974_1.background = some s → e.identified s = true) :=
  linked_iff check_861fa29a8974_1 e
set_option maxRecDepth 4096 in
example : tests check_861fa29a8974_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第一条（节选）　为了加强对地震安全性评价的管理，防御与减轻地震灾害，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》、国务院《地震安全性评价管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d934c067feff_1 : Rule :=
  ⟨["加强对地震安全性评价的管理，防御与减轻地震灾害，保护人民生命和财产安全"], some "根据《中华人民共和国防震减灾法》、国务院《地震安全性评价管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_d934c067feff_1 (e : Review) :
    linked check_d934c067feff_1 e = true ↔ e.sameVersion = true ∧ check_d934c067feff_1.goals ≠ [] ∧
      (∀ g ∈ check_d934c067feff_1.goals, e.supported g = true) ∧
      (∀ s, check_d934c067feff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d934c067feff_1.background = some s → e.identified s = true) :=
  linked_iff check_d934c067feff_1 e
set_option maxRecDepth 4096 in
example : tests check_d934c067feff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等法律、行政法规，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_33c0bf768101_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_33c0bf768101_1 (e : Review) :
    linked check_33c0bf768101_1 e = true ↔ e.sameVersion = true ∧ check_33c0bf768101_1.goals ≠ [] ∧
      (∀ g ∈ check_33c0bf768101_1.goals, e.supported g = true) ∧
      (∀ s, check_33c0bf768101_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_33c0bf768101_1.background = some s → e.identified s = true) :=
  linked_iff check_33c0bf768101_1 e
set_option maxRecDepth 4096 in
example : tests check_33c0bf768101_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》、《征兵工作条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f9888a05829f_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_f9888a05829f_1 (e : Review) :
    linked check_f9888a05829f_1 e = true ↔ e.sameVersion = true ∧ check_f9888a05829f_1.goals ≠ [] ∧
      (∀ g ∈ check_f9888a05829f_1.goals, e.supported g = true) ∧
      (∀ s, check_f9888a05829f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9888a05829f_1.background = some s → e.identified s = true) :=
  linked_iff check_f9888a05829f_1 e
set_option maxRecDepth 4096 in
example : tests check_f9888a05829f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全，保护河道生态环境，发挥河道综合功能，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e2029201b2bb_1 : Rule :=
  ⟨["加强河道管理，保障防洪安全，保护河道生态环境，发挥河道综合功能"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_e2029201b2bb_1 (e : Review) :
    linked check_e2029201b2bb_1 e = true ↔ e.sameVersion = true ∧ check_e2029201b2bb_1.goals ≠ [] ∧
      (∀ g ∈ check_e2029201b2bb_1.goals, e.supported g = true) ∧
      (∀ s, check_e2029201b2bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2029201b2bb_1.background = some s → e.identified s = true) :=
  linked_iff check_e2029201b2bb_1 e
set_option maxRecDepth 4096 in
example : tests check_e2029201b2bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第一条（节选）　为了加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》和国务院《基础测绘条例》《地图管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7426b1d4b6c0_1 : Rule :=
  ⟨["加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》和国务院《基础测绘条例》《地图管理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7426b1d4b6c0_1 (e : Review) :
    linked check_7426b1d4b6c0_1 e = true ↔ e.sameVersion = true ∧ check_7426b1d4b6c0_1.goals ≠ [] ∧
      (∀ g ∈ check_7426b1d4b6c0_1.goals, e.supported g = true) ∧
      (∀ s, check_7426b1d4b6c0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7426b1d4b6c0_1.background = some s → e.identified s = true) :=
  linked_iff check_7426b1d4b6c0_1 e
set_option maxRecDepth 4096 in
example : tests check_7426b1d4b6c0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第一条（节选）　为了加强生物多样性保护，保障生态安全，筑牢国家西部生态安全屏障，推进美丽甘肃建设，实现人与自然和谐共生，根据有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_85c5596222b0_1 : Rule :=
  ⟨["加强生物多样性保护，保障生态安全，筑牢国家西部生态安全屏障，推进美丽甘肃建设，实现人与自然和谐共生"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_85c5596222b0_1 (e : Review) :
    linked check_85c5596222b0_1 e = true ↔ e.sameVersion = true ∧ check_85c5596222b0_1.goals ≠ [] ∧
      (∀ g ∈ check_85c5596222b0_1.goals, e.supported g = true) ∧
      (∀ s, check_85c5596222b0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85c5596222b0_1.background = some s → e.identified s = true) :=
  linked_iff check_85c5596222b0_1 e
set_option maxRecDepth 4096 in
example : tests check_85c5596222b0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第一条（节选）　为了规范电信设施建设和保护，保障电信设施安全稳定运行和电信网络安全畅通，维护电信用户和电信业务经营者的合法权益，促进电信业健康发展，根据《中华人民共和国电信条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2b94c47f8c63_1 : Rule :=
  ⟨["规范电信设施建设和保护，保障电信设施安全稳定运行和电信网络安全畅通，维护电信用户和电信业务经营者的合法权益，促进电信业健康发展"], some "根据《中华人民共和国电信条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_2b94c47f8c63_1 (e : Review) :
    linked check_2b94c47f8c63_1 e = true ↔ e.sameVersion = true ∧ check_2b94c47f8c63_1.goals ≠ [] ∧
      (∀ g ∈ check_2b94c47f8c63_1.goals, e.supported g = true) ∧
      (∀ s, check_2b94c47f8c63_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b94c47f8c63_1.background = some s → e.identified s = true) :=
  linked_iff check_2b94c47f8c63_1 e
set_option maxRecDepth 4096 in
example : tests check_2b94c47f8c63_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第一条（节选）　为了加强甘肃祁连山国家级自然保护区（以下简称保护区）水源涵养林及其他自然资源的保护管理，保护自然环境，保持生物多样性，根据《中华人民共和国环境保护法》《中华人民共和国森林法》《中华人民共和国自然保护区条例》等有关法律、法规，结合保护区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1e1f4e18ed9e_1 : Rule :=
  ⟨["加强甘肃祁连山国家级自然保护区（以下简称保护区）水源涵养林及其他自然资源的保护管理，保护自然环境，保持生物多样性"], some "根据《中华人民共和国环境保护法》《中华人民共和国森林法》《中华人民共和国自然保护区条例》等有关法律、法规", some "结合保护区实际"⟩
theorem rule_1e1f4e18ed9e_1 (e : Review) :
    linked check_1e1f4e18ed9e_1 e = true ↔ e.sameVersion = true ∧ check_1e1f4e18ed9e_1.goals ≠ [] ∧
      (∀ g ∈ check_1e1f4e18ed9e_1.goals, e.supported g = true) ∧
      (∀ s, check_1e1f4e18ed9e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e1f4e18ed9e_1.background = some s → e.identified s = true) :=
  linked_iff check_1e1f4e18ed9e_1 e
set_option maxRecDepth 4096 in
example : tests check_1e1f4e18ed9e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
