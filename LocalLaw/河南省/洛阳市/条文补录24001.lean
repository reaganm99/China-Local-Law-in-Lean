import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四十九条（节选）　（一）历史城区，是指城镇中能体现其历史发展过程或者其一发展时期风貌的地区，涵盖一般通称的古城区和老城区。
地方文件明列术语与完整释义
-/
def check_1729a8f7a203_49 : Rule :=
  ⟨"历史城区", "城镇中能体现其历史发展过程或者其一发展时期风貌的地区，涵盖一般通称的古城区和老城区"⟩
theorem rule_1729a8f7a203_49 (e : Review) :
    assess check_1729a8f7a203_49 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1729a8f7a203_49.term = .yes ∧
      ((e.description check_1729a8f7a203_49.meaning = .yes ∧ e.usage check_1729a8f7a203_49.term = .no) ∨
       (e.description check_1729a8f7a203_49.meaning = .no ∧ e.usage check_1729a8f7a203_49.term = .yes)) :=
  conflict_iff check_1729a8f7a203_49 e
example : tests check_1729a8f7a203_49 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
