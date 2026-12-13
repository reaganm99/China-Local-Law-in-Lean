import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《金华市无偿施救规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
原文节选
第二条（节选）　本规定所称无偿施救，是指没有法定的或者约定的义务，为保护国家利益、集体利益、社会公共利益或者他人的人身、财产安全，自愿无偿对遭遇危险的人身、财产实施紧急施救的行为。
地方用语在完整释义下的个案归类
-/
def check_e03528d0807d_2 : Rule :=
  ⟨"无偿施救", "没有法定的或者约定的义务，为保护国家利益、集体利益、社会公共利益或者他人的人身、财产安全，自愿无偿对遭遇危险的人身、财产实施紧急施救的行为"⟩
theorem rule_e03528d0807d_2 (e : Review) :
    assess check_e03528d0807d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e03528d0807d_2.term = .yes ∧
      ((e.description check_e03528d0807d_2.meaning = .yes ∧ e.usage check_e03528d0807d_2.term = .no) ∨
       (e.description check_e03528d0807d_2.meaning = .no ∧ e.usage check_e03528d0807d_2.term = .yes)) :=
  conflict_iff check_e03528d0807d_2 e
example : tests check_e03528d0807d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
