import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十三条（节选）　停止行使选举权利的决定，应当在选举日的五日以前送达区或者乡镇选举委员会。
义务中的两个备选分支
-/
def check_c4eb1675a11e_23 : Rule :=
  ⟨"停止行使选举权利的决定，应当在选举日的五日以前送达区或者乡镇选举委员会。", .duty, "在选举日的五日以前送达区", "乡镇选举委员会"⟩
theorem rule_c4eb1675a11e_23 (e : Evidence)
    (hs : e.scope check_c4eb1675a11e_23.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_c4eb1675a11e_23 e = .dutyBranch ↔
      e.branch check_c4eb1675a11e_23.left = .yes ∨ e.branch check_c4eb1675a11e_23.right = .yes :=
  match_iff check_c4eb1675a11e_23 e hs hm ht
example : tests check_c4eb1675a11e_23 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
