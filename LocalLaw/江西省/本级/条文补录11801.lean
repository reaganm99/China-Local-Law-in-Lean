import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十条（节选）　审查要求、审查建议应当写明要求或者建议审查的规范性文件名称、审查的事项和理由。
义务中的两个备选分支
-/
def check_19dd859fe38f_10 : Rule :=
  ⟨"审查要求、审查建议应当写明要求或者建议审查的规范性文件名称、审查的事项和理由。", .duty, "写明要求", "建议审查的规范性文件名称、审查的事项和理由"⟩
theorem rule_19dd859fe38f_10 (e : Evidence)
    (hs : e.scope check_19dd859fe38f_10.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_19dd859fe38f_10 e = .dutyBranch ↔
      e.branch check_19dd859fe38f_10.left = .yes ∨ e.branch check_19dd859fe38f_10.right = .yes :=
  match_iff check_19dd859fe38f_10 e hs hm ht
example : tests check_19dd859fe38f_10 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二十条（节选）　禁止私设暗管或者采取其他规避监管的方式向湖泊排放水污染物。
禁令中的两个并列分支
-/
def check_9fd83f97aa05_20 : Rule :=
  ⟨"禁止私设暗管或者采取其他规避监管的方式向湖泊排放水污染物。", .ban, "私设暗管", "采取其他规避监管的方式向湖泊排放水污染物"⟩
theorem rule_9fd83f97aa05_20 (e : Evidence)
    (hs : e.scope check_9fd83f97aa05_20.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_9fd83f97aa05_20 e = .prohibitedAct ↔
      e.branch check_9fd83f97aa05_20.left = .yes ∨ e.branch check_9fd83f97aa05_20.right = .yes :=
  match_iff check_9fd83f97aa05_20 e hs hm ht
example : tests check_9fd83f97aa05_20 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
