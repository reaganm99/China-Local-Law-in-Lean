import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第一条（节选）　为了加强幼儿园规划建设，促进学前教育健康发展，根据《中华人民共和国教育法》《中华人民共和国城乡规划法》等有关法律法规的规定，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_25a9e8f2d5c8_1 : Rule :=
  ⟨["加强幼儿园规划建设", "促进学前教育健康发展"], some "根据《中华人民共和国教育法》《中华人民共和国城乡规划法》等有关法律法规的规定", some "结合自治州实际"⟩
theorem rule_25a9e8f2d5c8_1 (e : Review) :
    linked check_25a9e8f2d5c8_1 e = true ↔ e.sameVersion = true ∧ check_25a9e8f2d5c8_1.goals ≠ [] ∧
      (∀ g ∈ check_25a9e8f2d5c8_1.goals, e.supported g = true) ∧
      (∀ s, check_25a9e8f2d5c8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25a9e8f2d5c8_1.background = some s → e.identified s = true) :=
  linked_iff check_25a9e8f2d5c8_1 e
set_option maxRecDepth 4096 in
example : tests check_25a9e8f2d5c8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第一条（节选）　为了加强樟江流域生态环境保护，合理开发利用自然资源，促进流域内经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规的规定，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8afa5423811a_1 : Rule :=
  ⟨["加强樟江流域生态环境保护", "合理开发利用自然资源", "促进流域内经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规的规定", some "结合自治州实际"⟩
theorem rule_8afa5423811a_1 (e : Review) :
    linked check_8afa5423811a_1 e = true ↔ e.sameVersion = true ∧ check_8afa5423811a_1.goals ≠ [] ∧
      (∀ g ∈ check_8afa5423811a_1.goals, e.supported g = true) ∧
      (∀ s, check_8afa5423811a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8afa5423811a_1.background = some s → e.identified s = true) :=
  linked_iff check_8afa5423811a_1 e
set_option maxRecDepth 4096 in
example : tests check_8afa5423811a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第一条（节选）　为了加强对水书文化的保护、传承和发展，根据《中华人民共和国非物质文化遗产法》《中华人民共和国档案法》《中华人民共和国文物保护法》等有关法律法规的规定，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_73beec086c2f_1 : Rule :=
  ⟨["加强对水书文化的保护、传承和发展"], some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国档案法》《中华人民共和国文物保护法》等有关法律法规的规定", some "结合自治州实际"⟩
theorem rule_73beec086c2f_1 (e : Review) :
    linked check_73beec086c2f_1 e = true ↔ e.sameVersion = true ∧ check_73beec086c2f_1.goals ≠ [] ∧
      (∀ g ∈ check_73beec086c2f_1.goals, e.supported g = true) ∧
      (∀ s, check_73beec086c2f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_73beec086c2f_1.background = some s → e.identified s = true) :=
  linked_iff check_73beec086c2f_1 e
set_option maxRecDepth 4096 in
example : tests check_73beec086c2f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第一条（节选）　为了保护涟江流域生态环境，科学合理开发利用自然资源，促进涟江流域经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《贵州省河道条例》等法律法规的规定，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_045539edf29e_1 : Rule :=
  ⟨["保护涟江流域生态环境", "科学合理开发利用自然资源", "促进涟江流域经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《贵州省河道条例》等法律法规的规定", some "结合本州实际"⟩
theorem rule_045539edf29e_1 (e : Review) :
    linked check_045539edf29e_1 e = true ↔ e.sameVersion = true ∧ check_045539edf29e_1.goals ≠ [] ∧
      (∀ g ∈ check_045539edf29e_1.goals, e.supported g = true) ∧
      (∀ s, check_045539edf29e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_045539edf29e_1.background = some s → e.identified s = true) :=
  linked_iff check_045539edf29e_1 e
set_option maxRecDepth 4096 in
example : tests check_045539edf29e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
