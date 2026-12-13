import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第十二条（节选）　代表要求撤回提出的建议、批评和意见，应当以书面形式向大会秘书处或者市人大常委会人代工委提出。
义务中的两个备选分支
-/
def check_4dde4c1cf394_12 : Rule :=
  ⟨"代表要求撤回提出的建议、批评和意见，应当以书面形式向大会秘书处或者市人大常委会人代工委提出。", .duty, "以书面形式向大会秘书处", "市人大常委会人代工委提出"⟩
theorem rule_4dde4c1cf394_12 (e : Evidence)
    (hs : e.scope check_4dde4c1cf394_12.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_4dde4c1cf394_12 e = .dutyBranch ↔
      e.branch check_4dde4c1cf394_12.left = .yes ∨ e.branch check_4dde4c1cf394_12.right = .yes :=
  match_iff check_4dde4c1cf394_12 e hs hm ht
example : tests check_4dde4c1cf394_12 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五十六条（节选）　禁止道路运输经营者将客运经营权出租、擅自转让给其他单位或者个人经营。
禁令中的两个并列分支
-/
def check_054a00526d21_56 : Rule :=
  ⟨"禁止道路运输经营者将客运经营权出租、擅自转让给其他单位或者个人经营。", .ban, "道路运输经营者将客运经营权出租、擅自转让给其他单位", "个人经营"⟩
theorem rule_054a00526d21_56 (e : Evidence)
    (hs : e.scope check_054a00526d21_56.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_054a00526d21_56 e = .prohibitedAct ↔
      e.branch check_054a00526d21_56.left = .yes ∨ e.branch check_054a00526d21_56.right = .yes :=
  match_iff check_054a00526d21_56 e hs hm ht
example : tests check_054a00526d21_56 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
