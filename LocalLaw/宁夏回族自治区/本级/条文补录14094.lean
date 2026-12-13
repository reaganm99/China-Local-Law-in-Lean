import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十四条（节选）　依法批准的国有农业开发用地，可以确定给开发单位或者个人长期使用。
可选行为中的两个分支
-/
def check_ff1f1d0a0ad6_24 : Rule :=
  ⟨"依法批准的国有农业开发用地，可以确定给开发单位或者个人长期使用。", .option, "确定给开发单位", "个人长期使用"⟩
theorem rule_ff1f1d0a0ad6_24 (e : Evidence)
    (hs : e.scope check_ff1f1d0a0ad6_24.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_ff1f1d0a0ad6_24 e = .optionUsed ↔
      e.branch check_ff1f1d0a0ad6_24.left = .yes ∨ e.branch check_ff1f1d0a0ad6_24.right = .yes :=
  match_iff check_ff1f1d0a0ad6_24 e hs hm ht
example : tests check_ff1f1d0a0ad6_24 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十六条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
禁令中的两个并列分支
-/
def check_da67b11b6fa3_36 : Rule :=
  ⟨"公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。", .ban, "直接", "间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_da67b11b6fa3_36 (e : Evidence)
    (hs : e.scope check_da67b11b6fa3_36.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_da67b11b6fa3_36 e = .prohibitedAct ↔
      e.branch check_da67b11b6fa3_36.left = .yes ∨ e.branch check_da67b11b6fa3_36.right = .yes :=
  match_iff check_da67b11b6fa3_36 e hs hm ht
example : tests check_da67b11b6fa3_36 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十六条（节选）　禁止向枸杞产地保护范围内排放、堆放或者处置废弃物。
禁令中的两个并列分支
-/
def check_acb9fa39af93_26 : Rule :=
  ⟨"禁止向枸杞产地保护范围内排放、堆放或者处置废弃物。", .ban, "向枸杞产地保护范围内排放、堆放", "处置废弃物"⟩
theorem rule_acb9fa39af93_26 (e : Evidence)
    (hs : e.scope check_acb9fa39af93_26.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_acb9fa39af93_26 e = .prohibitedAct ↔
      e.branch check_acb9fa39af93_26.left = .yes ∨ e.branch check_acb9fa39af93_26.right = .yes :=
  match_iff check_acb9fa39af93_26 e hs hm ht
example : tests check_acb9fa39af93_26 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十一条（节选）　禁止任何单位和个人进入他人依法取得探矿权的勘查作业区内进行勘查或者采矿活动。
禁令中的两个并列分支
-/
def check_c3bf56cf6a9a_11 : Rule :=
  ⟨"禁止任何单位和个人进入他人依法取得探矿权的勘查作业区内进行勘查或者采矿活动。", .ban, "任何单位和个人进入他人依法取得探矿权的勘查作业区内进行勘查", "采矿活动"⟩
theorem rule_c3bf56cf6a9a_11 (e : Evidence)
    (hs : e.scope check_c3bf56cf6a9a_11.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_c3bf56cf6a9a_11 e = .prohibitedAct ↔
      e.branch check_c3bf56cf6a9a_11.left = .yes ∨ e.branch check_c3bf56cf6a9a_11.right = .yes :=
  match_iff check_c3bf56cf6a9a_11 e hs hm ht
example : tests check_c3bf56cf6a9a_11 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第八条（节选）　审计机关对与社会保障资金有关的事项，可以采用专项审计或者审计调查的方式进行。
可选行为中的两个分支
-/
def check_4cfc2a16b61d_8 : Rule :=
  ⟨"审计机关对与社会保障资金有关的事项，可以采用专项审计或者审计调查的方式进行。", .option, "采用专项审计", "审计调查的方式进行"⟩
theorem rule_4cfc2a16b61d_8 (e : Evidence)
    (hs : e.scope check_4cfc2a16b61d_8.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_4cfc2a16b61d_8 e = .optionUsed ↔
      e.branch check_4cfc2a16b61d_8.left = .yes ∨ e.branch check_4cfc2a16b61d_8.right = .yes :=
  match_iff check_4cfc2a16b61d_8 e hs hm ht
example : tests check_4cfc2a16b61d_8 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
