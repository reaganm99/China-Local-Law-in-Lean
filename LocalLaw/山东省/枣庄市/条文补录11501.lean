import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十七条（节选）　各类政务服务事项应当进驻政务服务中心、便民服务中心办理，法律、法规另有规定或者对场地有特殊要求的除外。
义务分支的明文例外
-/
def check_41a42e14d482_27 : Rule :=
  ⟨"各类政务服务事项应当进驻政务服务中心、便民服务中心办理，法律、法规另有规定或者对场地有特殊要求的除外。", "各类政务服务事项应当进驻政务服务中心、便民服务中心办理", "法律、法规另有规定或者对场地有特殊要求的", .duty⟩
theorem rule_41a42e14d482_27 (e : Evidence) :
    (review check_41a42e14d482_27 e = .setAside ↔ e.generalCase check_41a42e14d482_27.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_41a42e14d482_27.exception = .yes) ∧
    (e.generalCase check_41a42e14d482_27.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_41a42e14d482_27.exception = .no → review check_41a42e14d482_27 e = active check_41a42e14d482_27 e) :=
  ⟨exception_iff check_41a42e14d482_27 e, ordinary check_41a42e14d482_27 e⟩
example : tests check_41a42e14d482_27 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
