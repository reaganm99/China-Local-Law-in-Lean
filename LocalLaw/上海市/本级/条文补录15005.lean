import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第一条（节选）　为了保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，加强种业科学技术研究，激励育种创新，保护植物新品种权，维护种子生产经营者、使用者的合法权益，提高种子质量，推进现代种业高质量发展，保障粮食安全和种源安全，促进农业和林业的发展，根据《中华人民共和国种子法》等有关法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9e25e61ea8fc_1 : Rule :=
  ⟨["保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，加强种业科学技术研究，激励育种创新，保护植物新品种权，维护种子生产经营者、使用者的合法权益，提高种子质量，推进现代种业高质量发展，保障粮食安全和种源安全，促进农业和林业的发展"], some "根据《中华人民共和国种子法》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_9e25e61ea8fc_1 (e : Review) :
    linked check_9e25e61ea8fc_1 e = true ↔ e.sameVersion = true ∧ check_9e25e61ea8fc_1.goals ≠ [] ∧
      (∀ g ∈ check_9e25e61ea8fc_1.goals, e.supported g = true) ∧
      (∀ s, check_9e25e61ea8fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9e25e61ea8fc_1.background = some s → e.identified s = true) :=
  linked_iff check_9e25e61ea8fc_1 e
set_option maxRecDepth 4096 in
example : tests check_9e25e61ea8fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
