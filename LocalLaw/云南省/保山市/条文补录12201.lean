import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第一条（节选）　为了加强对松山战役战场遗址的保护、管理和合理利用，弘扬抗战精神，进行爱国主义教育，根据《中华人民共和国文物保护法》等法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_43f55ebdc6cc_1 : Rule :=
  ⟨["加强对松山战役战场遗址的保护、管理和合理利用", "弘扬抗战精神", "进行爱国主义教育"], some "根据《中华人民共和国文物保护法》等法律、法规", some "结合实际"⟩
theorem rule_43f55ebdc6cc_1 (e : Review) :
    linked check_43f55ebdc6cc_1 e = true ↔ e.sameVersion = true ∧ check_43f55ebdc6cc_1.goals ≠ [] ∧
      (∀ g ∈ check_43f55ebdc6cc_1.goals, e.supported g = true) ∧
      (∀ s, check_43f55ebdc6cc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_43f55ebdc6cc_1.background = some s → e.identified s = true) :=
  linked_iff check_43f55ebdc6cc_1 e
set_option maxRecDepth 4096 in
example : tests check_43f55ebdc6cc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
