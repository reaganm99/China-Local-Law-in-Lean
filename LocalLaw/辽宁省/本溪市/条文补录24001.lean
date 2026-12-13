import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三条（节选）　本条例所称生态立市是指，以环境保护和治理为前提、以绿色产业为支撑、以改革创新为动力、以绿色生活为基础、以全民参与为保障，保护辽东绿色生态屏障，实现生产发展、生活富裕、生态良好，建设生态山城、美丽本溪。
地方文件明列术语与完整释义
-/
def check_bc8565d3c73d_3 : Rule :=
  ⟨"生态立市", "，以环境保护和治理为前提、以绿色产业为支撑、以改革创新为动力、以绿色生活为基础、以全民参与为保障，保护辽东绿色生态屏障，实现生产发展、生活富裕、生态良好，建设生态山城、美丽本溪"⟩
theorem rule_bc8565d3c73d_3 (e : Review) :
    assess check_bc8565d3c73d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bc8565d3c73d_3.term = .yes ∧
      ((e.description check_bc8565d3c73d_3.meaning = .yes ∧ e.usage check_bc8565d3c73d_3.term = .no) ∨
       (e.description check_bc8565d3c73d_3.meaning = .no ∧ e.usage check_bc8565d3c73d_3.term = .yes)) :=
  conflict_iff check_bc8565d3c73d_3 e
example : tests check_bc8565d3c73d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
