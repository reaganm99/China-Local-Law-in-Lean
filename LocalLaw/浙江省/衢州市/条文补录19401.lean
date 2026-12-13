import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第五十四条（节选）　一园是指钱江源国家公园。
条内完整释义与用语一致性
-/
def check_6479b605db2b_54 : Rule :=
  ⟨"一园", "钱江源国家公园"⟩
theorem rule_6479b605db2b_54 (e : Review) :
    assess check_6479b605db2b_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6479b605db2b_54.term = .yes ∧
      ((e.description check_6479b605db2b_54.meaning = .yes ∧ e.usage check_6479b605db2b_54.term = .no) ∨
       (e.description check_6479b605db2b_54.meaning = .no ∧ e.usage check_6479b605db2b_54.term = .yes)) :=
  conflict_iff check_6479b605db2b_54 e
example : tests check_6479b605db2b_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
