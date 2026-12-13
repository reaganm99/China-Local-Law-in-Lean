import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第三十二条（节选）　本条例所称病媒生物，是指导致人或动物生理机能发生病变的媒介生物，主要包括老鼠、蚊子、苍蝇、蟑螂、臭虫等。
地方用语在完整释义下的个案归类
-/
def check_3f81fb051c07_32 : Rule :=
  ⟨"病媒生物", "导致人或动物生理机能发生病变的媒介生物，主要包括老鼠、蚊子、苍蝇、蟑螂、臭虫等"⟩
theorem rule_3f81fb051c07_32 (e : Review) :
    assess check_3f81fb051c07_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f81fb051c07_32.term = .yes ∧
      ((e.description check_3f81fb051c07_32.meaning = .yes ∧ e.usage check_3f81fb051c07_32.term = .no) ∨
       (e.description check_3f81fb051c07_32.meaning = .no ∧ e.usage check_3f81fb051c07_32.term = .yes)) :=
  conflict_iff check_3f81fb051c07_32 e
example : tests check_3f81fb051c07_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
