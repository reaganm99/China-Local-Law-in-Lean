import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十五条（节选）　从事第十三条第二款、第十四条第二款活动的单位和个人，除法律、法规另有规定之外，必须将其活动成果的副本提交小秦岭保护区管理机构。
义务分支的明文例外
-/
def check_c3e40b26f7a9_15 : Rule :=
  ⟨"从事第十三条第二款、第十四条第二款活动的单位和个人，除法律、法规另有规定之外，必须将其活动成果的副本提交小秦岭保护区管理机构。", "必须将其活动成果的副本提交小秦岭保护区管理机构", "法律、法规另有规定之", .duty⟩
theorem rule_c3e40b26f7a9_15 (e : Evidence) :
    (review check_c3e40b26f7a9_15 e = .setAside ↔ e.generalCase check_c3e40b26f7a9_15.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_c3e40b26f7a9_15.exception = .yes) ∧
    (e.generalCase check_c3e40b26f7a9_15.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_c3e40b26f7a9_15.exception = .no → review check_c3e40b26f7a9_15 e = active check_c3e40b26f7a9_15 e) :=
  ⟨exception_iff check_c3e40b26f7a9_15 e, ordinary check_c3e40b26f7a9_15 e⟩
example : tests check_c3e40b26f7a9_15 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
