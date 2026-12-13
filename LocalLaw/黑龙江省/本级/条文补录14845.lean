import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十三条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
禁令中的两个并列分支
-/
def check_187968d4aeae_43 : Rule :=
  ⟨"公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。", .ban, "直接", "间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_187968d4aeae_43 (e : Evidence)
    (hs : e.scope check_187968d4aeae_43.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_187968d4aeae_43 e = .prohibitedAct ↔
      e.branch check_187968d4aeae_43.left = .yes ∨ e.branch check_187968d4aeae_43.right = .yes :=
  match_iff check_187968d4aeae_43 e hs hm ht
example : tests check_187968d4aeae_43 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第十六条（节选）　女职工围绝经期综合症症状严重、不能适应原劳动岗位的，经本人申请，用人单位应当适当减轻其劳动量或者安排其他适宜的劳动岗位。
义务中的两个备选分支
-/
def check_5fdd8cd342ff_16 : Rule :=
  ⟨"女职工围绝经期综合症症状严重、不能适应原劳动岗位的，经本人申请，用人单位应当适当减轻其劳动量或者安排其他适宜的劳动岗位。", .duty, "适当减轻其劳动量", "安排其他适宜的劳动岗位"⟩
theorem rule_5fdd8cd342ff_16 (e : Evidence)
    (hs : e.scope check_5fdd8cd342ff_16.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_5fdd8cd342ff_16 e = .dutyBranch ↔
      e.branch check_5fdd8cd342ff_16.left = .yes ∨ e.branch check_5fdd8cd342ff_16.right = .yes :=
  match_iff check_5fdd8cd342ff_16 e hs hm ht
example : tests check_5fdd8cd342ff_16 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
