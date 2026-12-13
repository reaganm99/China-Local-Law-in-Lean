import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第四十二条（节选）　本条例所称历史建筑，是指具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_c4c35e0d212c_42 : Rule :=
  ⟨"历史建筑", "具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物"⟩
theorem rule_c4c35e0d212c_42 (e : Review) :
    assess check_c4c35e0d212c_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c4c35e0d212c_42.term = .yes ∧
      ((e.description check_c4c35e0d212c_42.meaning = .yes ∧ e.usage check_c4c35e0d212c_42.term = .no) ∨
       (e.description check_c4c35e0d212c_42.meaning = .no ∧ e.usage check_c4c35e0d212c_42.term = .yes)) :=
  conflict_iff check_c4c35e0d212c_42 e
example : tests check_c4c35e0d212c_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
