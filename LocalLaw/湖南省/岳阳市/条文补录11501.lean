import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第十七条（节选）　一级保护山体水体范围内，除依法批准建设的市政、交通、农业等公共基础设施以及满足原住居民必要的生产、生活设施以外，禁止其他建设行为。
禁止分支的明文例外
-/
def check_0a46cba3cfdc_17 : Rule :=
  ⟨"一级保护山体水体范围内，除依法批准建设的市政、交通、农业等公共基础设施以及满足原住居民必要的生产、生活设施以外，禁止其他建设行为。", "禁止其他建设行为", "依法批准建设的市政、交通、农业等公共基础设施以及满足原住居民必要的生产、生活设施以", .ban⟩
theorem rule_0a46cba3cfdc_17 (e : Evidence) :
    (review check_0a46cba3cfdc_17 e = .setAside ↔ e.generalCase check_0a46cba3cfdc_17.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_0a46cba3cfdc_17.exception = .yes) ∧
    (e.generalCase check_0a46cba3cfdc_17.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_0a46cba3cfdc_17.exception = .no → review check_0a46cba3cfdc_17 e = active check_0a46cba3cfdc_17 e) :=
  ⟨exception_iff check_0a46cba3cfdc_17 e, ordinary check_0a46cba3cfdc_17 e⟩
example : tests check_0a46cba3cfdc_17 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
