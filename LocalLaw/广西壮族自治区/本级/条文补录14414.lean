import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十六条（节选）　本条例所称旅馆，是指按日或者按小时计价收费向社会公众提供住宿服务的经营场所，包括宾馆、饭店、旅馆（店）、客栈、招待所、培训中心、度假村、公寓式酒店等。
本法规术语与完整定义的双向比对
-/
def check_a57812cb04a6_36 : Rule :=
  ⟨"旅馆", "按日或者按小时计价收费向社会公众提供住宿服务的经营场所，包括宾馆、饭店、旅馆（店）、客栈、招待所、培训中心、度假村、公寓式酒店等"⟩
theorem rule_a57812cb04a6_36 (e : Review) :
    assess check_a57812cb04a6_36 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a57812cb04a6_36.term = .yes ∧
      ((e.description check_a57812cb04a6_36.meaning = .yes ∧ e.usage check_a57812cb04a6_36.term = .no) ∨
       (e.description check_a57812cb04a6_36.meaning = .no ∧ e.usage check_a57812cb04a6_36.term = .yes)) :=
  conflict_iff check_a57812cb04a6_36 e
example : tests check_a57812cb04a6_36 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
