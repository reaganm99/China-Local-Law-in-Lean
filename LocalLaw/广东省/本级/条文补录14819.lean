import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三条（节选）　本条例所称农村公路是指纳入农村公路规划并按照公路工程技术标准修建的县道、乡道和村道及其附属设施，以及经省人民政府交通运输主管部门认定并纳入统计年报里程的公路，包括公路桥梁、隧道和渡口。
本法规术语与完整定义的双向比对
-/
def check_03304b9e1c24_3 : Rule :=
  ⟨"农村公路", "纳入农村公路规划并按照公路工程技术标准修建的县道、乡道和村道及其附属设施，以及经省人民政府交通运输主管部门认定并纳入统计年报里程的公路，包括公路桥梁、隧道和渡口"⟩
theorem rule_03304b9e1c24_3 (e : Review) :
    assess check_03304b9e1c24_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_03304b9e1c24_3.term = .yes ∧
      ((e.description check_03304b9e1c24_3.meaning = .yes ∧ e.usage check_03304b9e1c24_3.term = .no) ∨
       (e.description check_03304b9e1c24_3.meaning = .no ∧ e.usage check_03304b9e1c24_3.term = .yes)) :=
  conflict_iff check_03304b9e1c24_3 e
example : tests check_03304b9e1c24_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第六十六条（节选）　本办法所称律师助理，是指辩护、代理律师所在律师事务所的其他律师和申请律师执业人员。
本法规术语与完整定义的双向比对
-/
def check_3f7309f9e04f_66 : Rule :=
  ⟨"律师助理", "辩护、代理律师所在律师事务所的其他律师和申请律师执业人员"⟩
theorem rule_3f7309f9e04f_66 (e : Review) :
    assess check_3f7309f9e04f_66 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f7309f9e04f_66.term = .yes ∧
      ((e.description check_3f7309f9e04f_66.meaning = .yes ∧ e.usage check_3f7309f9e04f_66.term = .no) ∨
       (e.description check_3f7309f9e04f_66.meaning = .no ∧ e.usage check_3f7309f9e04f_66.term = .yes)) :=
  conflict_iff check_3f7309f9e04f_66 e
example : tests check_3f7309f9e04f_66 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
