import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十三条（节选）　县级以上地方各级人大常委会每年应当选择部分综合性强、涉及面广、处理难度大或者问题反映比较集中的代表建议、批评和意见作为重点处理。
义务中的两个备选分支
-/
def check_e934690c6559_23 : Rule :=
  ⟨"县级以上地方各级人大常委会每年应当选择部分综合性强、涉及面广、处理难度大或者问题反映比较集中的代表建议、批评和意见作为重点处理。", .duty, "选择部分综合性强、涉及面广、处理难度大", "问题反映比较集中的代表建议、批评和意见作为重点处理"⟩
theorem rule_e934690c6559_23 (e : Evidence)
    (hs : e.scope check_e934690c6559_23.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_e934690c6559_23 e = .dutyBranch ↔
      e.branch check_e934690c6559_23.left = .yes ∨ e.branch check_e934690c6559_23.right = .yes :=
  match_iff check_e934690c6559_23 e hs hm ht
example : tests check_e934690c6559_23 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十五条（节选）　出境定居的离休、退休、退职的归侨、侨眷职工，其离休金、退休金、退职金和各项补贴与原所在单位离休、退休、退职职工同等待遇，并可以兑换成外币携带或者汇出境外。
可选行为中的两个分支
-/
def check_e50a3e8d0d6a_25 : Rule :=
  ⟨"出境定居的离休、退休、退职的归侨、侨眷职工，其离休金、退休金、退职金和各项补贴与原所在单位离休、退休、退职职工同等待遇，并可以兑换成外币携带或者汇出境外。", .option, "兑换成外币携带", "汇出境外"⟩
theorem rule_e50a3e8d0d6a_25 (e : Evidence)
    (hs : e.scope check_e50a3e8d0d6a_25.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_e50a3e8d0d6a_25 e = .optionUsed ↔
      e.branch check_e50a3e8d0d6a_25.left = .yes ∨ e.branch check_e50a3e8d0d6a_25.right = .yes :=
  match_iff check_e50a3e8d0d6a_25 e hs hm ht
example : tests check_e50a3e8d0d6a_25 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十四条（节选）　禁止损毁、涂改、遮挡或者擅自拆除、移动保护区界线标志、保护设施。
禁令中的两个并列分支
-/
def check_073a43434952_24 : Rule :=
  ⟨"禁止损毁、涂改、遮挡或者擅自拆除、移动保护区界线标志、保护设施。", .ban, "损毁、涂改、遮挡", "擅自拆除、移动保护区界线标志、保护设施"⟩
theorem rule_073a43434952_24 (e : Evidence)
    (hs : e.scope check_073a43434952_24.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_073a43434952_24 e = .prohibitedAct ↔
      e.branch check_073a43434952_24.left = .yes ∨ e.branch check_073a43434952_24.right = .yes :=
  match_iff check_073a43434952_24 e hs hm ht
example : tests check_073a43434952_24 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二条（节选）　本省行政区域内的企业、事业单位、民办非企业单位和其他经济组织（以下简称企业、事业单位），应当依法建立职工代表大会或者职工大会。
义务中的两个备选分支
-/
def check_70e25de10976_2 : Rule :=
  ⟨"本省行政区域内的企业、事业单位、民办非企业单位和其他经济组织（以下简称企业、事业单位），应当依法建立职工代表大会或者职工大会。", .duty, "依法建立职工代表大会", "职工大会"⟩
theorem rule_70e25de10976_2 (e : Evidence)
    (hs : e.scope check_70e25de10976_2.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_70e25de10976_2 e = .dutyBranch ↔
      e.branch check_70e25de10976_2.left = .yes ∨ e.branch check_70e25de10976_2.right = .yes :=
  match_iff check_70e25de10976_2 e hs hm ht
example : tests check_70e25de10976_2 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
