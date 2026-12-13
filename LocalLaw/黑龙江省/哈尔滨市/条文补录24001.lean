import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第二十四条（节选）　（一）雷电灾害，是指因直击雷、雷电感应、雷电波侵入、雷击电磁脉冲等造成的人员伤亡、财产损失。
地方文件明列术语与完整释义
-/
def check_3f0691cf53a6_24 : Rule :=
  ⟨"雷电灾害", "因直击雷、雷电感应、雷电波侵入、雷击电磁脉冲等造成的人员伤亡、财产损失"⟩
theorem rule_3f0691cf53a6_24 (e : Review) :
    assess check_3f0691cf53a6_24 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f0691cf53a6_24.term = .yes ∧
      ((e.description check_3f0691cf53a6_24.meaning = .yes ∧ e.usage check_3f0691cf53a6_24.term = .no) ∨
       (e.description check_3f0691cf53a6_24.meaning = .no ∧ e.usage check_3f0691cf53a6_24.term = .yes)) :=
  conflict_iff check_3f0691cf53a6_24 e
example : tests check_3f0691cf53a6_24 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
