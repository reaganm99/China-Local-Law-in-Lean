import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三条（节选）　本条例所称见义勇为行为，是指为保护国家利益、集体利益或者他人的人身、财产安全，制止违法犯罪、协助有关机关打击违法犯罪活动或者抢险救灾的行为。
地方文件明列术语与完整释义
-/
def check_9d688e19a9fb_3 : Rule :=
  ⟨"见义勇为行为", "为保护国家利益、集体利益或者他人的人身、财产安全，制止违法犯罪、协助有关机关打击违法犯罪活动或者抢险救灾的行为"⟩
theorem rule_9d688e19a9fb_3 (e : Review) :
    assess check_9d688e19a9fb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9d688e19a9fb_3.term = .yes ∧
      ((e.description check_9d688e19a9fb_3.meaning = .yes ∧ e.usage check_9d688e19a9fb_3.term = .no) ∨
       (e.description check_9d688e19a9fb_3.meaning = .no ∧ e.usage check_9d688e19a9fb_3.term = .yes)) :=
  conflict_iff check_9d688e19a9fb_3 e
example : tests check_9d688e19a9fb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
