import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第三十条（节选）　碘缺乏危害是指由自然环境（水、土壤等）缺碘、人体摄碘不足所引起的地方性甲状腺肿、地方性克汀病和儿童智力发育的潜在性损伤。
条内完整释义与用语一致性
-/
def check_b01f28c022a5_30 : Rule :=
  ⟨"碘缺乏危害", "由自然环境（水、土壤等）缺碘、人体摄碘不足所引起的地方性甲状腺肿、地方性克汀病和儿童智力发育的潜在性损伤"⟩
theorem rule_b01f28c022a5_30 (e : Review) :
    assess check_b01f28c022a5_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b01f28c022a5_30.term = .yes ∧
      ((e.description check_b01f28c022a5_30.meaning = .yes ∧ e.usage check_b01f28c022a5_30.term = .no) ∨
       (e.description check_b01f28c022a5_30.meaning = .no ∧ e.usage check_b01f28c022a5_30.term = .yes)) :=
  conflict_iff check_b01f28c022a5_30 e
example : tests check_b01f28c022a5_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
