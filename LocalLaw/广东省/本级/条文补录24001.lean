import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第四十一条（节选）　（一）城市绿地，是指城市中以植被为主要形态，并对生态、游憩、景观、防护具有积极作用的各类绿地的总称。
地方文件明列术语与完整释义
-/
def check_1048d414593e_41 : Rule :=
  ⟨"城市绿地", "城市中以植被为主要形态，并对生态、游憩、景观、防护具有积极作用的各类绿地的总称"⟩
theorem rule_1048d414593e_41 (e : Review) :
    assess check_1048d414593e_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1048d414593e_41.term = .yes ∧
      ((e.description check_1048d414593e_41.meaning = .yes ∧ e.usage check_1048d414593e_41.term = .no) ∨
       (e.description check_1048d414593e_41.meaning = .no ∧ e.usage check_1048d414593e_41.term = .yes)) :=
  conflict_iff check_1048d414593e_41 e
example : tests check_1048d414593e_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第六十二条（节选）　（一）工资，是指用人单位基于劳动关系，按照劳动者提供劳动的数量和质量，以货币形式支付给劳动者本人的全部劳动报酬。
地方文件明列术语与完整释义
-/
def check_f9550d03b971_62 : Rule :=
  ⟨"工资", "用人单位基于劳动关系，按照劳动者提供劳动的数量和质量，以货币形式支付给劳动者本人的全部劳动报酬"⟩
theorem rule_f9550d03b971_62 (e : Review) :
    assess check_f9550d03b971_62 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f9550d03b971_62.term = .yes ∧
      ((e.description check_f9550d03b971_62.meaning = .yes ∧ e.usage check_f9550d03b971_62.term = .no) ∨
       (e.description check_f9550d03b971_62.meaning = .no ∧ e.usage check_f9550d03b971_62.term = .yes)) :=
  conflict_iff check_f9550d03b971_62 e
example : tests check_f9550d03b971_62 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
