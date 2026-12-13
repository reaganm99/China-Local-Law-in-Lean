import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二条（节选）　本条例所称的爱国卫生工作是指由人民政府组织领导，全民参与，以强化公共卫生意识，恪守公共卫生秩序，减少健康危害因素，预防和控制疾病，改善和美化卫生环境，提高全民卫生素养和健康水平为目的的社会卫生活动。
地方用语在完整释义下的个案归类
-/
def check_a3af22f897c6_2 : Rule :=
  ⟨"爱国卫生工作", "由人民政府组织领导，全民参与，以强化公共卫生意识，恪守公共卫生秩序，减少健康危害因素，预防和控制疾病，改善和美化卫生环境，提高全民卫生素养和健康水平为目的的社会卫生活动"⟩
theorem rule_a3af22f897c6_2 (e : Review) :
    assess check_a3af22f897c6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a3af22f897c6_2.term = .yes ∧
      ((e.description check_a3af22f897c6_2.meaning = .yes ∧ e.usage check_a3af22f897c6_2.term = .no) ∨
       (e.description check_a3af22f897c6_2.meaning = .no ∧ e.usage check_a3af22f897c6_2.term = .yes)) :=
  conflict_iff check_a3af22f897c6_2 e
example : tests check_a3af22f897c6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
