import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十四条（节选）　代表团审议议案和有关报告，应当召开代表团全体会议或者代表小组会议进行。
义务中的两个备选分支
-/
def check_04048ecbfdd0_14 : Rule :=
  ⟨"代表团审议议案和有关报告，应当召开代表团全体会议或者代表小组会议进行。", .duty, "召开代表团全体会议", "代表小组会议进行"⟩
theorem rule_04048ecbfdd0_14 (e : Evidence)
    (hs : e.scope check_04048ecbfdd0_14.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_04048ecbfdd0_14 e = .dutyBranch ↔
      e.branch check_04048ecbfdd0_14.left = .yes ∨ e.branch check_04048ecbfdd0_14.right = .yes :=
  match_iff check_04048ecbfdd0_14 e hs hm ht
example : tests check_04048ecbfdd0_14 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三十二条（节选）　绿地规划范围内的树木、绿篱，不分权属，禁止擅自砍伐或者移植。
禁令中的两个并列分支
-/
def check_a6ecceefda9d_32 : Rule :=
  ⟨"绿地规划范围内的树木、绿篱，不分权属，禁止擅自砍伐或者移植。", .ban, "擅自砍伐", "移植"⟩
theorem rule_a6ecceefda9d_32 (e : Evidence)
    (hs : e.scope check_a6ecceefda9d_32.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a6ecceefda9d_32 e = .prohibitedAct ↔
      e.branch check_a6ecceefda9d_32.left = .yes ∨ e.branch check_a6ecceefda9d_32.right = .yes :=
  match_iff check_a6ecceefda9d_32 e hs hm ht
example : tests check_a6ecceefda9d_32 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
