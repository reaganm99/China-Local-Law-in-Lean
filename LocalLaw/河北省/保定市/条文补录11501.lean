import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十九条（节选）　已标注为保价、生鲜产品、贵重物品、易碎品、代收货款或者外包装出现明显破损的、重量与寄递详情单记载明显不符的快件，不得使用智能快件箱，与收件人另有约定的除外。
禁止分支的明文例外
-/
def check_21a3c99fbc5d_29 : Rule :=
  ⟨"已标注为保价、生鲜产品、贵重物品、易碎品、代收货款或者外包装出现明显破损的、重量与寄递详情单记载明显不符的快件，不得使用智能快件箱，与收件人另有约定的除外。", "已标注为保价、生鲜产品、贵重物品、易碎品、代收货款或者外包装出现明显破损的、重量与寄递详情单记载明显不符的快件，不得使用智能快件箱", "与收件人另有约定的", .ban⟩
theorem rule_21a3c99fbc5d_29 (e : Evidence) :
    (review check_21a3c99fbc5d_29 e = .setAside ↔ e.generalCase check_21a3c99fbc5d_29.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_21a3c99fbc5d_29.exception = .yes) ∧
    (e.generalCase check_21a3c99fbc5d_29.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_21a3c99fbc5d_29.exception = .no → review check_21a3c99fbc5d_29 e = active check_21a3c99fbc5d_29 e) :=
  ⟨exception_iff check_21a3c99fbc5d_29 e, ordinary check_21a3c99fbc5d_29 e⟩
example : tests check_21a3c99fbc5d_29 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
