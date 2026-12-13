import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》和国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ac0b4c0a419e_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_ac0b4c0a419e_1 (e : Review) :
    linked check_ac0b4c0a419e_1 e = true ↔ e.sameVersion = true ∧ check_ac0b4c0a419e_1.goals ≠ [] ∧
      (∀ g ∈ check_ac0b4c0a419e_1.goals, e.supported g = true) ∧
      (∀ s, check_ac0b4c0a419e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ac0b4c0a419e_1.background = some s → e.identified s = true) :=
  linked_iff check_ac0b4c0a419e_1 e
set_option maxRecDepth 4096 in
example : tests check_ac0b4c0a419e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第一条（节选）　为了加强呼伦湖国家级自然保护区（以下简称保护区）的保护和管理，维护其生态功能和生物多样性，促进经济社会协调发展，根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》和国家有关法律、法规，结合保护区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_67ce7b90eb86_1 : Rule :=
  ⟨["加强呼伦湖国家级自然保护区（以下简称保护区）的保护和管理，维护其生态功能和生物多样性，促进经济社会协调发展"], some "根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》和国家有关法律、法规", some "结合保护区实际"⟩
theorem rule_67ce7b90eb86_1 (e : Review) :
    linked check_67ce7b90eb86_1 e = true ↔ e.sameVersion = true ∧ check_67ce7b90eb86_1.goals ≠ [] ∧
      (∀ g ∈ check_67ce7b90eb86_1.goals, e.supported g = true) ∧
      (∀ s, check_67ce7b90eb86_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67ce7b90eb86_1.background = some s → e.identified s = true) :=
  linked_iff check_67ce7b90eb86_1 e
set_option maxRecDepth 4096 in
example : tests check_67ce7b90eb86_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》、《征兵工作条例》等国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d6f02c8458f9_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_d6f02c8458f9_1 (e : Review) :
    linked check_d6f02c8458f9_1 e = true ↔ e.sameVersion = true ∧ check_d6f02c8458f9_1.goals ≠ [] ∧
      (∀ g ∈ check_d6f02c8458f9_1.goals, e.supported g = true) ∧
      (∀ s, check_d6f02c8458f9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d6f02c8458f9_1.background = some s → e.identified s = true) :=
  linked_iff check_d6f02c8458f9_1 e
set_option maxRecDepth 4096 in
example : tests check_d6f02c8458f9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第一条（节选）　为加强气象工作，充分发挥其在经济建设、国防建设和社会发展中的重要作用，根据国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_eb56db333575_1 : Rule :=
  ⟨["加强气象工作，充分发挥其在经济建设、国防建设和社会发展中的重要作用"], some "根据国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_eb56db333575_1 (e : Review) :
    linked check_eb56db333575_1 e = true ↔ e.sameVersion = true ∧ check_eb56db333575_1.goals ≠ [] ∧
      (∀ g ∈ check_eb56db333575_1.goals, e.supported g = true) ∧
      (∀ s, check_eb56db333575_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eb56db333575_1.background = some s → e.identified s = true) :=
  linked_iff check_eb56db333575_1 e
set_option maxRecDepth 4096 in
example : tests check_eb56db333575_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第一条（节选）　为了加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设和社会发展服务，根据《中华人民共和国测绘法》和国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4b2772e0d3f8_1 : Rule :=
  ⟨["加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设和社会发展服务"], some "根据《中华人民共和国测绘法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_4b2772e0d3f8_1 (e : Review) :
    linked check_4b2772e0d3f8_1 e = true ↔ e.sameVersion = true ∧ check_4b2772e0d3f8_1.goals ≠ [] ∧
      (∀ g ∈ check_4b2772e0d3f8_1.goals, e.supported g = true) ∧
      (∀ s, check_4b2772e0d3f8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4b2772e0d3f8_1.background = some s → e.identified s = true) :=
  linked_iff check_4b2772e0d3f8_1 e
set_option maxRecDepth 4096 in
example : tests check_4b2772e0d3f8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a1bf5b9fc344_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_a1bf5b9fc344_1 (e : Review) :
    linked check_a1bf5b9fc344_1 e = true ↔ e.sameVersion = true ∧ check_a1bf5b9fc344_1.goals ≠ [] ∧
      (∀ g ∈ check_a1bf5b9fc344_1.goals, e.supported g = true) ∧
      (∀ s, check_a1bf5b9fc344_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a1bf5b9fc344_1.background = some s → e.identified s = true) :=
  linked_iff check_a1bf5b9fc344_1 e
set_option maxRecDepth 4096 in
example : tests check_a1bf5b9fc344_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第一条（节选）　为了加强爱国卫生工作，改善城乡人居环境，预防控制疾病，提高公民健康素养水平，推进健康内蒙古建设，根据国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4cac192cc90b_1 : Rule :=
  ⟨["加强爱国卫生工作，改善城乡人居环境，预防控制疾病，提高公民健康素养水平，推进健康内蒙古建设"], some "根据国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_4cac192cc90b_1 (e : Review) :
    linked check_4cac192cc90b_1 e = true ↔ e.sameVersion = true ∧ check_4cac192cc90b_1.goals ≠ [] ∧
      (∀ g ∈ check_4cac192cc90b_1.goals, e.supported g = true) ∧
      (∀ s, check_4cac192cc90b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4cac192cc90b_1.background = some s → e.identified s = true) :=
  linked_iff check_4cac192cc90b_1 e
set_option maxRecDepth 4096 in
example : tests check_4cac192cc90b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第一条（节选）　为了预防土地沙化，治理沙化土地，维护生态安全，筑牢我国北方重要生态安全屏障，促进经济和社会的可持续发展，根据《中华人民共和国防沙治沙法》和国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_25760ed43daa_1 : Rule :=
  ⟨["预防土地沙化，治理沙化土地，维护生态安全，筑牢我国北方重要生态安全屏障，促进经济和社会的可持续发展"], some "根据《中华人民共和国防沙治沙法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_25760ed43daa_1 (e : Review) :
    linked check_25760ed43daa_1 e = true ↔ e.sameVersion = true ∧ check_25760ed43daa_1.goals ≠ [] ∧
      (∀ g ∈ check_25760ed43daa_1.goals, e.supported g = true) ∧
      (∀ s, check_25760ed43daa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25760ed43daa_1.background = some s → e.identified s = true) :=
  linked_iff check_25760ed43daa_1 e
set_option maxRecDepth 4096 in
example : tests check_25760ed43daa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第一条（节选）　为了保护额济纳胡杨林资源，维持生物多样性，促进经济社会可持续发展，根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》等国家有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8a02c131fe2b_1 : Rule :=
  ⟨["保护额济纳胡杨林资源，维持生物多样性，促进经济社会可持续发展"], some "根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_8a02c131fe2b_1 (e : Review) :
    linked check_8a02c131fe2b_1 e = true ↔ e.sameVersion = true ∧ check_8a02c131fe2b_1.goals ≠ [] ∧
      (∀ g ∈ check_8a02c131fe2b_1.goals, e.supported g = true) ∧
      (∀ s, check_8a02c131fe2b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8a02c131fe2b_1.background = some s → e.identified s = true) :=
  linked_iff check_8a02c131fe2b_1 e
set_option maxRecDepth 4096 in
example : tests check_8a02c131fe2b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
