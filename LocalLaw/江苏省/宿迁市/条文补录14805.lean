import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第二十三条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
禁令中的两个并列分支
-/
def check_3d363891cc18_23 : Rule :=
  ⟨"禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。", .ban, "随意倾倒、堆放、丢弃、抛撒、遗撒", "焚烧生活垃圾"⟩
theorem rule_3d363891cc18_23 (e : Evidence)
    (hs : e.scope check_3d363891cc18_23.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_3d363891cc18_23 e = .prohibitedAct ↔
      e.branch check_3d363891cc18_23.left = .yes ∨ e.branch check_3d363891cc18_23.right = .yes :=
  match_iff check_3d363891cc18_23 e hs hm ht
example : tests check_3d363891cc18_23 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
