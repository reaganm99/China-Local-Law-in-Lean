import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第六十九条（节选）　本条例所称公共供水，是指公共供水单位以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水。
本法规术语与完整定义的双向比对
-/
def check_dd076b7da067_69 : Rule :=
  ⟨"公共供水", "公共供水单位以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水"⟩
theorem rule_dd076b7da067_69 (e : Review) :
    assess check_dd076b7da067_69 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dd076b7da067_69.term = .yes ∧
      ((e.description check_dd076b7da067_69.meaning = .yes ∧ e.usage check_dd076b7da067_69.term = .no) ∨
       (e.description check_dd076b7da067_69.meaning = .no ∧ e.usage check_dd076b7da067_69.term = .yes)) :=
  conflict_iff check_dd076b7da067_69 e
example : tests check_dd076b7da067_69 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三条（节选）　本条例所称燃气企业，是指燃气经营企业。
本法规术语与完整定义的双向比对
-/
def check_7ab5320e6888_3 : Rule :=
  ⟨"燃气企业", "燃气经营企业"⟩
theorem rule_7ab5320e6888_3 (e : Review) :
    assess check_7ab5320e6888_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7ab5320e6888_3.term = .yes ∧
      ((e.description check_7ab5320e6888_3.meaning = .yes ∧ e.usage check_7ab5320e6888_3.term = .no) ∨
       (e.description check_7ab5320e6888_3.meaning = .no ∧ e.usage check_7ab5320e6888_3.term = .yes)) :=
  conflict_iff check_7ab5320e6888_3 e
example : tests check_7ab5320e6888_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
