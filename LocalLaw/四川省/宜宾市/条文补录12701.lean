import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三十一条（节选）　本条例所称农村生活污水，是指农村居民生活活动所产生的污水，主要包括冲厕、洗涤、洗浴和厨房等排水。
本法规术语与完整定义的双向比对
-/
def check_b4f1c5c264b9_31 : Rule :=
  ⟨"农村生活污水", "农村居民生活活动所产生的污水，主要包括冲厕、洗涤、洗浴和厨房等排水"⟩
theorem rule_b4f1c5c264b9_31 (e : Review) :
    assess check_b4f1c5c264b9_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b4f1c5c264b9_31.term = .yes ∧
      ((e.description check_b4f1c5c264b9_31.meaning = .yes ∧ e.usage check_b4f1c5c264b9_31.term = .no) ∨
       (e.description check_b4f1c5c264b9_31.meaning = .no ∧ e.usage check_b4f1c5c264b9_31.term = .yes)) :=
  conflict_iff check_b4f1c5c264b9_31 e
example : tests check_b4f1c5c264b9_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第四十条（节选）　本章所称秸秆，是指以粮食作物或者经济作物采收后的剩余物。
本法规术语与完整定义的双向比对
-/
def check_b4f1c5c264b9_40 : Rule :=
  ⟨"秸秆", "以粮食作物或者经济作物采收后的剩余物"⟩
theorem rule_b4f1c5c264b9_40 (e : Review) :
    assess check_b4f1c5c264b9_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b4f1c5c264b9_40.term = .yes ∧
      ((e.description check_b4f1c5c264b9_40.meaning = .yes ∧ e.usage check_b4f1c5c264b9_40.term = .no) ∨
       (e.description check_b4f1c5c264b9_40.meaning = .no ∧ e.usage check_b4f1c5c264b9_40.term = .yes)) :=
  conflict_iff check_b4f1c5c264b9_40 e
example : tests check_b4f1c5c264b9_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第五十五条（节选）　本条例所称南广河支流，是指流入南广河干流的一级支流等河流。
本法规术语与完整定义的双向比对
-/
def check_3e0cae0666fa_55 : Rule :=
  ⟨"南广河支流", "流入南广河干流的一级支流等河流"⟩
theorem rule_3e0cae0666fa_55 (e : Review) :
    assess check_3e0cae0666fa_55 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3e0cae0666fa_55.term = .yes ∧
      ((e.description check_3e0cae0666fa_55.meaning = .yes ∧ e.usage check_3e0cae0666fa_55.term = .no) ∨
       (e.description check_3e0cae0666fa_55.meaning = .no ∧ e.usage check_3e0cae0666fa_55.term = .yes)) :=
  conflict_iff check_3e0cae0666fa_55 e
example : tests check_3e0cae0666fa_55 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三条（节选）　本条例所称白酒历史文化，是指与宜宾白酒相关，具有历史、艺术、科学、社会、文化价值的物质、非物质文化遗产及其他表现形式。
本法规术语与完整定义的双向比对
-/
def check_bfd71880517c_3 : Rule :=
  ⟨"白酒历史文化", "与宜宾白酒相关，具有历史、艺术、科学、社会、文化价值的物质、非物质文化遗产及其他表现形式"⟩
theorem rule_bfd71880517c_3 (e : Review) :
    assess check_bfd71880517c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bfd71880517c_3.term = .yes ∧
      ((e.description check_bfd71880517c_3.meaning = .yes ∧ e.usage check_bfd71880517c_3.term = .no) ∨
       (e.description check_bfd71880517c_3.meaning = .no ∧ e.usage check_bfd71880517c_3.term = .yes)) :=
  conflict_iff check_bfd71880517c_3 e
example : tests check_bfd71880517c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
