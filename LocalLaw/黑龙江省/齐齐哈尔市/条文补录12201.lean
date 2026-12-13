import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第一条（节选）　为加强城市供用热管理，规范供热采暖行为，维护热用户、供热单位和热源单位的合法权益，依据国家有关法律、法规和《黑龙江省城市供热条例》，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_8f69590cdc44_1 : Rule :=
  ⟨["加强城市供用热管理", "规范供热采暖行为", "维护热用户、供热单位和热源单位的合法权益"], some "依据国家有关法律、法规和《黑龙江省城市供热条例》", some "结合本市实际"⟩
theorem rule_8f69590cdc44_1 (e : Review) :
    linked check_8f69590cdc44_1 e = true ↔ e.sameVersion = true ∧ check_8f69590cdc44_1.goals ≠ [] ∧
      (∀ g ∈ check_8f69590cdc44_1.goals, e.supported g = true) ∧
      (∀ s, check_8f69590cdc44_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8f69590cdc44_1.background = some s → e.identified s = true) :=
  linked_iff check_8f69590cdc44_1 e
set_option maxRecDepth 4096 in
example : tests check_8f69590cdc44_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
