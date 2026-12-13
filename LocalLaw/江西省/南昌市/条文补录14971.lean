import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第一条（节选）　为维护娱乐场所治安秩序，营造文明娱乐环境，维护娱乐场所经营单位、消费者和从业人员合法权益，保障公共安全，根据《中华人民共和国治安管理处罚法》、国务院《娱乐场所管理条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5a1376be7a81_1 : Rule :=
  ⟨["维护娱乐场所治安秩序，营造文明娱乐环境，维护娱乐场所经营单位、消费者和从业人员合法权益，保障公共安全"], some "根据《中华人民共和国治安管理处罚法》、国务院《娱乐场所管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_5a1376be7a81_1 (e : Review) :
    linked check_5a1376be7a81_1 e = true ↔ e.sameVersion = true ∧ check_5a1376be7a81_1.goals ≠ [] ∧
      (∀ g ∈ check_5a1376be7a81_1.goals, e.supported g = true) ∧
      (∀ s, check_5a1376be7a81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5a1376be7a81_1.background = some s → e.identified s = true) :=
  linked_iff check_5a1376be7a81_1 e
set_option maxRecDepth 4096 in
example : tests check_5a1376be7a81_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第一条（节选）　为了加强安全生产监督管理，防止和减少生产安全事故，保障人民生命和财产安全，促进经济和社会发展，根据《中华人民共和国安全生产法》和其他有关法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4731334622b0_1 : Rule :=
  ⟨["加强安全生产监督管理，防止和减少生产安全事故，保障人民生命和财产安全，促进经济和社会发展"], some "根据《中华人民共和国安全生产法》和其他有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_4731334622b0_1 (e : Review) :
    linked check_4731334622b0_1 e = true ↔ e.sameVersion = true ∧ check_4731334622b0_1.goals ≠ [] ∧
      (∀ g ∈ check_4731334622b0_1.goals, e.supported g = true) ∧
      (∀ s, check_4731334622b0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4731334622b0_1.background = some s → e.identified s = true) :=
  linked_iff check_4731334622b0_1 e
set_option maxRecDepth 4096 in
example : tests check_4731334622b0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
