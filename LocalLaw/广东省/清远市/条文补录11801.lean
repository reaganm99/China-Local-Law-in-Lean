import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十二条（节选）　传统风貌建筑的保护责任人自筹资金修缮传统风貌建筑的，县（市、区）人民政府可以给予财政补助或者贷款贴息。
可选行为中的两个分支
-/
def check_67f62a34b363_12 : Rule :=
  ⟨"传统风貌建筑的保护责任人自筹资金修缮传统风貌建筑的，县（市、区）人民政府可以给予财政补助或者贷款贴息。", .option, "给予财政补助", "贷款贴息"⟩
theorem rule_67f62a34b363_12 (e : Evidence)
    (hs : e.scope check_67f62a34b363_12.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_67f62a34b363_12 e = .optionUsed ↔
      e.branch check_67f62a34b363_12.left = .yes ∨ e.branch check_67f62a34b363_12.right = .yes :=
  match_iff check_67f62a34b363_12 e hs hm ht
example : tests check_67f62a34b363_12 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
