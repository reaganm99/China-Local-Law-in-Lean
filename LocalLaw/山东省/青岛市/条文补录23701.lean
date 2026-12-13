import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第一条（节选）　为了加强城市公有房产的管理，保护所有权单位和使用人的合法权益，适应社会主义现代化建设和人民生活的需要
立法目的中相邻的多项目标
-/
def check_4b8f453a6c21_1 : Rule :=
  ⟨["加强城市公有房产的管理", "保护所有权单位和使用人的合法权益", "适应社会主义现代化建设和人民生活的需要"], none, none⟩
theorem rule_4b8f453a6c21_1 (e : Review) :
    linked check_4b8f453a6c21_1 e = true ↔ e.sameVersion = true ∧ check_4b8f453a6c21_1.goals ≠ [] ∧
      (∀ g ∈ check_4b8f453a6c21_1.goals, e.supported g = true) ∧
      (∀ s, check_4b8f453a6c21_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4b8f453a6c21_1.background = some s → e.identified s = true) :=
  linked_iff check_4b8f453a6c21_1 e
set_option maxRecDepth 4096 in
example : tests check_4b8f453a6c21_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
