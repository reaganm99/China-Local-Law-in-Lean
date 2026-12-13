import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第二条（节选）　本条例所称城市供热（以下简称供热）是指在市区内冬季燃煤采暖的集中、分散锅炉供热以及用油、电、燃气等其他方式的供热。
地方用语在完整释义下的个案归类
-/
def check_8169b94bbb00_2 : Rule :=
  ⟨"城市供热（以下简称供热）", "在市区内冬季燃煤采暖的集中、分散锅炉供热以及用油、电、燃气等其他方式的供热"⟩
theorem rule_8169b94bbb00_2 (e : Review) :
    assess check_8169b94bbb00_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8169b94bbb00_2.term = .yes ∧
      ((e.description check_8169b94bbb00_2.meaning = .yes ∧ e.usage check_8169b94bbb00_2.term = .no) ∨
       (e.description check_8169b94bbb00_2.meaning = .no ∧ e.usage check_8169b94bbb00_2.term = .yes)) :=
  conflict_iff check_8169b94bbb00_2 e
example : tests check_8169b94bbb00_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
