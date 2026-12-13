import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三十四条（节选）　历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落实行整体保护，保持固有的传统格局、历史风貌、空间尺度和环境要素，不得改变与其相互依存的自然景观和环境。
单项禁止记录核对
-/
def check_3fcc33cad437_34 : Rule :=
  ⟨"历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落实行整体保护，保持固有的传统格局、历史风貌、空间尺度和环境要素，", ["不得改变与其相互依存的自然景观和环境"]⟩
theorem rule_3fcc33cad437_34 (e : Evidence) :
    (review check_3fcc33cad437_34 e = .noneOccurred ↔
      check_3fcc33cad437_34.prohibitions ≠ [] ∧ e.scope check_3fcc33cad437_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3fcc33cad437_34.prohibitions, e.occurred s = .no) ∧
    (review check_3fcc33cad437_34 e = .prohibitedSeen ↔
      check_3fcc33cad437_34.prohibitions ≠ [] ∧ e.scope check_3fcc33cad437_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3fcc33cad437_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_3fcc33cad437_34 e
example : tests check_3fcc33cad437_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
