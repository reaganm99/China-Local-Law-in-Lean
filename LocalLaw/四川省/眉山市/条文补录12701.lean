import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六十八条（节选）　本条例所称中心城区，是指城市主导功能的集中承载地区，包括城市规划建设用地以及与之紧密联系的近郊控制区域，其具体范围由市、县人民政府在组织编制的城市总体规划中划定。
本法规术语与完整定义的双向比对
-/
def check_adfa622165bf_68 : Rule :=
  ⟨"中心城区", "城市主导功能的集中承载地区，包括城市规划建设用地以及与之紧密联系的近郊控制区域，其具体范围由市、县人民政府在组织编制的城市总体规划中划定"⟩
theorem rule_adfa622165bf_68 (e : Review) :
    assess check_adfa622165bf_68 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_adfa622165bf_68.term = .yes ∧
      ((e.description check_adfa622165bf_68.meaning = .yes ∧ e.usage check_adfa622165bf_68.term = .no) ∨
       (e.description check_adfa622165bf_68.meaning = .no ∧ e.usage check_adfa622165bf_68.term = .yes)) :=
  conflict_iff check_adfa622165bf_68 e
example : tests check_adfa622165bf_68 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
