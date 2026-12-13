import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第一条（节选）　为了加强农村住房建设管理，规范宅基地使用，保障农村村民合法权益，改善农村人居环境，提升乡村风貌，建设美丽乡村，根据《中华人民共和国土地管理法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b7005fb61a04_1 : Rule :=
  ⟨["加强农村住房建设管理", "规范宅基地使用", "保障农村村民合法权益", "改善农村人居环境", "提升乡村风貌", "建设美丽乡村"], some "根据《中华人民共和国土地管理法》和有关法律、法规", some "结合本市实际"⟩
theorem rule_b7005fb61a04_1 (e : Review) :
    linked check_b7005fb61a04_1 e = true ↔ e.sameVersion = true ∧ check_b7005fb61a04_1.goals ≠ [] ∧
      (∀ g ∈ check_b7005fb61a04_1.goals, e.supported g = true) ∧
      (∀ s, check_b7005fb61a04_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b7005fb61a04_1.background = some s → e.identified s = true) :=
  linked_iff check_b7005fb61a04_1 e
set_option maxRecDepth 4096 in
example : tests check_b7005fb61a04_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
