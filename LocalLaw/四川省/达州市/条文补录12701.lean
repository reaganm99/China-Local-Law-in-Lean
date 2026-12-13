import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三条（节选）　本条例所称传统村落是指形成年代久远，拥有物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、社会、经济价值，能较完整体现传统风貌和地域文化特色，并列入达州市传统村落名录的村落（院落）。
本法规术语与完整定义的双向比对
-/
def check_d2db3588535e_3 : Rule :=
  ⟨"传统村落", "形成年代久远，拥有物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、社会、经济价值，能较完整体现传统风貌和地域文化特色，并列入达州市传统村落名录的村落（院落）"⟩
theorem rule_d2db3588535e_3 (e : Review) :
    assess check_d2db3588535e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2db3588535e_3.term = .yes ∧
      ((e.description check_d2db3588535e_3.meaning = .yes ∧ e.usage check_d2db3588535e_3.term = .no) ∨
       (e.description check_d2db3588535e_3.meaning = .no ∧ e.usage check_d2db3588535e_3.term = .yes)) :=
  conflict_iff check_d2db3588535e_3 e
example : tests check_d2db3588535e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
