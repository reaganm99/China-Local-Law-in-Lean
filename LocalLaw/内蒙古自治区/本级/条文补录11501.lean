import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第九条（节选）　勘查、开采矿产资源应当依法分别取得探矿权、采矿权，《中华人民共和国矿产资源法》另有规定的除外。
义务分支的明文例外
-/
def check_4b2c6d067d90_9 : Rule :=
  ⟨"勘查、开采矿产资源应当依法分别取得探矿权、采矿权，《中华人民共和国矿产资源法》另有规定的除外。", "勘查、开采矿产资源应当依法分别取得探矿权、采矿权", "《中华人民共和国矿产资源法》另有规定的", .duty⟩
theorem rule_4b2c6d067d90_9 (e : Evidence) :
    (review check_4b2c6d067d90_9 e = .setAside ↔ e.generalCase check_4b2c6d067d90_9.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4b2c6d067d90_9.exception = .yes) ∧
    (e.generalCase check_4b2c6d067d90_9.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4b2c6d067d90_9.exception = .no → review check_4b2c6d067d90_9 e = active check_4b2c6d067d90_9 e) :=
  ⟨exception_iff check_4b2c6d067d90_9 e, ordinary check_4b2c6d067d90_9 e⟩
example : tests check_4b2c6d067d90_9 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第三十七条（节选）　用户交寄的邮件、快件和汇款在运输、传递以及处理过程中，除法律另有规定外，任何单位或者个人不得阻碍、检查、扣留。
禁止分支的明文例外
-/
def check_af706742a885_37 : Rule :=
  ⟨"用户交寄的邮件、快件和汇款在运输、传递以及处理过程中，除法律另有规定外，任何单位或者个人不得阻碍、检查、扣留。", "任何单位或者个人不得阻碍、检查、扣留", "法律另有规定", .ban⟩
theorem rule_af706742a885_37 (e : Evidence) :
    (review check_af706742a885_37 e = .setAside ↔ e.generalCase check_af706742a885_37.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_af706742a885_37.exception = .yes) ∧
    (e.generalCase check_af706742a885_37.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_af706742a885_37.exception = .no → review check_af706742a885_37 e = active check_af706742a885_37 e) :=
  ⟨exception_iff check_af706742a885_37 e, ordinary check_af706742a885_37 e⟩
example : tests check_af706742a885_37 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
