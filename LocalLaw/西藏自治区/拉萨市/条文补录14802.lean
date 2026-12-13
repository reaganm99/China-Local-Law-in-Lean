import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第三条（节选）　本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建、拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中所产生的弃土、弃料及其他固体废弃物。
本法规术语与完整定义的双向比对
-/
def check_d62f32ccbf35_3 : Rule :=
  ⟨"建筑垃圾", "建设单位、施工单位新建、改建、扩建、拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中所产生的弃土、弃料及其他固体废弃物"⟩
theorem rule_d62f32ccbf35_3 (e : Review) :
    assess check_d62f32ccbf35_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d62f32ccbf35_3.term = .yes ∧
      ((e.description check_d62f32ccbf35_3.meaning = .yes ∧ e.usage check_d62f32ccbf35_3.term = .no) ∨
       (e.description check_d62f32ccbf35_3.meaning = .no ∧ e.usage check_d62f32ccbf35_3.term = .yes)) :=
  conflict_iff check_d62f32ccbf35_3 e
example : tests check_d62f32ccbf35_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
