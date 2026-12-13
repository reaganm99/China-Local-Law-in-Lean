import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木品种选育、种子生产经营使用和管理行为，加强林木种业科学技术研究，鼓励育种创新，保护植物新品种权，维护林木品种选育者和林木种子生产者、经营者、使用者的合法权益，提高林木种子质量，促进林业发展，根据《中华人民共和国种子法》等有关法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_87c33af3c91a_1 : Rule :=
  ⟨["保护和合理利用林木种质资源，规范林木品种选育、种子生产经营使用和管理行为，加强林木种业科学技术研究，鼓励育种创新，保护植物新品种权，维护林木品种选育者和林木种子生产者、经营者、使用者的合法权益，提高林木种子质量，促进林业发展"], some "根据《中华人民共和国种子法》等有关法律、行政法规", some "结合四川省实际"⟩
theorem rule_87c33af3c91a_1 (e : Review) :
    linked check_87c33af3c91a_1 e = true ↔ e.sameVersion = true ∧ check_87c33af3c91a_1.goals ≠ [] ∧
      (∀ g ∈ check_87c33af3c91a_1.goals, e.supported g = true) ∧
      (∀ s, check_87c33af3c91a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_87c33af3c91a_1.background = some s → e.identified s = true) :=
  linked_iff check_87c33af3c91a_1 e
set_option maxRecDepth 4096 in
example : tests check_87c33af3c91a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第一条（节选）　为了规范涉及国家安全事项的建设项目管理工作，维护国家安全，根据《中华人民共和国国家安全法》、《中华人民共和国反间谍法》等法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_728a3ac85c09_1 : Rule :=
  ⟨["规范涉及国家安全事项的建设项目管理工作，维护国家安全"], some "根据《中华人民共和国国家安全法》、《中华人民共和国反间谍法》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_728a3ac85c09_1 (e : Review) :
    linked check_728a3ac85c09_1 e = true ↔ e.sameVersion = true ∧ check_728a3ac85c09_1.goals ≠ [] ∧
      (∀ g ∈ check_728a3ac85c09_1.goals, e.supported g = true) ∧
      (∀ s, check_728a3ac85c09_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_728a3ac85c09_1.background = some s → e.identified s = true) :=
  linked_iff check_728a3ac85c09_1 e
set_option maxRecDepth 4096 in
example : tests check_728a3ac85c09_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
