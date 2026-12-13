import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第一条（节选）　为了保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，加强种业科学技术研究，鼓励育种创新，保护植物新品种权，维护种子使用者、生产经营者的合法权益，提高种子质量，发展现代种业，保障粮食安全，促进农业绿色高质量可持续发展，根据《中华人民共和国种子法》和国家有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f5708e579131_1 : Rule :=
  ⟨["保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，加强种业科学技术研究，鼓励育种创新，保护植物新品种权，维护种子使用者、生产经营者的合法权益，提高种子质量，发展现代种业，保障粮食安全，促进农业绿色高质量可持续发展"], some "根据《中华人民共和国种子法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_f5708e579131_1 (e : Review) :
    linked check_f5708e579131_1 e = true ↔ e.sameVersion = true ∧ check_f5708e579131_1.goals ≠ [] ∧
      (∀ g ∈ check_f5708e579131_1.goals, e.supported g = true) ∧
      (∀ s, check_f5708e579131_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f5708e579131_1.background = some s → e.identified s = true) :=
  linked_iff check_f5708e579131_1 e
set_option maxRecDepth 4096 in
example : tests check_f5708e579131_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
