import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十二条（节选）　公民申请法律援助，可以向有关义务人所在地或者办案机关所在地的法律援助机构提出。
可选行为中的两个分支
-/
def check_750fb3fb3356_12 : Rule :=
  ⟨"公民申请法律援助，可以向有关义务人所在地或者办案机关所在地的法律援助机构提出。", .option, "向有关义务人所在地", "办案机关所在地的法律援助机构提出"⟩
theorem rule_750fb3fb3356_12 (e : Evidence)
    (hs : e.scope check_750fb3fb3356_12.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_750fb3fb3356_12 e = .optionUsed ↔
      e.branch check_750fb3fb3356_12.left = .yes ∨ e.branch check_750fb3fb3356_12.right = .yes :=
  match_iff check_750fb3fb3356_12 e hs hm ht
example : tests check_750fb3fb3356_12 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
