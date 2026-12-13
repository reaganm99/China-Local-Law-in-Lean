import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第一条（节选）　为了加强和规范城市市容和环境卫生管理，创建文明、整洁、美丽、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3e99cd823179_1 : Rule :=
  ⟨["加强和规范城市市容和环境卫生管理", "创建文明、整洁、美丽、宜居的城市环境"], some "根据国务院《城市市容和环境卫生管理条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_3e99cd823179_1 (e : Review) :
    linked check_3e99cd823179_1 e = true ↔ e.sameVersion = true ∧ check_3e99cd823179_1.goals ≠ [] ∧
      (∀ g ∈ check_3e99cd823179_1.goals, e.supported g = true) ∧
      (∀ s, check_3e99cd823179_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3e99cd823179_1.background = some s → e.identified s = true) :=
  linked_iff check_3e99cd823179_1 e
set_option maxRecDepth 4096 in
example : tests check_3e99cd823179_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，建设绿色宜居城市，增进人民身心健康，根据国务院《城市绿化条例》及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2aa627e0ad32_1 : Rule :=
  ⟨["促进城市绿化事业发展", "保护和改善生态环境", "建设绿色宜居城市", "增进人民身心健康"], some "根据国务院《城市绿化条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_2aa627e0ad32_1 (e : Review) :
    linked check_2aa627e0ad32_1 e = true ↔ e.sameVersion = true ∧ check_2aa627e0ad32_1.goals ≠ [] ∧
      (∀ g ∈ check_2aa627e0ad32_1.goals, e.supported g = true) ∧
      (∀ s, check_2aa627e0ad32_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2aa627e0ad32_1.background = some s → e.identified s = true) :=
  linked_iff check_2aa627e0ad32_1 e
set_option maxRecDepth 4096 in
example : tests check_2aa627e0ad32_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
