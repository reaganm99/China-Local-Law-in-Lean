import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三条（节选）　本条例所称急危重症患者，是指其症状、体征、疾病符合国家规定的急危重伤病标准，若不及时救治，病情可能加重甚至危及生命的患者。
地方用语在完整释义下的个案归类
-/
def check_a3808cc90842_3 : Rule :=
  ⟨"急危重症患者", "其症状、体征、疾病符合国家规定的急危重伤病标准，若不及时救治，病情可能加重甚至危及生命的患者"⟩
theorem rule_a3808cc90842_3 (e : Review) :
    assess check_a3808cc90842_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a3808cc90842_3.term = .yes ∧
      ((e.description check_a3808cc90842_3.meaning = .yes ∧ e.usage check_a3808cc90842_3.term = .no) ∨
       (e.description check_a3808cc90842_3.meaning = .no ∧ e.usage check_a3808cc90842_3.term = .yes)) :=
  conflict_iff check_a3808cc90842_3 e
example : tests check_a3808cc90842_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
