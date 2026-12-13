import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第一条（节选）　为加强城市环境卫生管理，保持城市清洁，根据国务院《城市市容和环境卫生管理条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_06e405dce61d_1 : Rule :=
  ⟨["加强城市环境卫生管理", "保持城市清洁"], some "根据国务院《城市市容和环境卫生管理条例》", some "结合本市实际"⟩
theorem rule_06e405dce61d_1 (e : Review) :
    linked check_06e405dce61d_1 e = true ↔ e.sameVersion = true ∧ check_06e405dce61d_1.goals ≠ [] ∧
      (∀ g ∈ check_06e405dce61d_1.goals, e.supported g = true) ∧
      (∀ s, check_06e405dce61d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06e405dce61d_1.background = some s → e.identified s = true) :=
  linked_iff check_06e405dce61d_1 e
set_option maxRecDepth 4096 in
example : tests check_06e405dce61d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第一条（节选）　为加强城市绿化建设和管理，美化城市环境，根据国务院《城市绿化条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f6ee7d367eff_1 : Rule :=
  ⟨["加强城市绿化建设和管理", "美化城市环境"], some "根据国务院《城市绿化条例》", some "结合本市实际"⟩
theorem rule_f6ee7d367eff_1 (e : Review) :
    linked check_f6ee7d367eff_1 e = true ↔ e.sameVersion = true ∧ check_f6ee7d367eff_1.goals ≠ [] ∧
      (∀ g ∈ check_f6ee7d367eff_1.goals, e.supported g = true) ∧
      (∀ s, check_f6ee7d367eff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f6ee7d367eff_1.background = some s → e.identified s = true) :=
  linked_iff check_f6ee7d367eff_1 e
set_option maxRecDepth 4096 in
example : tests check_f6ee7d367eff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
