import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第二条（节选）　本条例所称怀化国际陆港，是指依托怀化铁路和公路等区位交通比较优势，具有海关、口岸等国际通关功能，提供货物集散、仓储分拣、多式联运等现代物流服务的产业集聚和开放型经济发展平台。
本法规术语与完整定义的双向比对
-/
def check_c32f4876f2f3_2 : Rule :=
  ⟨"怀化国际陆港", "依托怀化铁路和公路等区位交通比较优势，具有海关、口岸等国际通关功能，提供货物集散、仓储分拣、多式联运等现代物流服务的产业集聚和开放型经济发展平台"⟩
theorem rule_c32f4876f2f3_2 (e : Review) :
    assess check_c32f4876f2f3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c32f4876f2f3_2.term = .yes ∧
      ((e.description check_c32f4876f2f3_2.meaning = .yes ∧ e.usage check_c32f4876f2f3_2.term = .no) ∨
       (e.description check_c32f4876f2f3_2.meaning = .no ∧ e.usage check_c32f4876f2f3_2.term = .yes)) :=
  conflict_iff check_c32f4876f2f3_2 e
example : tests check_c32f4876f2f3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第二十五条（节选）　本条例所称传统建筑，是指具有一定的建成历史，体现一定的历史文化，能够反映特定历史风貌和地方特色的建筑物和构筑物。
本法规术语与完整定义的双向比对
-/
def check_d9d0476b263e_25 : Rule :=
  ⟨"传统建筑", "具有一定的建成历史，体现一定的历史文化，能够反映特定历史风貌和地方特色的建筑物和构筑物"⟩
theorem rule_d9d0476b263e_25 (e : Review) :
    assess check_d9d0476b263e_25 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d9d0476b263e_25.term = .yes ∧
      ((e.description check_d9d0476b263e_25.meaning = .yes ∧ e.usage check_d9d0476b263e_25.term = .no) ∨
       (e.description check_d9d0476b263e_25.meaning = .no ∧ e.usage check_d9d0476b263e_25.term = .yes)) :=
  conflict_iff check_d9d0476b263e_25 e
example : tests check_d9d0476b263e_25 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第一条（节选）　本规定所称柑橘产业，是指围绕柑、橘、橙、柚、杂柑等品类水果进行的苗木繁育、种植加工、仓储销售、技术研发、文旅融合等全链条生产经营体系。
本法规术语与完整定义的双向比对
-/
def check_a863abc8dabb_1 : Rule :=
  ⟨"柑橘产业", "围绕柑、橘、橙、柚、杂柑等品类水果进行的苗木繁育、种植加工、仓储销售、技术研发、文旅融合等全链条生产经营体系"⟩
theorem rule_a863abc8dabb_1 (e : Review) :
    assess check_a863abc8dabb_1 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a863abc8dabb_1.term = .yes ∧
      ((e.description check_a863abc8dabb_1.meaning = .yes ∧ e.usage check_a863abc8dabb_1.term = .no) ∨
       (e.description check_a863abc8dabb_1.meaning = .no ∧ e.usage check_a863abc8dabb_1.term = .yes)) :=
  conflict_iff check_a863abc8dabb_1 e
example : tests check_a863abc8dabb_1 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
