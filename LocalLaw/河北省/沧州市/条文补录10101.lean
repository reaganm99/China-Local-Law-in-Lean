import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第二十四条（节选）　电梯制造、经营、使用、维护保养单位不得通过更改软件程序、设定密码等方式设置技术障碍，影响电梯正常运行。
单项禁止记录核对
-/
def check_729e86370a9c_24 : Rule :=
  ⟨"电梯制造、经营、使用、维护保养单位", ["不得通过更改软件程序、设定密码等方式设置技术障碍，影响电梯正常运行"]⟩
theorem rule_729e86370a9c_24 (e : Evidence) :
    (review check_729e86370a9c_24 e = .noneOccurred ↔
      check_729e86370a9c_24.prohibitions ≠ [] ∧ e.scope check_729e86370a9c_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_729e86370a9c_24.prohibitions, e.occurred s = .no) ∧
    (review check_729e86370a9c_24 e = .prohibitedSeen ↔
      check_729e86370a9c_24.prohibitions ≠ [] ∧ e.scope check_729e86370a9c_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_729e86370a9c_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_729e86370a9c_24 e
example : tests check_729e86370a9c_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
