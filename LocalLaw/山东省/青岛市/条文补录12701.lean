import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第五十九条（节选）　本条例所称海岸带，是指胶州湾及青岛市其他近岸海域和毗连的相关陆域、岛屿。
本法规术语与完整定义的双向比对
-/
def check_f8e0212388ad_59 : Rule :=
  ⟨"海岸带", "胶州湾及青岛市其他近岸海域和毗连的相关陆域、岛屿"⟩
theorem rule_f8e0212388ad_59 (e : Review) :
    assess check_f8e0212388ad_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f8e0212388ad_59.term = .yes ∧
      ((e.description check_f8e0212388ad_59.meaning = .yes ∧ e.usage check_f8e0212388ad_59.term = .no) ∨
       (e.description check_f8e0212388ad_59.meaning = .no ∧ e.usage check_f8e0212388ad_59.term = .yes)) :=
  conflict_iff check_f8e0212388ad_59 e
example : tests check_f8e0212388ad_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第三条（节选）　本条例所称建筑废弃物，是指新建、改建、扩建和拆除各类建筑物、构筑物、市政道路、管网等过程中所产生的弃土、弃料等废弃物。
本法规术语与完整定义的双向比对
-/
def check_47a0a6bebe7d_3 : Rule :=
  ⟨"建筑废弃物", "新建、改建、扩建和拆除各类建筑物、构筑物、市政道路、管网等过程中所产生的弃土、弃料等废弃物"⟩
theorem rule_47a0a6bebe7d_3 (e : Review) :
    assess check_47a0a6bebe7d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_47a0a6bebe7d_3.term = .yes ∧
      ((e.description check_47a0a6bebe7d_3.meaning = .yes ∧ e.usage check_47a0a6bebe7d_3.term = .no) ∨
       (e.description check_47a0a6bebe7d_3.meaning = .no ∧ e.usage check_47a0a6bebe7d_3.term = .yes)) :=
  conflict_iff check_47a0a6bebe7d_3 e
example : tests check_47a0a6bebe7d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第六十条（节选）　本条例所称轨道交通，是指地铁、轻轨等轨道公共客运系统。
本法规术语与完整定义的双向比对
-/
def check_b80a31a8a63a_60 : Rule :=
  ⟨"轨道交通", "地铁、轻轨等轨道公共客运系统"⟩
theorem rule_b80a31a8a63a_60 (e : Review) :
    assess check_b80a31a8a63a_60 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b80a31a8a63a_60.term = .yes ∧
      ((e.description check_b80a31a8a63a_60.meaning = .yes ∧ e.usage check_b80a31a8a63a_60.term = .no) ∨
       (e.description check_b80a31a8a63a_60.meaning = .no ∧ e.usage check_b80a31a8a63a_60.term = .yes)) :=
  conflict_iff check_b80a31a8a63a_60 e
example : tests check_b80a31a8a63a_60 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
