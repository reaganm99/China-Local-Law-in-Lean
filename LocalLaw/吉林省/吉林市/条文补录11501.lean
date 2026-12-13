import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第五条（节选）　凡在本市行政区域内死亡者的遗体，除国家、省及本条例另有规定外，均应就地就近火化，严禁土葬。
禁止分支的明文例外
-/
def check_2db5647f2741_5 : Rule :=
  ⟨"凡在本市行政区域内死亡者的遗体，除国家、省及本条例另有规定外，均应就地就近火化，严禁土葬。", "均应就地就近火化，严禁土葬", "国家、省及本条例另有规定", .ban⟩
theorem rule_2db5647f2741_5 (e : Evidence) :
    (review check_2db5647f2741_5 e = .setAside ↔ e.generalCase check_2db5647f2741_5.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_2db5647f2741_5.exception = .yes) ∧
    (e.generalCase check_2db5647f2741_5.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_2db5647f2741_5.exception = .no → review check_2db5647f2741_5 e = active check_2db5647f2741_5 e) :=
  ⟨exception_iff check_2db5647f2741_5 e, ordinary check_2db5647f2741_5 e⟩
example : tests check_2db5647f2741_5 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
