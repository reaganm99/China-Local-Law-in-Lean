import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第四十三条（节选）　本条例所称二次供水，是指因建筑物高度对水压要求超过城市公共供水管网服务压力的，将城市供水经过储存、加压后再向用户供给的供水方式。
本法规术语与完整定义的双向比对
-/
def check_b2664fadfd5f_43 : Rule :=
  ⟨"二次供水", "因建筑物高度对水压要求超过城市公共供水管网服务压力的，将城市供水经过储存、加压后再向用户供给的供水方式"⟩
theorem rule_b2664fadfd5f_43 (e : Review) :
    assess check_b2664fadfd5f_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b2664fadfd5f_43.term = .yes ∧
      ((e.description check_b2664fadfd5f_43.meaning = .yes ∧ e.usage check_b2664fadfd5f_43.term = .no) ∨
       (e.description check_b2664fadfd5f_43.meaning = .no ∧ e.usage check_b2664fadfd5f_43.term = .yes)) :=
  conflict_iff check_b2664fadfd5f_43 e
example : tests check_b2664fadfd5f_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
