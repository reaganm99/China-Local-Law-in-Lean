import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第五十八条（节选）　（二）与使用安全相关的设计，是指电梯的设置、选型、供配电等;
地方文件明列术语与完整释义
-/
def check_67190466cbb5_58 : Rule :=
  ⟨"与使用安全相关的设计", "电梯的设置、选型、供配电等"⟩
theorem rule_67190466cbb5_58 (e : Review) :
    assess check_67190466cbb5_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_67190466cbb5_58.term = .yes ∧
      ((e.description check_67190466cbb5_58.meaning = .yes ∧ e.usage check_67190466cbb5_58.term = .no) ∨
       (e.description check_67190466cbb5_58.meaning = .no ∧ e.usage check_67190466cbb5_58.term = .yes)) :=
  conflict_iff check_67190466cbb5_58 e
example : tests check_67190466cbb5_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
