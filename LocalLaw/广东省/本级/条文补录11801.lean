import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十八条（节选）　出境定居的离休、退休、退职的归侨、侨眷职工，享受原单位同等条件人员同等待遇，继续领取离休金、退休金、退职金、养老金，并可以按照国家外汇管理有关规定兑换成外汇携带或者汇出境外。
可选行为中的两个分支
-/
def check_a17c065ff8c9_18 : Rule :=
  ⟨"出境定居的离休、退休、退职的归侨、侨眷职工，享受原单位同等条件人员同等待遇，继续领取离休金、退休金、退职金、养老金，并可以按照国家外汇管理有关规定兑换成外汇携带或者汇出境外。", .option, "按照国家外汇管理有关规定兑换成外汇携带", "汇出境外"⟩
theorem rule_a17c065ff8c9_18 (e : Evidence)
    (hs : e.scope check_a17c065ff8c9_18.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a17c065ff8c9_18 e = .optionUsed ↔
      e.branch check_a17c065ff8c9_18.left = .yes ∨ e.branch check_a17c065ff8c9_18.right = .yes :=
  match_iff check_a17c065ff8c9_18 e hs hm ht
example : tests check_a17c065ff8c9_18 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
