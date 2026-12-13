import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十九条（节选）　因情势变更或者公共利益确需调整的，应当合理设置过渡期，为经营主体预留必要的适应调整时间，但涉及国家安全和公布后不立即施行将有碍施行的除外。
义务分支的明文例外
-/
def check_e0e297951f33_19 : Rule :=
  ⟨"因情势变更或者公共利益确需调整的，应当合理设置过渡期，为经营主体预留必要的适应调整时间，但涉及国家安全和公布后不立即施行将有碍施行的除外。", "因情势变更或者公共利益确需调整的，应当合理设置过渡期，为经营主体预留必要的适应调整时间", "涉及国家安全和公布后不立即施行将有碍施行的", .duty⟩
theorem rule_e0e297951f33_19 (e : Evidence) :
    (review check_e0e297951f33_19 e = .setAside ↔ e.generalCase check_e0e297951f33_19.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e0e297951f33_19.exception = .yes) ∧
    (e.generalCase check_e0e297951f33_19.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e0e297951f33_19.exception = .no → review check_e0e297951f33_19 e = active check_e0e297951f33_19 e) :=
  ⟨exception_iff check_e0e297951f33_19 e, ordinary check_e0e297951f33_19 e⟩
example : tests check_e0e297951f33_19 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
