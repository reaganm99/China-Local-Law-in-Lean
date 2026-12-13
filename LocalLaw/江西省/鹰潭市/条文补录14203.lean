import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第四十二条（节选）　本条例所称管委会是指鹰潭市龙虎山风景名胜区管委会、鹰潭高新技术产业开发区管委会、鹰潭市信江新区管委会。
本法规术语与完整定义的双向比对
-/
def check_b61346a612a5_42 : Rule :=
  ⟨"管委会", "鹰潭市龙虎山风景名胜区管委会、鹰潭高新技术产业开发区管委会、鹰潭市信江新区管委会"⟩
theorem rule_b61346a612a5_42 (e : Review) :
    assess check_b61346a612a5_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b61346a612a5_42.term = .yes ∧
      ((e.description check_b61346a612a5_42.meaning = .yes ∧ e.usage check_b61346a612a5_42.term = .no) ∨
       (e.description check_b61346a612a5_42.meaning = .no ∧ e.usage check_b61346a612a5_42.term = .yes)) :=
  conflict_iff check_b61346a612a5_42 e
example : tests check_b61346a612a5_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
