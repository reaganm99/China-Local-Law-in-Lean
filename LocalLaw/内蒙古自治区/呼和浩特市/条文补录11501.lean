import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第三十五条（节选）　公墓以外地区现有的坟墓，应当限期平迁，但受国家保护的具有历史、艺术、科学价值的坟墓除外。
义务分支的明文例外
-/
def check_8804e5c6d0ff_35 : Rule :=
  ⟨"公墓以外地区现有的坟墓，应当限期平迁，但受国家保护的具有历史、艺术、科学价值的坟墓除外。", "公墓以外地区现有的坟墓，应当限期平迁", "受国家保护的具有历史、艺术、科学价值的坟墓", .duty⟩
theorem rule_8804e5c6d0ff_35 (e : Evidence) :
    (review check_8804e5c6d0ff_35 e = .setAside ↔ e.generalCase check_8804e5c6d0ff_35.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_8804e5c6d0ff_35.exception = .yes) ∧
    (e.generalCase check_8804e5c6d0ff_35.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_8804e5c6d0ff_35.exception = .no → review check_8804e5c6d0ff_35 e = active check_8804e5c6d0ff_35 e) :=
  ⟨exception_iff check_8804e5c6d0ff_35 e, ordinary check_8804e5c6d0ff_35 e⟩
example : tests check_8804e5c6d0ff_35 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
