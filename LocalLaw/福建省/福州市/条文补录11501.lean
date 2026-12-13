import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第十七条（节选）　外商投资企业在生产、经营中发生的汇兑损益，除国家另有规定外，应当合理列为各所属期间的损益。
义务分支的明文例外
-/
def check_de5e858c9b1f_17 : Rule :=
  ⟨"外商投资企业在生产、经营中发生的汇兑损益，除国家另有规定外，应当合理列为各所属期间的损益。", "应当合理列为各所属期间的损益", "国家另有规定", .duty⟩
theorem rule_de5e858c9b1f_17 (e : Evidence) :
    (review check_de5e858c9b1f_17 e = .setAside ↔ e.generalCase check_de5e858c9b1f_17.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_de5e858c9b1f_17.exception = .yes) ∧
    (e.generalCase check_de5e858c9b1f_17.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_de5e858c9b1f_17.exception = .no → review check_de5e858c9b1f_17 e = active check_de5e858c9b1f_17 e) :=
  ⟨exception_iff check_de5e858c9b1f_17 e, ordinary check_de5e858c9b1f_17 e⟩
example : tests check_de5e858c9b1f_17 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十条（节选）　除农田灌溉和居民生活用水外，禁止在距机场围界600米范围内抽取地下水。
禁止分支的明文例外
-/
def check_e74110da441e_10 : Rule :=
  ⟨"除农田灌溉和居民生活用水外，禁止在距机场围界600米范围内抽取地下水。", "禁止在距机场围界600米范围内抽取地下水", "农田灌溉和居民生活用水", .ban⟩
theorem rule_e74110da441e_10 (e : Evidence) :
    (review check_e74110da441e_10 e = .setAside ↔ e.generalCase check_e74110da441e_10.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e74110da441e_10.exception = .yes) ∧
    (e.generalCase check_e74110da441e_10.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e74110da441e_10.exception = .no → review check_e74110da441e_10 e = active check_e74110da441e_10 e) :=
  ⟨exception_iff check_e74110da441e_10 e, ordinary check_e74110da441e_10 e⟩
example : tests check_e74110da441e_10 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第二十九条（节选）　外商投资企业在筹建和生产、经营中发生的汇兑损益，除国家另有规定外，应当合理列为各所属期间的损益。
义务分支的明文例外
-/
def check_30687452a989_29 : Rule :=
  ⟨"外商投资企业在筹建和生产、经营中发生的汇兑损益，除国家另有规定外，应当合理列为各所属期间的损益。", "应当合理列为各所属期间的损益", "国家另有规定", .duty⟩
theorem rule_30687452a989_29 (e : Evidence) :
    (review check_30687452a989_29 e = .setAside ↔ e.generalCase check_30687452a989_29.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_30687452a989_29.exception = .yes) ∧
    (e.generalCase check_30687452a989_29.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_30687452a989_29.exception = .no → review check_30687452a989_29 e = active check_30687452a989_29 e) :=
  ⟨exception_iff check_30687452a989_29 e, ordinary check_30687452a989_29 e⟩
example : tests check_30687452a989_29 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
