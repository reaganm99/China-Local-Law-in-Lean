import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第四十三条（节选）　本条例所称分散式饮用水水源地，是指供水人口不足一千人的饮用水水源地，根据供水方式可分为联村、联片、单村、联户、单户等形式。
本法规术语与完整定义的双向比对
-/
def check_3287b0b949c7_43 : Rule :=
  ⟨"分散式饮用水水源地", "供水人口不足一千人的饮用水水源地，根据供水方式可分为联村、联片、单村、联户、单户等形式"⟩
theorem rule_3287b0b949c7_43 (e : Review) :
    assess check_3287b0b949c7_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3287b0b949c7_43.term = .yes ∧
      ((e.description check_3287b0b949c7_43.meaning = .yes ∧ e.usage check_3287b0b949c7_43.term = .no) ∨
       (e.description check_3287b0b949c7_43.meaning = .no ∧ e.usage check_3287b0b949c7_43.term = .yes)) :=
  conflict_iff check_3287b0b949c7_43 e
example : tests check_3287b0b949c7_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
