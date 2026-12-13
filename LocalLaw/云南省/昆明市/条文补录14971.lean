import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第一条（节选）　为了规范和加强特种行业和公共场所的治安管理，维护社会治安秩序，保障公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》《娱乐场所管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d2131391aadc_1 : Rule :=
  ⟨["规范和加强特种行业和公共场所的治安管理，维护社会治安秩序，保障公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》《娱乐场所管理条例》和其他有关法律、法规", some "结合本市实际"⟩
theorem rule_d2131391aadc_1 (e : Review) :
    linked check_d2131391aadc_1 e = true ↔ e.sameVersion = true ∧ check_d2131391aadc_1.goals ≠ [] ∧
      (∀ g ∈ check_d2131391aadc_1.goals, e.supported g = true) ∧
      (∀ s, check_d2131391aadc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d2131391aadc_1.background = some s → e.identified s = true) :=
  linked_iff check_d2131391aadc_1 e
set_option maxRecDepth 4096 in
example : tests check_d2131391aadc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第一条（节选）　为了规范社会医疗保险关系，维护公民参加社会医疗保险和享受社会医疗保险待遇的合法权益，完善社会医疗保险制度，促进社会医疗保险事业健康发展，根据《中华人民共和国社会保险法》《医疗保障基金使用监督管理条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b32455d340b4_1 : Rule :=
  ⟨["规范社会医疗保险关系，维护公民参加社会医疗保险和享受社会医疗保险待遇的合法权益，完善社会医疗保险制度，促进社会医疗保险事业健康发展"], some "根据《中华人民共和国社会保险法》《医疗保障基金使用监督管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_b32455d340b4_1 (e : Review) :
    linked check_b32455d340b4_1 e = true ↔ e.sameVersion = true ∧ check_b32455d340b4_1.goals ≠ [] ∧
      (∀ g ∈ check_b32455d340b4_1.goals, e.supported g = true) ∧
      (∀ s, check_b32455d340b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b32455d340b4_1.background = some s → e.identified s = true) :=
  linked_iff check_b32455d340b4_1 e
set_option maxRecDepth 4096 in
example : tests check_b32455d340b4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
