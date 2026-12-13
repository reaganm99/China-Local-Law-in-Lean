import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三条（节选）　本条例所称规范性文件，是指在本行政区域内有关国家机关等制定的涉及公民、法人和其他组织的权利、义务，具有普遍约束力，可以反复适用的文件。
本法规术语与完整定义的双向比对
-/
def check_e2d3e0481cbb_3 : Rule :=
  ⟨"规范性文件", "在本行政区域内有关国家机关等制定的涉及公民、法人和其他组织的权利、义务，具有普遍约束力，可以反复适用的文件"⟩
theorem rule_e2d3e0481cbb_3 (e : Review) :
    assess check_e2d3e0481cbb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e2d3e0481cbb_3.term = .yes ∧
      ((e.description check_e2d3e0481cbb_3.meaning = .yes ∧ e.usage check_e2d3e0481cbb_3.term = .no) ∨
       (e.description check_e2d3e0481cbb_3.meaning = .no ∧ e.usage check_e2d3e0481cbb_3.term = .yes)) :=
  conflict_iff check_e2d3e0481cbb_3 e
example : tests check_e2d3e0481cbb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
