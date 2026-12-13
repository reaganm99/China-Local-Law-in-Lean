import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十八条（节选）　除法律、法规另有规定或者涉及国家秘密的情形外，本市政务服务事项应当按照国务院确定的步骤，纳入全国一体化政务服务平台管理和运行。
义务分支的明文例外
-/
def check_f181d0377f91_18 : Rule :=
  ⟨"除法律、法规另有规定或者涉及国家秘密的情形外，本市政务服务事项应当按照国务院确定的步骤，纳入全国一体化政务服务平台管理和运行。", "本市政务服务事项应当按照国务院确定的步骤，纳入全国一体化政务服务平台管理和运行", "法律、法规另有规定或者涉及国家秘密的情形", .duty⟩
theorem rule_f181d0377f91_18 (e : Evidence) :
    (review check_f181d0377f91_18 e = .setAside ↔ e.generalCase check_f181d0377f91_18.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f181d0377f91_18.exception = .yes) ∧
    (e.generalCase check_f181d0377f91_18.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f181d0377f91_18.exception = .no → review check_f181d0377f91_18 e = active check_f181d0377f91_18 e) :=
  ⟨exception_iff check_f181d0377f91_18 e, ordinary check_f181d0377f91_18 e⟩
example : tests check_f181d0377f91_18 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
