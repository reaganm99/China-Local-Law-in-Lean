import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二十一条（节选）　（三）犬只死亡后，将犬尸送至农业农村部门公布的无害化处理场所，不得随意掩埋或者丢弃。
禁令中的两个并列分支
-/
def check_7b35da58f37a_21 : Rule :=
  ⟨"（三）犬只死亡后，将犬尸送至农业农村部门公布的无害化处理场所，不得随意掩埋或者丢弃。", .ban, "随意掩埋", "丢弃"⟩
theorem rule_7b35da58f37a_21 (e : Evidence)
    (hs : e.scope check_7b35da58f37a_21.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_7b35da58f37a_21 e = .prohibitedAct ↔
      e.branch check_7b35da58f37a_21.left = .yes ∨ e.branch check_7b35da58f37a_21.right = .yes :=
  match_iff check_7b35da58f37a_21 e hs hm ht
example : tests check_7b35da58f37a_21 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
