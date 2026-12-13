import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十六条（节选）　在合同权利义务延续期间，任何一方提出终止合同的，应当提前六十日书面告知对方，但是合同对通知期限另有约定的除外。
义务分支的明文例外
-/
def check_594403bd1123_26 : Rule :=
  ⟨"在合同权利义务延续期间，任何一方提出终止合同的，应当提前六十日书面告知对方，但是合同对通知期限另有约定的除外。", "在合同权利义务延续期间，任何一方提出终止合同的，应当提前六十日书面告知对方", "合同对通知期限另有约定的", .duty⟩
theorem rule_594403bd1123_26 (e : Evidence) :
    (review check_594403bd1123_26 e = .setAside ↔ e.generalCase check_594403bd1123_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_594403bd1123_26.exception = .yes) ∧
    (e.generalCase check_594403bd1123_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_594403bd1123_26.exception = .no → review check_594403bd1123_26 e = active check_594403bd1123_26 e) :=
  ⟨exception_iff check_594403bd1123_26 e, ordinary check_594403bd1123_26 e⟩
example : tests check_594403bd1123_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
