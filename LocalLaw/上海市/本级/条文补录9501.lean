import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第九条（节选）　由用人单位提供的合同文本，应当遵循公平原则，不得损害劳动者的合法权益。
对应履行行为与禁止行为
-/
def check_0c5515efa38c_9 : Rule :=
  ⟨"由用人单位提供的合同文本，", "遵循公平原则", "损害劳动者的合法权益"⟩
theorem rule_0c5515efa38c_9 (e : Evidence) :
    (review check_0c5515efa38c_9 e = .bothMet ↔
      e.scope check_0c5515efa38c_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0c5515efa38c_9.required = .yes ∧ e.occurred check_0c5515efa38c_9.forbidden = .no) ∧
    (review check_0c5515efa38c_9 e = .bothFailed ↔
      e.scope check_0c5515efa38c_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0c5515efa38c_9.required = .no ∧ e.occurred check_0c5515efa38c_9.forbidden = .yes) :=
  outcomes check_0c5515efa38c_9 e
example : tests check_0c5515efa38c_9 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十二条（节选）　历史文化名镇应当整体保护，保持传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_7bb476508a3b_12 : Rule :=
  ⟨"历史文化名镇", "整体保护，保持传统格局、历史风貌和空间尺度", "改变与其相互依存的自然景观和环境"⟩
theorem rule_7bb476508a3b_12 (e : Evidence) :
    (review check_7bb476508a3b_12 e = .bothMet ↔
      e.scope check_7bb476508a3b_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7bb476508a3b_12.required = .yes ∧ e.occurred check_7bb476508a3b_12.forbidden = .no) ∧
    (review check_7bb476508a3b_12 e = .bothFailed ↔
      e.scope check_7bb476508a3b_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7bb476508a3b_12.required = .no ∧ e.occurred check_7bb476508a3b_12.forbidden = .yes) :=
  outcomes check_7bb476508a3b_12 e
example : tests check_7bb476508a3b_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十九条（节选）　工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时，有关单位应当予以协助，如实说明情况，提供有关资料，不得阻挠或者拒绝调查。
对应履行行为与禁止行为
-/
def check_104aa92e6ec7_29 : Rule :=
  ⟨"工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时，有关单位", "予以协助，如实说明情况，提供有关资料", "阻挠或者拒绝调查"⟩
theorem rule_104aa92e6ec7_29 (e : Evidence) :
    (review check_104aa92e6ec7_29 e = .bothMet ↔
      e.scope check_104aa92e6ec7_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_104aa92e6ec7_29.required = .yes ∧ e.occurred check_104aa92e6ec7_29.forbidden = .no) ∧
    (review check_104aa92e6ec7_29 e = .bothFailed ↔
      e.scope check_104aa92e6ec7_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_104aa92e6ec7_29.required = .no ∧ e.occurred check_104aa92e6ec7_29.forbidden = .yes) :=
  outcomes check_104aa92e6ec7_29 e
example : tests check_104aa92e6ec7_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十五条（节选）　对非物质文化遗产的利用，应当以尊重其原真性、文化内涵及自然演变进程为原则，保持其原有的文化生态和文化风貌，不得歪曲、贬损、滥用。
对应履行行为与禁止行为
-/
def check_866ab8169fa6_25 : Rule :=
  ⟨"对非物质文化遗产的利用，", "以尊重其原真性、文化内涵及自然演变进程为原则，保持其原有的文化生态和文化风貌", "歪曲、贬损、滥用"⟩
theorem rule_866ab8169fa6_25 (e : Evidence) :
    (review check_866ab8169fa6_25 e = .bothMet ↔
      e.scope check_866ab8169fa6_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_866ab8169fa6_25.required = .yes ∧ e.occurred check_866ab8169fa6_25.forbidden = .no) ∧
    (review check_866ab8169fa6_25 e = .bothFailed ↔
      e.scope check_866ab8169fa6_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_866ab8169fa6_25.required = .no ∧ e.occurred check_866ab8169fa6_25.forbidden = .yes) :=
  outcomes check_866ab8169fa6_25 e
example : tests check_866ab8169fa6_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
