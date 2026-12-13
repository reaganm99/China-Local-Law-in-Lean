import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第三条（节选）　本条例所称平原天然林，是指分布在平原地区的原始林、次生林；
地方文件明列术语与完整释义
-/
def check_4bcab60e3e1d_3 : Rule :=
  ⟨"平原天然林", "分布在平原地区的原始林、次生林"⟩
theorem rule_4bcab60e3e1d_3 (e : Review) :
    assess check_4bcab60e3e1d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4bcab60e3e1d_3.term = .yes ∧
      ((e.description check_4bcab60e3e1d_3.meaning = .yes ∧ e.usage check_4bcab60e3e1d_3.term = .no) ∨
       (e.description check_4bcab60e3e1d_3.meaning = .no ∧ e.usage check_4bcab60e3e1d_3.term = .yes)) :=
  conflict_iff check_4bcab60e3e1d_3 e
example : tests check_4bcab60e3e1d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
