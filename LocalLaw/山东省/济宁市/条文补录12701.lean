import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三条（节选）　本条例所称农村人居环境治理，是指对农村人居环境进行规划、建设、管护、服务、监督等活动，主要包括村庄的生活垃圾治理、生活污水治理、厕所粪污治理、村容村貌治理等方面。
本法规术语与完整定义的双向比对
-/
def check_83908b107ac3_3 : Rule :=
  ⟨"农村人居环境治理", "对农村人居环境进行规划、建设、管护、服务、监督等活动，主要包括村庄的生活垃圾治理、生活污水治理、厕所粪污治理、村容村貌治理等方面"⟩
theorem rule_83908b107ac3_3 (e : Review) :
    assess check_83908b107ac3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_83908b107ac3_3.term = .yes ∧
      ((e.description check_83908b107ac3_3.meaning = .yes ∧ e.usage check_83908b107ac3_3.term = .no) ∨
       (e.description check_83908b107ac3_3.meaning = .no ∧ e.usage check_83908b107ac3_3.term = .yes)) :=
  conflict_iff check_83908b107ac3_3 e
example : tests check_83908b107ac3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
