import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第二十二条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入一体化在线政务服务平台办理。
义务分支的明文例外
-/
def check_40647c718fb4_22 : Rule :=
  ⟨"除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入一体化在线政务服务平台办理。", "政务服务事项应当纳入一体化在线政务服务平台办理", "法律、法规另有规定或者涉及国家秘密等情形", .duty⟩
theorem rule_40647c718fb4_22 (e : Evidence) :
    (review check_40647c718fb4_22 e = .setAside ↔ e.generalCase check_40647c718fb4_22.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_40647c718fb4_22.exception = .yes) ∧
    (e.generalCase check_40647c718fb4_22.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_40647c718fb4_22.exception = .no → review check_40647c718fb4_22 e = active check_40647c718fb4_22 e) :=
  ⟨exception_iff check_40647c718fb4_22 e, ordinary check_40647c718fb4_22 e⟩
example : tests check_40647c718fb4_22 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
