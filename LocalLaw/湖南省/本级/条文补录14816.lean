import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第一条（节选）　为保障经济困难和其他符合法定条件的公民获得必要的法律服务，促进和规范法律援助工作，根据国务院《法律援助条例》和其他法律、行政法规的有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_750fb3fb3356_1 : Rule :=
  ⟨["保障经济困难和其他符合法定条件的公民获得必要的法律服务", "促进和规范法律援助工作"], some "根据国务院《法律援助条例》和其他法律、行政法规的有关规定", some "结合本省实际"⟩
theorem rule_750fb3fb3356_1 (e : Review) :
    linked check_750fb3fb3356_1 e = true ↔ e.sameVersion = true ∧ check_750fb3fb3356_1.goals ≠ [] ∧
      (∀ g ∈ check_750fb3fb3356_1.goals, e.supported g = true) ∧
      (∀ s, check_750fb3fb3356_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_750fb3fb3356_1.background = some s → e.identified s = true) :=
  linked_iff check_750fb3fb3356_1 e
set_option maxRecDepth 4096 in
example : tests check_750fb3fb3356_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
