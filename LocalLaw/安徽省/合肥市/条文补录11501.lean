import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十二条（节选）　市、县（市）区人民政府及其有关部门制定涉及市场主体生产经营活动的政府规章、行政规范性文件和其他措施，应当为市场主体留出必要的适应调整期，法律、法规另有规定以及涉及国家安全和公布后不立即实行将有碍实行的除外。
义务分支的明文例外
-/
def check_b99e924cb398_52 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门制定涉及市场主体生产经营活动的政府规章、行政规范性文件和其他措施，应当为市场主体留出必要的适应调整期，法律、法规另有规定以及涉及国家安全和公布后不立即实行将有碍实行的除外。", "市、县（市）区人民政府及其有关部门制定涉及市场主体生产经营活动的政府规章、行政规范性文件和其他措施，应当为市场主体留出必要的适应调整期", "法律、法规另有规定以及涉及国家安全和公布后不立即实行将有碍实行的", .duty⟩
theorem rule_b99e924cb398_52 (e : Evidence) :
    (review check_b99e924cb398_52 e = .setAside ↔ e.generalCase check_b99e924cb398_52.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_b99e924cb398_52.exception = .yes) ∧
    (e.generalCase check_b99e924cb398_52.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_b99e924cb398_52.exception = .no → review check_b99e924cb398_52 e = active check_b99e924cb398_52 e) :=
  ⟨exception_iff check_b99e924cb398_52 e, ordinary check_b99e924cb398_52 e⟩
example : tests check_b99e924cb398_52 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
