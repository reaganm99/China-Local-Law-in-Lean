import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三条（节选）　本条例所称节能，是指加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，减少从能源生产到消费各个环节中的损失和浪费，更加有效、合理地利用能源。
本法规术语与完整定义的双向比对
-/
def check_8cf206011961_3 : Rule :=
  ⟨"节能", "加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，减少从能源生产到消费各个环节中的损失和浪费，更加有效、合理地利用能源"⟩
theorem rule_8cf206011961_3 (e : Review) :
    assess check_8cf206011961_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8cf206011961_3.term = .yes ∧
      ((e.description check_8cf206011961_3.meaning = .yes ∧ e.usage check_8cf206011961_3.term = .no) ∨
       (e.description check_8cf206011961_3.meaning = .no ∧ e.usage check_8cf206011961_3.term = .yes)) :=
  conflict_iff check_8cf206011961_3 e
example : tests check_8cf206011961_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
