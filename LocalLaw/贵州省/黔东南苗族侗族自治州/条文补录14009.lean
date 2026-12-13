import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第一条（节选）　为了加强㵲阳河流域生态环境保护，促进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5a1b3fc336a1_1 : Rule :=
  ⟨["加强㵲阳河流域生态环境保护", "促进生态文明建设"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律法规", some "结合本州实际"⟩
theorem rule_5a1b3fc336a1_1 (e : Review) :
    linked check_5a1b3fc336a1_1 e = true ↔ e.sameVersion = true ∧ check_5a1b3fc336a1_1.goals ≠ [] ∧
      (∀ g ∈ check_5a1b3fc336a1_1.goals, e.supported g = true) ∧
      (∀ s, check_5a1b3fc336a1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5a1b3fc336a1_1.background = some s → e.identified s = true) :=
  linked_iff check_5a1b3fc336a1_1 e
set_option maxRecDepth 4096 in
example : tests check_5a1b3fc336a1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第一条（节选）　为了改善乡村人居环境，建设美丽宜居乡村，促进生态文明建设，推动乡村振兴战略实施，弘扬社会主义核心价值观，根据《中华人民共和国生态环境法典》等有关法律法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1b92b0c33d88_1 : Rule :=
  ⟨["改善乡村人居环境", "建设美丽宜居乡村", "促进生态文明建设", "推动乡村振兴战略实施", "弘扬社会主义核心价值观"], some "根据《中华人民共和国生态环境法典》等有关法律法规", some "结合本州实际"⟩
theorem rule_1b92b0c33d88_1 (e : Review) :
    linked check_1b92b0c33d88_1 e = true ↔ e.sameVersion = true ∧ check_1b92b0c33d88_1.goals ≠ [] ∧
      (∀ g ∈ check_1b92b0c33d88_1.goals, e.supported g = true) ∧
      (∀ s, check_1b92b0c33d88_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1b92b0c33d88_1.background = some s → e.identified s = true) :=
  linked_iff check_1b92b0c33d88_1 e
set_option maxRecDepth 4096 in
example : tests check_1b92b0c33d88_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第一条（节选）　为了加强月亮山梯田保护，促进梯田永续利用，根据《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》等有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_97375c274624_1 : Rule :=
  ⟨["加强月亮山梯田保护", "促进梯田永续利用"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》等有关法律法规", some "结合自治州实际"⟩
theorem rule_97375c274624_1 (e : Review) :
    linked check_97375c274624_1 e = true ↔ e.sameVersion = true ∧ check_97375c274624_1.goals ≠ [] ∧
      (∀ g ∈ check_97375c274624_1.goals, e.supported g = true) ∧
      (∀ s, check_97375c274624_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97375c274624_1.background = some s → e.identified s = true) :=
  linked_iff check_97375c274624_1 e
set_option maxRecDepth 4096 in
example : tests check_97375c274624_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第一条（节选）　为了加强隆里古城的保护，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》、《风景名胜区条例》等法律法规的规定，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7f70057ee054_1 : Rule :=
  ⟨["加强隆里古城的保护"], some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》、《风景名胜区条例》等法律法规的规定", some "结合实际"⟩
theorem rule_7f70057ee054_1 (e : Review) :
    linked check_7f70057ee054_1 e = true ↔ e.sameVersion = true ∧ check_7f70057ee054_1.goals ≠ [] ∧
      (∀ g ∈ check_7f70057ee054_1.goals, e.supported g = true) ∧
      (∀ s, check_7f70057ee054_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7f70057ee054_1.background = some s → e.identified s = true) :=
  linked_iff check_7f70057ee054_1 e
set_option maxRecDepth 4096 in
example : tests check_7f70057ee054_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
