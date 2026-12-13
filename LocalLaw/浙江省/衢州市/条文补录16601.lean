import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第一条（节选）　为了加强烟花爆竹经营、燃放等相关活动的管理，防治环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国生态环境法典》、《烟花爆竹安全管理条例》和有关法律法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_b17fc38c2c0d_1 : Rule :=
  ⟨["加强烟花爆竹经营、燃放等相关活动的管理，防治环境污染，保障公共安全和人身、财产安全"], some "根据《中华人民共和国生态环境法典》、《烟花爆竹安全管理条例》和有关法律法规", some "结合本市实际"⟩
theorem rule_b17fc38c2c0d_1 (e : Review) :
    linked check_b17fc38c2c0d_1 e = true ↔ e.sameVersion = true ∧ check_b17fc38c2c0d_1.goals ≠ [] ∧
      (∀ g ∈ check_b17fc38c2c0d_1.goals, e.supported g = true) ∧
      (∀ s, check_b17fc38c2c0d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b17fc38c2c0d_1.background = some s → e.identified s = true) :=
  linked_iff check_b17fc38c2c0d_1 e
set_option maxRecDepth 4096 in
example : tests check_b17fc38c2c0d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
