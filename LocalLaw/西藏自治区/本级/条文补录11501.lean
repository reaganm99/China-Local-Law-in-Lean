import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十一条（节选）　使用无线电频率应当按照国家规定的范围、条件、程序取得许可，国家规定不需要取得无线电频率使用许可的情形除外。
义务分支的明文例外
-/
def check_0bb85db506d1_11 : Rule :=
  ⟨"使用无线电频率应当按照国家规定的范围、条件、程序取得许可，国家规定不需要取得无线电频率使用许可的情形除外。", "使用无线电频率应当按照国家规定的范围、条件、程序取得许可", "国家规定不需要取得无线电频率使用许可的情形", .duty⟩
theorem rule_0bb85db506d1_11 (e : Evidence) :
    (review check_0bb85db506d1_11 e = .setAside ↔ e.generalCase check_0bb85db506d1_11.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_0bb85db506d1_11.exception = .yes) ∧
    (e.generalCase check_0bb85db506d1_11.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_0bb85db506d1_11.exception = .no → review check_0bb85db506d1_11 e = active check_0bb85db506d1_11 e) :=
  ⟨exception_iff check_0bb85db506d1_11 e, ordinary check_0bb85db506d1_11 e⟩
example : tests check_0bb85db506d1_11 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
