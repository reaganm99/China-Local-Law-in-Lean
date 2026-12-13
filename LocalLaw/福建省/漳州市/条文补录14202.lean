import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第三条（节选）　本规定所称市容和环境卫生“门前三包”，是指责任人对责任区范围内的市容市貌、环境卫生、绿化亮化履行相应的责任要求。
本法规术语与完整定义的双向比对
-/
def check_9f76b7a09ac8_3 : Rule :=
  ⟨"市容和环境卫生“门前三包”", "责任人对责任区范围内的市容市貌、环境卫生、绿化亮化履行相应的责任要求"⟩
theorem rule_9f76b7a09ac8_3 (e : Review) :
    assess check_9f76b7a09ac8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9f76b7a09ac8_3.term = .yes ∧
      ((e.description check_9f76b7a09ac8_3.meaning = .yes ∧ e.usage check_9f76b7a09ac8_3.term = .no) ∨
       (e.description check_9f76b7a09ac8_3.meaning = .no ∧ e.usage check_9f76b7a09ac8_3.term = .yes)) :=
  conflict_iff check_9f76b7a09ac8_3 e
example : tests check_9f76b7a09ac8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
