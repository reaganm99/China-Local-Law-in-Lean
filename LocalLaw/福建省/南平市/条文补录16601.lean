import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第一条（节选）　为了保障人民群众生命财产安全和城市安全发展，推进城市防洪排涝体系建设，防御和减轻洪涝灾害，根据《中华人民共和国防洪法》《城镇排水与污水处理条例》《福建省防洪条例》等法律、法规，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_1d6a08926a99_1 : Rule :=
  ⟨["保障人民群众生命财产安全和城市安全发展，推进城市防洪排涝体系建设，防御和减轻洪涝灾害"], some "根据《中华人民共和国防洪法》《城镇排水与污水处理条例》《福建省防洪条例》等法律、法规", some "结合本市实际"⟩
theorem rule_1d6a08926a99_1 (e : Review) :
    linked check_1d6a08926a99_1 e = true ↔ e.sameVersion = true ∧ check_1d6a08926a99_1.goals ≠ [] ∧
      (∀ g ∈ check_1d6a08926a99_1.goals, e.supported g = true) ∧
      (∀ s, check_1d6a08926a99_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1d6a08926a99_1.background = some s → e.identified s = true) :=
  linked_iff check_1d6a08926a99_1 e
set_option maxRecDepth 4096 in
example : tests check_1d6a08926a99_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
