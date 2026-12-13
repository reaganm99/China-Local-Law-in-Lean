import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第三条（节选）　本条例所称诉求人，是指通过热线提出咨询、求助、投诉、举报、意见建议等事项的自然人、法人或者非法人组织。
本法规术语与完整定义的双向比对
-/
def check_fab52d7cb7af_3 : Rule :=
  ⟨"诉求人", "通过热线提出咨询、求助、投诉、举报、意见建议等事项的自然人、法人或者非法人组织"⟩
theorem rule_fab52d7cb7af_3 (e : Review) :
    assess check_fab52d7cb7af_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fab52d7cb7af_3.term = .yes ∧
      ((e.description check_fab52d7cb7af_3.meaning = .yes ∧ e.usage check_fab52d7cb7af_3.term = .no) ∨
       (e.description check_fab52d7cb7af_3.meaning = .no ∧ e.usage check_fab52d7cb7af_3.term = .yes)) :=
  conflict_iff check_fab52d7cb7af_3 e
example : tests check_fab52d7cb7af_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
