import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十三条（节选）　本条例所称二次供水，是指因建筑物高度对水压要求超过本市规定的供水水压标准，将城市供水经过储存、加压后，通过管道供水的方式。
本法规术语与完整定义的双向比对
-/
def check_bbd99c4fbf77_23 : Rule :=
  ⟨"二次供水", "因建筑物高度对水压要求超过本市规定的供水水压标准，将城市供水经过储存、加压后，通过管道供水的方式"⟩
theorem rule_bbd99c4fbf77_23 (e : Review) :
    assess check_bbd99c4fbf77_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bbd99c4fbf77_23.term = .yes ∧
      ((e.description check_bbd99c4fbf77_23.meaning = .yes ∧ e.usage check_bbd99c4fbf77_23.term = .no) ∨
       (e.description check_bbd99c4fbf77_23.meaning = .no ∧ e.usage check_bbd99c4fbf77_23.term = .yes)) :=
  conflict_iff check_bbd99c4fbf77_23 e
example : tests check_bbd99c4fbf77_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
