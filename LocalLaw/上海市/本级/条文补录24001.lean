import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二条（节选）　本条例所称遗体捐献，是指自然人生前采用书面或者订立遗嘱的形式自愿表示在死亡后，由其执行人将遗体的全部或者部分捐献给医学科学事业的行为，以及生前未表示是否捐献意愿的自然人死亡后，由其配偶、成年子女、父母以书面形式共同决定将遗体的全部或者部分捐献给医学科学事业的行为。
地方文件明列术语与完整释义
-/
def check_ab8a3b0368e8_2 : Rule :=
  ⟨"遗体捐献", "自然人生前采用书面或者订立遗嘱的形式自愿表示在死亡后，由其执行人将遗体的全部或者部分捐献给医学科学事业的行为，以及生前未表示是否捐献意愿的自然人死亡后，由其配偶、成年子女、父母以书面形式共同决定将遗体的全部或者部分捐献给医学科学事业的行为"⟩
theorem rule_ab8a3b0368e8_2 (e : Review) :
    assess check_ab8a3b0368e8_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab8a3b0368e8_2.term = .yes ∧
      ((e.description check_ab8a3b0368e8_2.meaning = .yes ∧ e.usage check_ab8a3b0368e8_2.term = .no) ∨
       (e.description check_ab8a3b0368e8_2.meaning = .no ∧ e.usage check_ab8a3b0368e8_2.term = .yes)) :=
  conflict_iff check_ab8a3b0368e8_2 e
example : tests check_ab8a3b0368e8_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
