import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第一条（节选）　为了加强新疆黑蜂遗传资源的保护，规范新疆黑蜂遗传资源保护区的建设与管理，推动新疆黑蜂遗传资源的有序利用
立法目的中相邻的多项目标
-/
def check_08700f950505_1 : Rule :=
  ⟨["加强新疆黑蜂遗传资源的保护", "规范新疆黑蜂遗传资源保护区的建设与管理", "推动新疆黑蜂遗传资源的有序利用"], none, none⟩
theorem rule_08700f950505_1 (e : Review) :
    linked check_08700f950505_1 e = true ↔ e.sameVersion = true ∧ check_08700f950505_1.goals ≠ [] ∧
      (∀ g ∈ check_08700f950505_1.goals, e.supported g = true) ∧
      (∀ s, check_08700f950505_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_08700f950505_1.background = some s → e.identified s = true) :=
  linked_iff check_08700f950505_1 e
set_option maxRecDepth 4096 in
example : tests check_08700f950505_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第一条（节选）　为了保护和合理利用伊犁哈萨克自治州的渔业资源，维护生物多样性和生态平衡，促进渔业可持续发展
立法目的中相邻的多项目标
-/
def check_44a28eeead2a_1 : Rule :=
  ⟨["保护和合理利用伊犁哈萨克自治州的渔业资源", "维护生物多样性和生态平衡", "促进渔业可持续发展"], none, none⟩
theorem rule_44a28eeead2a_1 (e : Review) :
    linked check_44a28eeead2a_1 e = true ↔ e.sameVersion = true ∧ check_44a28eeead2a_1.goals ≠ [] ∧
      (∀ g ∈ check_44a28eeead2a_1.goals, e.supported g = true) ∧
      (∀ s, check_44a28eeead2a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_44a28eeead2a_1.background = some s → e.identified s = true) :=
  linked_iff check_44a28eeead2a_1 e
set_option maxRecDepth 4096 in
example : tests check_44a28eeead2a_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
