import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第三条（节选）　本条例所称河湖长制，是指落实河湖管理保护属地责任，建立分级分段负责本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
本法规术语与完整定义的双向比对
-/
def check_b1d9a93b99b6_3 : Rule :=
  ⟨"河湖长制", "落实河湖管理保护属地责任，建立分级分段负责本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_b1d9a93b99b6_3 (e : Review) :
    assess check_b1d9a93b99b6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b1d9a93b99b6_3.term = .yes ∧
      ((e.description check_b1d9a93b99b6_3.meaning = .yes ∧ e.usage check_b1d9a93b99b6_3.term = .no) ∨
       (e.description check_b1d9a93b99b6_3.meaning = .no ∧ e.usage check_b1d9a93b99b6_3.term = .yes)) :=
  conflict_iff check_b1d9a93b99b6_3 e
example : tests check_b1d9a93b99b6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二条（节选）　本条例所称的水源涵养，是指以养护水资源，调节水文状况，提升生态系统水分保持能力，改善水环境质量为目的而实施的恢复植被、保持水土、防治污染等活动。
本法规术语与完整定义的双向比对
-/
def check_29d50d881d55_2 : Rule :=
  ⟨"水源涵养", "以养护水资源，调节水文状况，提升生态系统水分保持能力，改善水环境质量为目的而实施的恢复植被、保持水土、防治污染等活动"⟩
theorem rule_29d50d881d55_2 (e : Review) :
    assess check_29d50d881d55_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_29d50d881d55_2.term = .yes ∧
      ((e.description check_29d50d881d55_2.meaning = .yes ∧ e.usage check_29d50d881d55_2.term = .no) ∨
       (e.description check_29d50d881d55_2.meaning = .no ∧ e.usage check_29d50d881d55_2.term = .yes)) :=
  conflict_iff check_29d50d881d55_2 e
example : tests check_29d50d881d55_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
