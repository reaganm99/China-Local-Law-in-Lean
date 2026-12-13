import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第一条（节选）　为了规范河道管理保护工作，保障防洪安全，改善水环境，发挥水系的综合效益，促进生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6699a2a37f4b_1 : Rule :=
  ⟨["规范河道管理保护工作，保障防洪安全，改善水环境，发挥水系的综合效益，促进生态文明建设"], some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_6699a2a37f4b_1 (e : Review) :
    linked check_6699a2a37f4b_1 e = true ↔ e.sameVersion = true ∧ check_6699a2a37f4b_1.goals ≠ [] ∧
      (∀ g ∈ check_6699a2a37f4b_1.goals, e.supported g = true) ∧
      (∀ s, check_6699a2a37f4b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6699a2a37f4b_1.background = some s → e.identified s = true) :=
  linked_iff check_6699a2a37f4b_1 e
set_option maxRecDepth 4096 in
example : tests check_6699a2a37f4b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第一条（节选）　为了保障公共安全和人身、财产安全，改善大气环境质量，控制噪声污染，推进现代城市文明建设，根据《中华人民共和国环境保护法》和《烟花爆竹安全管理条例》等法律、法规相关规定，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_ce7f697be9e7_1 : Rule :=
  ⟨["保障公共安全和人身、财产安全，改善大气环境质量，控制噪声污染，推进现代城市文明建设"], some "根据《中华人民共和国环境保护法》和《烟花爆竹安全管理条例》等法律、法规相关规定", some "结合本市实际"⟩
theorem rule_ce7f697be9e7_1 (e : Review) :
    linked check_ce7f697be9e7_1 e = true ↔ e.sameVersion = true ∧ check_ce7f697be9e7_1.goals ≠ [] ∧
      (∀ g ∈ check_ce7f697be9e7_1.goals, e.supported g = true) ∧
      (∀ s, check_ce7f697be9e7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce7f697be9e7_1.background = some s → e.identified s = true) :=
  linked_iff check_ce7f697be9e7_1 e
set_option maxRecDepth 4096 in
example : tests check_ce7f697be9e7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
