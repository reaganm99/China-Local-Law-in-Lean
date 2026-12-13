import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第四十一条（节选）　中小企业参加政府采购活动，除按照国家规定出具中小企业声明函外，任何单位和个人不得要求提供其他身份证明文件。
禁止分支的明文例外
-/
def check_9d2013bf8d66_41 : Rule :=
  ⟨"中小企业参加政府采购活动，除按照国家规定出具中小企业声明函外，任何单位和个人不得要求提供其他身份证明文件。", "任何单位和个人不得要求提供其他身份证明文件", "按照国家规定出具中小企业声明函", .ban⟩
theorem rule_9d2013bf8d66_41 (e : Evidence) :
    (review check_9d2013bf8d66_41 e = .setAside ↔ e.generalCase check_9d2013bf8d66_41.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_9d2013bf8d66_41.exception = .yes) ∧
    (e.generalCase check_9d2013bf8d66_41.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_9d2013bf8d66_41.exception = .no → review check_9d2013bf8d66_41 e = active check_9d2013bf8d66_41 e) :=
  ⟨exception_iff check_9d2013bf8d66_41 e, ordinary check_9d2013bf8d66_41 e⟩
example : tests check_9d2013bf8d66_41 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十七条（节选）　依法取得的集体经营性建设用地使用权可以转让、互换、出资、赠与或者抵押，但法律、行政法规另有规定或者土地所有权人、土地使用权人签订的书面合同另有约定的除外。
选择分支的明文例外
-/
def check_9ab3ca9b6267_57 : Rule :=
  ⟨"依法取得的集体经营性建设用地使用权可以转让、互换、出资、赠与或者抵押，但法律、行政法规另有规定或者土地所有权人、土地使用权人签订的书面合同另有约定的除外。", "依法取得的集体经营性建设用地使用权可以转让、互换、出资、赠与或者抵押", "法律、行政法规另有规定或者土地所有权人、土地使用权人签订的书面合同另有约定的", .option⟩
theorem rule_9ab3ca9b6267_57 (e : Evidence) :
    (review check_9ab3ca9b6267_57 e = .setAside ↔ e.generalCase check_9ab3ca9b6267_57.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_9ab3ca9b6267_57.exception = .yes) ∧
    (e.generalCase check_9ab3ca9b6267_57.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_9ab3ca9b6267_57.exception = .no → review check_9ab3ca9b6267_57 e = active check_9ab3ca9b6267_57 e) :=
  ⟨exception_iff check_9ab3ca9b6267_57 e, ordinary check_9ab3ca9b6267_57 e⟩
example : tests check_9ab3ca9b6267_57 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十三条（节选）　内河船舶生活垃圾、生活污水应当每五天或者每航次至少送交一次，因停航检修等原因无需送交的除外。
义务分支的明文例外
-/
def check_f7c43b52ef60_23 : Rule :=
  ⟨"内河船舶生活垃圾、生活污水应当每五天或者每航次至少送交一次，因停航检修等原因无需送交的除外。", "内河船舶生活垃圾、生活污水应当每五天或者每航次至少送交一次", "因停航检修等原因无需送交的", .duty⟩
theorem rule_f7c43b52ef60_23 (e : Evidence) :
    (review check_f7c43b52ef60_23 e = .setAside ↔ e.generalCase check_f7c43b52ef60_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f7c43b52ef60_23.exception = .yes) ∧
    (e.generalCase check_f7c43b52ef60_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f7c43b52ef60_23.exception = .no → review check_f7c43b52ef60_23 e = active check_f7c43b52ef60_23 e) :=
  ⟨exception_iff check_f7c43b52ef60_23 e, ordinary check_f7c43b52ef60_23 e⟩
example : tests check_f7c43b52ef60_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
