import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第一条（节选）　为了规范医疗卫生设施的规划和建设，促进城乡医疗卫生资源优化配置与有效利用，推动医疗卫生事业发展，满足人民群众医疗卫生服务需求，根据有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4aac768808f1_1 : Rule :=
  ⟨["规范医疗卫生设施的规划和建设，促进城乡医疗卫生资源优化配置与有效利用，推动医疗卫生事业发展，满足人民群众医疗卫生服务需求"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_4aac768808f1_1 (e : Review) :
    linked check_4aac768808f1_1 e = true ↔ e.sameVersion = true ∧ check_4aac768808f1_1.goals ≠ [] ∧
      (∀ g ∈ check_4aac768808f1_1.goals, e.supported g = true) ∧
      (∀ s, check_4aac768808f1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4aac768808f1_1.background = some s → e.identified s = true) :=
  linked_iff check_4aac768808f1_1 e
set_option maxRecDepth 4096 in
example : tests check_4aac768808f1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第一条（节选）　为了预防和妥善处理医疗纠纷，保护医患双方的合法权益，维护医疗秩序，保障医疗安全，根据《中华人民共和国民法典》、《医疗纠纷预防和处理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f52d7f10f5c5_1 : Rule :=
  ⟨["预防和妥善处理医疗纠纷，保护医患双方的合法权益，维护医疗秩序，保障医疗安全"], some "根据《中华人民共和国民法典》、《医疗纠纷预防和处理条例》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_f52d7f10f5c5_1 (e : Review) :
    linked check_f52d7f10f5c5_1 e = true ↔ e.sameVersion = true ∧ check_f52d7f10f5c5_1.goals ≠ [] ∧
      (∀ g ∈ check_f52d7f10f5c5_1.goals, e.supported g = true) ∧
      (∀ s, check_f52d7f10f5c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f52d7f10f5c5_1.background = some s → e.identified s = true) :=
  linked_iff check_f52d7f10f5c5_1 e
set_option maxRecDepth 4096 in
example : tests check_f52d7f10f5c5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第一条（节选）　为了防御气象灾害，避免、减轻气象灾害造成的损失，保障人民生命和财产安全，根据《中华人民共和国气象法》、《气象灾害防御条例》，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d349e684a890_1 : Rule :=
  ⟨["防御气象灾害，避免、减轻气象灾害造成的损失，保障人民生命和财产安全"], some "根据《中华人民共和国气象法》、《气象灾害防御条例》", some "结合本市实际"⟩
theorem rule_d349e684a890_1 (e : Review) :
    linked check_d349e684a890_1 e = true ↔ e.sameVersion = true ∧ check_d349e684a890_1.goals ≠ [] ∧
      (∀ g ∈ check_d349e684a890_1.goals, e.supported g = true) ∧
      (∀ s, check_d349e684a890_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d349e684a890_1.background = some s → e.identified s = true) :=
  linked_iff check_d349e684a890_1 e
set_option maxRecDepth 4096 in
example : tests check_d349e684a890_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
