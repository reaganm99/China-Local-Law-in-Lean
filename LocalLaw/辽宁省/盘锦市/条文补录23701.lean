import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第一条（节选）　为了进一步规范物业管理活动，维护物业管理各方合法权益，营造和谐有序的生活和工作环境
立法目的中相邻的多项目标
-/
def check_7ec2117abf3f_1 : Rule :=
  ⟨["进一步规范物业管理活动", "维护物业管理各方合法权益", "营造和谐有序的生活和工作环境"], none, none⟩
theorem rule_7ec2117abf3f_1 (e : Review) :
    linked check_7ec2117abf3f_1 e = true ↔ e.sameVersion = true ∧ check_7ec2117abf3f_1.goals ≠ [] ∧
      (∀ g ∈ check_7ec2117abf3f_1.goals, e.supported g = true) ∧
      (∀ s, check_7ec2117abf3f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7ec2117abf3f_1.background = some s → e.identified s = true) :=
  linked_iff check_7ec2117abf3f_1 e
set_option maxRecDepth 4096 in
example : tests check_7ec2117abf3f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
