import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五十九条（节选）　本条例所称城市建成区是指本市市区和县城规划区内已成片开发、市政公用设施和公共设施基本具备的区域，具体范围分别由市、县级人民政府根据实际建设情况划定。
本法规术语与完整定义的双向比对
-/
def check_489506208185_59 : Rule :=
  ⟨"城市建成区", "本市市区和县城规划区内已成片开发、市政公用设施和公共设施基本具备的区域，具体范围分别由市、县级人民政府根据实际建设情况划定"⟩
theorem rule_489506208185_59 (e : Review) :
    assess check_489506208185_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_489506208185_59.term = .yes ∧
      ((e.description check_489506208185_59.meaning = .yes ∧ e.usage check_489506208185_59.term = .no) ∨
       (e.description check_489506208185_59.meaning = .no ∧ e.usage check_489506208185_59.term = .yes)) :=
  conflict_iff check_489506208185_59 e
example : tests check_489506208185_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
