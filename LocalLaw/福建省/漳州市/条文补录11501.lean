import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第八条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入政务服务中心和政务服务平台集中统一办理，鼓励申请人通过政务服务平台提出申请。
义务分支的明文例外
-/
def check_04c9c217521d_8 : Rule :=
  ⟨"除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入政务服务中心和政务服务平台集中统一办理，鼓励申请人通过政务服务平台提出申请。", "政务服务事项应当纳入政务服务中心和政务服务平台集中统一办理，鼓励申请人通过政务服务平台提出申请", "法律、法规另有规定或者涉及国家秘密等情形", .duty⟩
theorem rule_04c9c217521d_8 (e : Evidence) :
    (review check_04c9c217521d_8 e = .setAside ↔ e.generalCase check_04c9c217521d_8.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_04c9c217521d_8.exception = .yes) ∧
    (e.generalCase check_04c9c217521d_8.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_04c9c217521d_8.exception = .no → review check_04c9c217521d_8 e = active check_04c9c217521d_8 e) :=
  ⟨exception_iff check_04c9c217521d_8 e, ordinary check_04c9c217521d_8 e⟩
example : tests check_04c9c217521d_8 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
