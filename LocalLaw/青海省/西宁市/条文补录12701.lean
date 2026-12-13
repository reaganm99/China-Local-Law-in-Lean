import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第四十四条（节选）　本条例所称的养犬人，是指饲养犬只的个人或者单位。
本法规术语与完整定义的双向比对
-/
def check_b4919a16664c_44 : Rule :=
  ⟨"养犬人", "饲养犬只的个人或者单位"⟩
theorem rule_b4919a16664c_44 (e : Review) :
    assess check_b4919a16664c_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b4919a16664c_44.term = .yes ∧
      ((e.description check_b4919a16664c_44.meaning = .yes ∧ e.usage check_b4919a16664c_44.term = .no) ∨
       (e.description check_b4919a16664c_44.meaning = .no ∧ e.usage check_b4919a16664c_44.term = .yes)) :=
  conflict_iff check_b4919a16664c_44 e
example : tests check_b4919a16664c_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第二十三条（节选）　本条例所称的生产经营单位是指合法和非法从事生产或者经营活动的基本单位，包括企业法人、不具备企业法人资格的合伙组织、个体工商户等生产经营主体。
本法规术语与完整定义的双向比对
-/
def check_19e1887cc19d_23 : Rule :=
  ⟨"生产经营单位", "合法和非法从事生产或者经营活动的基本单位，包括企业法人、不具备企业法人资格的合伙组织、个体工商户等生产经营主体"⟩
theorem rule_19e1887cc19d_23 (e : Review) :
    assess check_19e1887cc19d_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_19e1887cc19d_23.term = .yes ∧
      ((e.description check_19e1887cc19d_23.meaning = .yes ∧ e.usage check_19e1887cc19d_23.term = .no) ∨
       (e.description check_19e1887cc19d_23.meaning = .no ∧ e.usage check_19e1887cc19d_23.term = .yes)) :=
  conflict_iff check_19e1887cc19d_23 e
example : tests check_19e1887cc19d_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二条（节选）　本条例所称有诉必应马上办工作，是指对自然人、法人或者其他组织（以下统称诉求人）提出的涉及本行政区域内的咨询、求助、意见、建议、投诉、举报等诉求给予快速响应、高效办理、及时反馈的为民服务机制。
本法规术语与完整定义的双向比对
-/
def check_2940e00c9d87_2 : Rule :=
  ⟨"有诉必应马上办工作", "对自然人、法人或者其他组织（以下统称诉求人）提出的涉及本行政区域内的咨询、求助、意见、建议、投诉、举报等诉求给予快速响应、高效办理、及时反馈的为民服务机制"⟩
theorem rule_2940e00c9d87_2 (e : Review) :
    assess check_2940e00c9d87_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2940e00c9d87_2.term = .yes ∧
      ((e.description check_2940e00c9d87_2.meaning = .yes ∧ e.usage check_2940e00c9d87_2.term = .no) ∨
       (e.description check_2940e00c9d87_2.meaning = .no ∧ e.usage check_2940e00c9d87_2.term = .yes)) :=
  conflict_iff check_2940e00c9d87_2 e
example : tests check_2940e00c9d87_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十四条（节选）　本条例所称业主，是指物业管理区域不动产权属证书或者不动产登记簿记载的房屋所有权人。
本法规术语与完整定义的双向比对
-/
def check_0e50ab69a8e7_14 : Rule :=
  ⟨"业主", "物业管理区域不动产权属证书或者不动产登记簿记载的房屋所有权人"⟩
theorem rule_0e50ab69a8e7_14 (e : Review) :
    assess check_0e50ab69a8e7_14 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0e50ab69a8e7_14.term = .yes ∧
      ((e.description check_0e50ab69a8e7_14.meaning = .yes ∧ e.usage check_0e50ab69a8e7_14.term = .no) ∨
       (e.description check_0e50ab69a8e7_14.meaning = .no ∧ e.usage check_0e50ab69a8e7_14.term = .yes)) :=
  conflict_iff check_0e50ab69a8e7_14 e
example : tests check_0e50ab69a8e7_14 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
