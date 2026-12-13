import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第三十条（节选）　计量器具、食品卫生检查和商品质量抽检的结果，除法律、法规另有规定外，应当向社会公布。
义务分支的明文例外
-/
def check_ba7d9dd75abb_30 : Rule :=
  ⟨"计量器具、食品卫生检查和商品质量抽检的结果，除法律、法规另有规定外，应当向社会公布。", "应当向社会公布", "法律、法规另有规定", .duty⟩
theorem rule_ba7d9dd75abb_30 (e : Evidence) :
    (review check_ba7d9dd75abb_30 e = .setAside ↔ e.generalCase check_ba7d9dd75abb_30.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ba7d9dd75abb_30.exception = .yes) ∧
    (e.generalCase check_ba7d9dd75abb_30.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ba7d9dd75abb_30.exception = .no → review check_ba7d9dd75abb_30 e = active check_ba7d9dd75abb_30 e) :=
  ⟨exception_iff check_ba7d9dd75abb_30 e, ordinary check_ba7d9dd75abb_30 e⟩
example : tests check_ba7d9dd75abb_30 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第三十条（节选）　除国家重大项目外，禁止围填海。
禁止分支的明文例外
-/
def check_5dad91f0e2d5_30 : Rule :=
  ⟨"除国家重大项目外，禁止围填海。", "禁止围填海", "国家重大项目", .ban⟩
theorem rule_5dad91f0e2d5_30 (e : Evidence) :
    (review check_5dad91f0e2d5_30 e = .setAside ↔ e.generalCase check_5dad91f0e2d5_30.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_5dad91f0e2d5_30.exception = .yes) ∧
    (e.generalCase check_5dad91f0e2d5_30.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_5dad91f0e2d5_30.exception = .no → review check_5dad91f0e2d5_30 e = active check_5dad91f0e2d5_30 e) :=
  ⟨exception_iff check_5dad91f0e2d5_30 e, ordinary check_5dad91f0e2d5_30 e⟩
example : tests check_5dad91f0e2d5_30 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
