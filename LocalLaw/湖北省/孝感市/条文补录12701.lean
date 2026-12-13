import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五十八条（节选）　本条所称不能拆除的情形，是指拆除违法建设可能影响相邻建筑安全、损害无过错利害关系人合法权益或者对公共利益造成重大损害的情形。
本法规术语与完整定义的双向比对
-/
def check_1e8de67a4b4a_58 : Rule :=
  ⟨"不能拆除的情形", "拆除违法建设可能影响相邻建筑安全、损害无过错利害关系人合法权益或者对公共利益造成重大损害的情形"⟩
theorem rule_1e8de67a4b4a_58 (e : Review) :
    assess check_1e8de67a4b4a_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1e8de67a4b4a_58.term = .yes ∧
      ((e.description check_1e8de67a4b4a_58.meaning = .yes ∧ e.usage check_1e8de67a4b4a_58.term = .no) ∨
       (e.description check_1e8de67a4b4a_58.meaning = .no ∧ e.usage check_1e8de67a4b4a_58.term = .yes)) :=
  conflict_iff check_1e8de67a4b4a_58 e
example : tests check_1e8de67a4b4a_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
