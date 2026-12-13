import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第一条（节选）　为了保护和合理利用农作物种质资源，提高农作物种子质量，规范品种选育，加强种业科学技术研究，鼓励育种创新，维护种子生产经营者、使用者的合法权益，发展现代农作物种业，保障粮食安全，根据《中华人民共和国种子法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9b896986ddf7_1 : Rule :=
  ⟨["保护和合理利用农作物种质资源，提高农作物种子质量，规范品种选育，加强种业科学技术研究，鼓励育种创新，维护种子生产经营者、使用者的合法权益，发展现代农作物种业，保障粮食安全"], some "根据《中华人民共和国种子法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_9b896986ddf7_1 (e : Review) :
    linked check_9b896986ddf7_1 e = true ↔ e.sameVersion = true ∧ check_9b896986ddf7_1.goals ≠ [] ∧
      (∀ g ∈ check_9b896986ddf7_1.goals, e.supported g = true) ∧
      (∀ s, check_9b896986ddf7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9b896986ddf7_1.background = some s → e.identified s = true) :=
  linked_iff check_9b896986ddf7_1 e
set_option maxRecDepth 4096 in
example : tests check_9b896986ddf7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第一条（节选）　为了规范涉及国家安全事项建设项目管理工作，维护国家安全，根据《中华人民共和国国家安全法》、《中华人民共和国反间谍法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7d93b769f2d4_1 : Rule :=
  ⟨["规范涉及国家安全事项建设项目管理工作，维护国家安全"], some "根据《中华人民共和国国家安全法》、《中华人民共和国反间谍法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_7d93b769f2d4_1 (e : Review) :
    linked check_7d93b769f2d4_1 e = true ↔ e.sameVersion = true ∧ check_7d93b769f2d4_1.goals ≠ [] ∧
      (∀ g ∈ check_7d93b769f2d4_1.goals, e.supported g = true) ∧
      (∀ s, check_7d93b769f2d4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d93b769f2d4_1.background = some s → e.identified s = true) :=
  linked_iff check_7d93b769f2d4_1 e
set_option maxRecDepth 4096 in
example : tests check_7d93b769f2d4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
