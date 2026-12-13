import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第五十六条（节选）　修改的法规，还应当附报请批准的原法规文本或者与原法规的对照稿。
义务中的两个备选分支
-/
def check_2655412843ea_56 : Rule :=
  ⟨"修改的法规，还应当附报请批准的原法规文本或者与原法规的对照稿。", .duty, "附报请批准的原法规文本", "与原法规的对照稿"⟩
theorem rule_2655412843ea_56 (e : Evidence)
    (hs : e.scope check_2655412843ea_56.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_2655412843ea_56 e = .dutyBranch ↔
      e.branch check_2655412843ea_56.left = .yes ∨ e.branch check_2655412843ea_56.right = .yes :=
  match_iff check_2655412843ea_56 e hs hm ht
example : tests check_2655412843ea_56 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
