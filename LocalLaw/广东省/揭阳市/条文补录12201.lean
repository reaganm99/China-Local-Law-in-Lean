import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第一条（节选）　为了保障公民的基本阅读权利，提高公民的思想道德和科学文化素质，培育和践行社会主义核心价值观，传承中华优秀传统文化，推动“书香揭阳”建设，根据《中华人民共和国公共文化服务保障法》《广东省全民阅读促进条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_83cae6f57241_1 : Rule :=
  ⟨["保障公民的基本阅读权利", "提高公民的思想道德和科学文化素质", "培育和践行社会主义核心价值观", "传承中华优秀传统文化", "推动“书香揭阳”建设"], some "根据《中华人民共和国公共文化服务保障法》《广东省全民阅读促进条例》等法律、法规", some "结合本市实际"⟩
theorem rule_83cae6f57241_1 (e : Review) :
    linked check_83cae6f57241_1 e = true ↔ e.sameVersion = true ∧ check_83cae6f57241_1.goals ≠ [] ∧
      (∀ g ∈ check_83cae6f57241_1.goals, e.supported g = true) ∧
      (∀ s, check_83cae6f57241_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_83cae6f57241_1.background = some s → e.identified s = true) :=
  linked_iff check_83cae6f57241_1 e
set_option maxRecDepth 4096 in
example : tests check_83cae6f57241_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
