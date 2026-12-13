import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第三十五条（节选）　本条例所称原批准的采矿权人合法权益是指合法的采矿权、财产权、地热资源开采方式和经营管理模式。
本法规术语与完整定义的双向比对
-/
def check_6e79316bbad8_35 : Rule :=
  ⟨"原批准的采矿权人合法权益", "合法的采矿权、财产权、地热资源开采方式和经营管理模式"⟩
theorem rule_6e79316bbad8_35 (e : Review) :
    assess check_6e79316bbad8_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6e79316bbad8_35.term = .yes ∧
      ((e.description check_6e79316bbad8_35.meaning = .yes ∧ e.usage check_6e79316bbad8_35.term = .no) ∨
       (e.description check_6e79316bbad8_35.meaning = .no ∧ e.usage check_6e79316bbad8_35.term = .yes)) :=
  conflict_iff check_6e79316bbad8_35 e
example : tests check_6e79316bbad8_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二条（节选）　本条例所称蔬菜基地，是指市人民政府根据城镇人口对蔬菜的需求而确定的常年用于商品蔬菜生产的耕地和蔬菜科研、良种繁育的场地以及配套基础设施用地。
本法规术语与完整定义的双向比对
-/
def check_3da03c6a3dc5_2 : Rule :=
  ⟨"蔬菜基地", "市人民政府根据城镇人口对蔬菜的需求而确定的常年用于商品蔬菜生产的耕地和蔬菜科研、良种繁育的场地以及配套基础设施用地"⟩
theorem rule_3da03c6a3dc5_2 (e : Review) :
    assess check_3da03c6a3dc5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3da03c6a3dc5_2.term = .yes ∧
      ((e.description check_3da03c6a3dc5_2.meaning = .yes ∧ e.usage check_3da03c6a3dc5_2.term = .no) ∨
       (e.description check_3da03c6a3dc5_2.meaning = .no ∧ e.usage check_3da03c6a3dc5_2.term = .yes)) :=
  conflict_iff check_3da03c6a3dc5_2 e
example : tests check_3da03c6a3dc5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
