import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第三条（节选）　本条例所称农村牧区公路，是指纳入农村牧区公路规划并按照公路工程技术标准修建的县道、乡道、村道及其附属设施，包括公路桥梁、隧道和渡口。
本法规术语与完整定义的双向比对
-/
def check_96b796410faf_3 : Rule :=
  ⟨"农村牧区公路", "纳入农村牧区公路规划并按照公路工程技术标准修建的县道、乡道、村道及其附属设施，包括公路桥梁、隧道和渡口"⟩
theorem rule_96b796410faf_3 (e : Review) :
    assess check_96b796410faf_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_96b796410faf_3.term = .yes ∧
      ((e.description check_96b796410faf_3.meaning = .yes ∧ e.usage check_96b796410faf_3.term = .no) ∨
       (e.description check_96b796410faf_3.meaning = .no ∧ e.usage check_96b796410faf_3.term = .yes)) :=
  conflict_iff check_96b796410faf_3 e
example : tests check_96b796410faf_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第四十条（节选）　本条例所称搬运装卸是指在车站、港口、货场和厂矿等货物集散场所进行的为运输车辆搬运装卸货物的作业。
本法规术语与完整定义的双向比对
-/
def check_71cb0ec0684f_40 : Rule :=
  ⟨"搬运装卸", "在车站、港口、货场和厂矿等货物集散场所进行的为运输车辆搬运装卸货物的作业"⟩
theorem rule_71cb0ec0684f_40 (e : Review) :
    assess check_71cb0ec0684f_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_71cb0ec0684f_40.term = .yes ∧
      ((e.description check_71cb0ec0684f_40.meaning = .yes ∧ e.usage check_71cb0ec0684f_40.term = .no) ∨
       (e.description check_71cb0ec0684f_40.meaning = .no ∧ e.usage check_71cb0ec0684f_40.term = .yes)) :=
  conflict_iff check_71cb0ec0684f_40 e
example : tests check_71cb0ec0684f_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
