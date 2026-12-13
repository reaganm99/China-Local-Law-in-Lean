import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第三条（节选）　本条例所称新疆黑蜂是指经过长期自然杂交和人工选育后，逐渐形成的主要分布于伊犁哈萨克自治州尼勒克县的蜜蜂地方品种。
地方用语在完整释义下的个案归类
-/
def check_08700f950505_3 : Rule :=
  ⟨"新疆黑蜂", "经过长期自然杂交和人工选育后，逐渐形成的主要分布于伊犁哈萨克自治州尼勒克县的蜜蜂地方品种"⟩
theorem rule_08700f950505_3 (e : Review) :
    assess check_08700f950505_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_08700f950505_3.term = .yes ∧
      ((e.description check_08700f950505_3.meaning = .yes ∧ e.usage check_08700f950505_3.term = .no) ∨
       (e.description check_08700f950505_3.meaning = .no ∧ e.usage check_08700f950505_3.term = .yes)) :=
  conflict_iff check_08700f950505_3 e
example : tests check_08700f950505_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
