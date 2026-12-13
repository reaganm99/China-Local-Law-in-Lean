import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第六十三条（节选）　本条例所称重大新兴产业基地，是指在相对集中的区域，汇集产业配套完备、创新优势突出、区域特色明显、规模效益显著的产业集群。
本法规术语与完整定义的双向比对
-/
def check_7e7f5cd456b2_63 : Rule :=
  ⟨"重大新兴产业基地", "在相对集中的区域，汇集产业配套完备、创新优势突出、区域特色明显、规模效益显著的产业集群"⟩
theorem rule_7e7f5cd456b2_63 (e : Review) :
    assess check_7e7f5cd456b2_63 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7e7f5cd456b2_63.term = .yes ∧
      ((e.description check_7e7f5cd456b2_63.meaning = .yes ∧ e.usage check_7e7f5cd456b2_63.term = .no) ∨
       (e.description check_7e7f5cd456b2_63.meaning = .no ∧ e.usage check_7e7f5cd456b2_63.term = .yes)) :=
  conflict_iff check_7e7f5cd456b2_63 e
example : tests check_7e7f5cd456b2_63 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二条（节选）　本条例所称农村能源建设是指农村能源的开发利用和农村有关节能技术的推广应用。
本法规术语与完整定义的双向比对
-/
def check_4d620c48defe_2 : Rule :=
  ⟨"农村能源建设", "农村能源的开发利用和农村有关节能技术的推广应用"⟩
theorem rule_4d620c48defe_2 (e : Review) :
    assess check_4d620c48defe_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d620c48defe_2.term = .yes ∧
      ((e.description check_4d620c48defe_2.meaning = .yes ∧ e.usage check_4d620c48defe_2.term = .no) ∨
       (e.description check_4d620c48defe_2.meaning = .no ∧ e.usage check_4d620c48defe_2.term = .yes)) :=
  conflict_iff check_4d620c48defe_2 e
example : tests check_4d620c48defe_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
