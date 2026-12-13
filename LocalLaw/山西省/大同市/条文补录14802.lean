import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二条（节选）　本条例所称再生资源，是指在社会生产、流通和生活消费过程中产生的，已经失去原有全部或部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物。
本法规术语与完整定义的双向比对
-/
def check_b32ac3500a45_2 : Rule :=
  ⟨"再生资源", "在社会生产、流通和生活消费过程中产生的，已经失去原有全部或部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物"⟩
theorem rule_b32ac3500a45_2 (e : Review) :
    assess check_b32ac3500a45_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b32ac3500a45_2.term = .yes ∧
      ((e.description check_b32ac3500a45_2.meaning = .yes ∧ e.usage check_b32ac3500a45_2.term = .no) ∨
       (e.description check_b32ac3500a45_2.meaning = .no ∧ e.usage check_b32ac3500a45_2.term = .yes)) :=
  conflict_iff check_b32ac3500a45_2 e
example : tests check_b32ac3500a45_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
