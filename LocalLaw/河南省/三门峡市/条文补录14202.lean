import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第二条（节选）　本条例所称白天鹅栖息地是指适宜白天鹅野外生息繁衍的黄河滩涂、沼泽、湖泊及浅水区域等湿地。
本法规术语与完整定义的双向比对
-/
def check_2667b19caf67_2 : Rule :=
  ⟨"白天鹅栖息地", "适宜白天鹅野外生息繁衍的黄河滩涂、沼泽、湖泊及浅水区域等湿地"⟩
theorem rule_2667b19caf67_2 (e : Review) :
    assess check_2667b19caf67_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2667b19caf67_2.term = .yes ∧
      ((e.description check_2667b19caf67_2.meaning = .yes ∧ e.usage check_2667b19caf67_2.term = .no) ∨
       (e.description check_2667b19caf67_2.meaning = .no ∧ e.usage check_2667b19caf67_2.term = .yes)) :=
  conflict_iff check_2667b19caf67_2 e
example : tests check_2667b19caf67_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
