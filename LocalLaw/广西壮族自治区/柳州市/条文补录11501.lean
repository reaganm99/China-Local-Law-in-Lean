import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第十八条（节选）　政府管理的公园广场，除公园广场管理机构外，任何组织和个人未经市、县（区）人民政府批准不得入驻。
禁止分支的明文例外
-/
def check_fdcc39418e9d_18 : Rule :=
  ⟨"政府管理的公园广场，除公园广场管理机构外，任何组织和个人未经市、县（区）人民政府批准不得入驻。", "任何组织和个人未经市、县（区）人民政府批准不得入驻", "公园广场管理机构", .ban⟩
theorem rule_fdcc39418e9d_18 (e : Evidence) :
    (review check_fdcc39418e9d_18 e = .setAside ↔ e.generalCase check_fdcc39418e9d_18.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_fdcc39418e9d_18.exception = .yes) ∧
    (e.generalCase check_fdcc39418e9d_18.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_fdcc39418e9d_18.exception = .no → review check_fdcc39418e9d_18 e = active check_fdcc39418e9d_18 e) :=
  ⟨exception_iff check_fdcc39418e9d_18 e, ordinary check_fdcc39418e9d_18 e⟩
example : tests check_fdcc39418e9d_18 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
