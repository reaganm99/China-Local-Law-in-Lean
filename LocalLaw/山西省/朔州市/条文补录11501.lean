import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第七条（节选）　任何单位和个人不得改变公益林用途或者占用公益林林地，法律、法规规定确需占用的除外。
禁止分支的明文例外
-/
def check_dc6d3b0dbf17_7 : Rule :=
  ⟨"任何单位和个人不得改变公益林用途或者占用公益林林地，法律、法规规定确需占用的除外。", "任何单位和个人不得改变公益林用途或者占用公益林林地", "法律、法规规定确需占用的", .ban⟩
theorem rule_dc6d3b0dbf17_7 (e : Evidence) :
    (review check_dc6d3b0dbf17_7 e = .setAside ↔ e.generalCase check_dc6d3b0dbf17_7.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_dc6d3b0dbf17_7.exception = .yes) ∧
    (e.generalCase check_dc6d3b0dbf17_7.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_dc6d3b0dbf17_7.exception = .no → review check_dc6d3b0dbf17_7 e = active check_dc6d3b0dbf17_7 e) :=
  ⟨exception_iff check_dc6d3b0dbf17_7 e, ordinary check_dc6d3b0dbf17_7 e⟩
example : tests check_dc6d3b0dbf17_7 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
