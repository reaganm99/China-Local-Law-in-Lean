import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第一条（节选）　为加强政府投资项目管理，规范政府投资项目的决策、实施和监督，提高政府投资效益，根据有关法律、法规规定，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e6eb2030c465_1 : Rule :=
  ⟨["加强政府投资项目管理", "规范政府投资项目的决策、实施和监督", "提高政府投资效益"], some "根据有关法律、法规规定", some "结合本市实际情况"⟩
theorem rule_e6eb2030c465_1 (e : Review) :
    linked check_e6eb2030c465_1 e = true ↔ e.sameVersion = true ∧ check_e6eb2030c465_1.goals ≠ [] ∧
      (∀ g ∈ check_e6eb2030c465_1.goals, e.supported g = true) ∧
      (∀ s, check_e6eb2030c465_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6eb2030c465_1.background = some s → e.identified s = true) :=
  linked_iff check_e6eb2030c465_1 e
set_option maxRecDepth 4096 in
example : tests check_e6eb2030c465_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
