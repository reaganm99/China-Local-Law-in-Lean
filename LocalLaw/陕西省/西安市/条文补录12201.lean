import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第一条（节选）　为了服务保障会展活动，促进会展业高质量发展，推动“一带一路”国际会展名城建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e3e6db7db8c6_1 : Rule :=
  ⟨["服务保障会展活动", "促进会展业高质量发展", "推动“一带一路”国际会展名城建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_e3e6db7db8c6_1 (e : Review) :
    linked check_e3e6db7db8c6_1 e = true ↔ e.sameVersion = true ∧ check_e3e6db7db8c6_1.goals ≠ [] ∧
      (∀ g ∈ check_e3e6db7db8c6_1.goals, e.supported g = true) ∧
      (∀ s, check_e3e6db7db8c6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e3e6db7db8c6_1.background = some s → e.identified s = true) :=
  linked_iff check_e3e6db7db8c6_1 e
set_option maxRecDepth 4096 in
example : tests check_e3e6db7db8c6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第一条（节选）　为了有效地控制人口增长，促进人口与经济社会的协调发展，加强流动人口计划生育管理和服务工作，维护流动人口的合法权益，根据《中华人民共和国人口与计划生育法》、国务院《流动人口计划生育工作管理办法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4c967de3368c_1 : Rule :=
  ⟨["有效地控制人口增长", "促进人口与经济社会的协调发展", "加强流动人口计划生育管理和服务工作", "维护流动人口的合法权益"], some "根据《中华人民共和国人口与计划生育法》、国务院《流动人口计划生育工作管理办法》和有关法律、法规", some "结合本市实际"⟩
theorem rule_4c967de3368c_1 (e : Review) :
    linked check_4c967de3368c_1 e = true ↔ e.sameVersion = true ∧ check_4c967de3368c_1.goals ≠ [] ∧
      (∀ g ∈ check_4c967de3368c_1.goals, e.supported g = true) ∧
      (∀ s, check_4c967de3368c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4c967de3368c_1.background = some s → e.identified s = true) :=
  linked_iff check_4c967de3368c_1 e
set_option maxRecDepth 4096 in
example : tests check_4c967de3368c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第一条（节选）　为加强蔬菜基地管理，稳定菜田面积，促进蔬菜生产，保障蔬菜供应，根据《中华人民共和国土地管理法》、国务院《基本农田保护条例》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3b62a3db8c7f_1 : Rule :=
  ⟨["加强蔬菜基地管理", "稳定菜田面积", "促进蔬菜生产", "保障蔬菜供应"], some "根据《中华人民共和国土地管理法》、国务院《基本农田保护条例》等有关法律法规的规定", some "结合本市实际"⟩
theorem rule_3b62a3db8c7f_1 (e : Review) :
    linked check_3b62a3db8c7f_1 e = true ↔ e.sameVersion = true ∧ check_3b62a3db8c7f_1.goals ≠ [] ∧
      (∀ g ∈ check_3b62a3db8c7f_1.goals, e.supported g = true) ∧
      (∀ s, check_3b62a3db8c7f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3b62a3db8c7f_1.background = some s → e.identified s = true) :=
  linked_iff check_3b62a3db8c7f_1 e
set_option maxRecDepth 4096 in
example : tests check_3b62a3db8c7f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
