import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十八条（节选）　公民参加人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
禁令中的两个并列分支
-/
def check_1e09e07284c3_38 : Rule :=
  ⟨"公民参加人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。", .ban, "直接", "间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_1e09e07284c3_38 (e : Evidence)
    (hs : e.scope check_1e09e07284c3_38.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_1e09e07284c3_38 e = .prohibitedAct ↔
      e.branch check_1e09e07284c3_38.left = .yes ∨ e.branch check_1e09e07284c3_38.right = .yes :=
  match_iff check_1e09e07284c3_38 e hs hm ht
example : tests check_1e09e07284c3_38 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二十七条（节选）　禁止在海底光缆保护区内采砂、钻探、打桩、抛锚、拖锚、底拖捕捞或者进行其他可能危及海底光缆安全的作业。
禁令中的两个并列分支
-/
def check_4df7a8190f50_27 : Rule :=
  ⟨"禁止在海底光缆保护区内采砂、钻探、打桩、抛锚、拖锚、底拖捕捞或者进行其他可能危及海底光缆安全的作业。", .ban, "在海底光缆保护区内采砂、钻探、打桩、抛锚、拖锚、底拖捕捞", "进行其他可能危及海底光缆安全的作业"⟩
theorem rule_4df7a8190f50_27 (e : Evidence)
    (hs : e.scope check_4df7a8190f50_27.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_4df7a8190f50_27 e = .prohibitedAct ↔
      e.branch check_4df7a8190f50_27.left = .yes ∨ e.branch check_4df7a8190f50_27.right = .yes :=
  match_iff check_4df7a8190f50_27 e hs hm ht
example : tests check_4df7a8190f50_27 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
