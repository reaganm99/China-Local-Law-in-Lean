import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第二条（节选）　本规定所称舜帝陵是指全国重点文物保护单位舜帝庙遗址、九嶷山舜帝陵。
本法规术语与完整定义的双向比对
-/
def check_cf17ff6df55b_2 : Rule :=
  ⟨"舜帝陵", "全国重点文物保护单位舜帝庙遗址、九嶷山舜帝陵"⟩
theorem rule_cf17ff6df55b_2 (e : Review) :
    assess check_cf17ff6df55b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cf17ff6df55b_2.term = .yes ∧
      ((e.description check_cf17ff6df55b_2.meaning = .yes ∧ e.usage check_cf17ff6df55b_2.term = .no) ∨
       (e.description check_cf17ff6df55b_2.meaning = .no ∧ e.usage check_cf17ff6df55b_2.term = .yes)) :=
  conflict_iff check_cf17ff6df55b_2 e
example : tests check_cf17ff6df55b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
