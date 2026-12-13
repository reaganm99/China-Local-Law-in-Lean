import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第七十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案。
可选行为中的两个分支
-/
def check_6afa2c987780_79 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案。", .option, "向市人民代表大会常务委员会提出地方性法规解释要求", "提出相关法规案"⟩
theorem rule_6afa2c987780_79 (e : Evidence)
    (hs : e.scope check_6afa2c987780_79.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_6afa2c987780_79 e = .optionUsed ↔
      e.branch check_6afa2c987780_79.left = .yes ∨ e.branch check_6afa2c987780_79.right = .yes :=
  match_iff check_6afa2c987780_79 e hs hm ht
example : tests check_6afa2c987780_79 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
