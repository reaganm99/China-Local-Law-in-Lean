import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第一条（节选）　为了加强城市园林绿化建设和管理，改善和保护生态环境，增进人民身心健康，建设美丽宜居的现代化城市，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和《四川省城市园林绿化条例》等有关法律、法规，结合广元市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_861956b7227f_1 : Rule :=
  ⟨["加强城市园林绿化建设和管理", "改善和保护生态环境", "增进人民身心健康", "建设美丽宜居的现代化城市"], some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和《四川省城市园林绿化条例》等有关法律、法规", some "结合广元市实际"⟩
theorem rule_861956b7227f_1 (e : Review) :
    linked check_861956b7227f_1 e = true ↔ e.sameVersion = true ∧ check_861956b7227f_1.goals ≠ [] ∧
      (∀ g ∈ check_861956b7227f_1.goals, e.supported g = true) ∧
      (∀ s, check_861956b7227f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_861956b7227f_1.background = some s → e.identified s = true) :=
  linked_iff check_861956b7227f_1 e
set_option maxRecDepth 4096 in
example : tests check_861956b7227f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
