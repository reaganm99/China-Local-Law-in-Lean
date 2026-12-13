import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第一条（节选）　为了保护和合理利用农作物种质资源，规范农作物品种选育、种子生产经营和管理行为，加强种业科学技术研究，鼓励育种创新，保护植物新品种权，维护农作物种子生产经营者、使用者的合法权益，提高农作物种子质量，推动种业振兴，保障种源安全、粮食安全和生态安全，促进现代化大农业发展，根据《中华人民共和国种子法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_77ac511e913e_1 : Rule :=
  ⟨["保护和合理利用农作物种质资源，规范农作物品种选育、种子生产经营和管理行为，加强种业科学技术研究，鼓励育种创新，保护植物新品种权，维护农作物种子生产经营者、使用者的合法权益，提高农作物种子质量，推动种业振兴，保障种源安全、粮食安全和生态安全，促进现代化大农业发展"], some "根据《中华人民共和国种子法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_77ac511e913e_1 (e : Review) :
    linked check_77ac511e913e_1 e = true ↔ e.sameVersion = true ∧ check_77ac511e913e_1.goals ≠ [] ∧
      (∀ g ∈ check_77ac511e913e_1.goals, e.supported g = true) ∧
      (∀ s, check_77ac511e913e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77ac511e913e_1.background = some s → e.identified s = true) :=
  linked_iff check_77ac511e913e_1 e
set_option maxRecDepth 4096 in
example : tests check_77ac511e913e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
