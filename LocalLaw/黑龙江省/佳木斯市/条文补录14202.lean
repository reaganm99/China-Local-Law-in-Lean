import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第十八条（节选）　本条例所称祭祀是指对逝者进行的追悼、安葬、葬后祭奠和悼念等活动。
本法规术语与完整定义的双向比对
-/
def check_7f0e6b209e7f_18 : Rule :=
  ⟨"祭祀", "对逝者进行的追悼、安葬、葬后祭奠和悼念等活动"⟩
theorem rule_7f0e6b209e7f_18 (e : Review) :
    assess check_7f0e6b209e7f_18 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7f0e6b209e7f_18.term = .yes ∧
      ((e.description check_7f0e6b209e7f_18.meaning = .yes ∧ e.usage check_7f0e6b209e7f_18.term = .no) ∨
       (e.description check_7f0e6b209e7f_18.meaning = .no ∧ e.usage check_7f0e6b209e7f_18.term = .yes)) :=
  conflict_iff check_7f0e6b209e7f_18 e
example : tests check_7f0e6b209e7f_18 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
