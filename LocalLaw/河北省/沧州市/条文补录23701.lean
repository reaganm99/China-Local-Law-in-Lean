import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第一条（节选）　为了加强南大港湿地保护，维护湿地生态功能及生物多样性，促进湿地资源可持续发展与利用，保障生态安全
立法目的中相邻的多项目标
-/
def check_cfa38e4c2242_1 : Rule :=
  ⟨["加强南大港湿地保护", "维护湿地生态功能及生物多样性", "促进湿地资源可持续发展与利用", "保障生态安全"], none, none⟩
theorem rule_cfa38e4c2242_1 (e : Review) :
    linked check_cfa38e4c2242_1 e = true ↔ e.sameVersion = true ∧ check_cfa38e4c2242_1.goals ≠ [] ∧
      (∀ g ∈ check_cfa38e4c2242_1.goals, e.supported g = true) ∧
      (∀ s, check_cfa38e4c2242_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfa38e4c2242_1.background = some s → e.identified s = true) :=
  linked_iff check_cfa38e4c2242_1 e
set_option maxRecDepth 4096 in
example : tests check_cfa38e4c2242_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
