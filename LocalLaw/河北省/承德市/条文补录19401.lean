import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第三条（节选）　道路停车泊位是指在城市道路上依法设置的机动车临时停放场地。
条内完整释义与用语一致性
-/
def check_7715a93d7ca0_3 : Rule :=
  ⟨"道路停车泊位", "在城市道路上依法设置的机动车临时停放场地"⟩
theorem rule_7715a93d7ca0_3 (e : Review) :
    assess check_7715a93d7ca0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7715a93d7ca0_3.term = .yes ∧
      ((e.description check_7715a93d7ca0_3.meaning = .yes ∧ e.usage check_7715a93d7ca0_3.term = .no) ∨
       (e.description check_7715a93d7ca0_3.meaning = .no ∧ e.usage check_7715a93d7ca0_3.term = .yes)) :=
  conflict_iff check_7715a93d7ca0_3 e
example : tests check_7715a93d7ca0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
