import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第三十条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，从源头减排、过程控制、系统治理着手，综合采用渗、滞、蓄、净、用、排等技术措施，有效控制雨水径流、面源污染，减少城市开发建设行为对原有自然水文特征和生态环境造成的破坏，实现自然积存、自然渗透、自然净化的城市发展方式。
本法规术语与完整定义的双向比对
-/
def check_28e0f18d3994_30 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，从源头减排、过程控制、系统治理着手，综合采用渗、滞、蓄、净、用、排等技术措施，有效控制雨水径流、面源污染，减少城市开发建设行为对原有自然水文特征和生态环境造成的破坏，实现自然积存、自然渗透、自然净化的城市发展方式"⟩
theorem rule_28e0f18d3994_30 (e : Review) :
    assess check_28e0f18d3994_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_28e0f18d3994_30.term = .yes ∧
      ((e.description check_28e0f18d3994_30.meaning = .yes ∧ e.usage check_28e0f18d3994_30.term = .no) ∨
       (e.description check_28e0f18d3994_30.meaning = .no ∧ e.usage check_28e0f18d3994_30.term = .yes)) :=
  conflict_iff check_28e0f18d3994_30 e
example : tests check_28e0f18d3994_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
