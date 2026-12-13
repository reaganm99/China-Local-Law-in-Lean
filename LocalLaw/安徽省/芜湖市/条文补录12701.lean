import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第三条（节选）　本条例所称居家养老服务机构，是指从事居家养老服务的社会服务机构和企业，包括区域性居家养老服务中心、城乡社区居家养老服务站等。
本法规术语与完整定义的双向比对
-/
def check_1904fff16654_3 : Rule :=
  ⟨"居家养老服务机构", "从事居家养老服务的社会服务机构和企业，包括区域性居家养老服务中心、城乡社区居家养老服务站等"⟩
theorem rule_1904fff16654_3 (e : Review) :
    assess check_1904fff16654_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1904fff16654_3.term = .yes ∧
      ((e.description check_1904fff16654_3.meaning = .yes ∧ e.usage check_1904fff16654_3.term = .no) ∨
       (e.description check_1904fff16654_3.meaning = .no ∧ e.usage check_1904fff16654_3.term = .yes)) :=
  conflict_iff check_1904fff16654_3 e
example : tests check_1904fff16654_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第三条（节选）　本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
本法规术语与完整定义的双向比对
-/
def check_307eb7b3cb39_3 : Rule :=
  ⟨"建筑垃圾", "建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物"⟩
theorem rule_307eb7b3cb39_3 (e : Review) :
    assess check_307eb7b3cb39_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_307eb7b3cb39_3.term = .yes ∧
      ((e.description check_307eb7b3cb39_3.meaning = .yes ∧ e.usage check_307eb7b3cb39_3.term = .no) ∨
       (e.description check_307eb7b3cb39_3.meaning = .no ∧ e.usage check_307eb7b3cb39_3.term = .yes)) :=
  conflict_iff check_307eb7b3cb39_3 e
example : tests check_307eb7b3cb39_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
