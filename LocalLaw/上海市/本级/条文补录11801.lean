import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十八条（节选）　建设单位使用国有土地，应当以出让、租赁、作价出资或者入股等有偿使用方式取得。
义务中的两个备选分支
-/
def check_0a5e96b40015_18 : Rule :=
  ⟨"建设单位使用国有土地，应当以出让、租赁、作价出资或者入股等有偿使用方式取得。", .duty, "以出让、租赁、作价出资", "入股等有偿使用方式取得"⟩
theorem rule_0a5e96b40015_18 (e : Evidence)
    (hs : e.scope check_0a5e96b40015_18.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_0a5e96b40015_18 e = .dutyBranch ↔
      e.branch check_0a5e96b40015_18.left = .yes ∨ e.branch check_0a5e96b40015_18.right = .yes :=
  match_iff check_0a5e96b40015_18 e hs hm ht
example : tests check_0a5e96b40015_18 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
