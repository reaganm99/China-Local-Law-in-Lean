import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第三条（节选）　本规定所称“蓝色循环”治理模式，是指通过整合政府、企业、公众等多方力量，依托数字化技术和市场化机制，构建收集、储存、运输、再生、高值利用、收益反哺完整闭环的海洋塑料废弃物治理新模式。
本法规术语与完整定义的双向比对
-/
def check_938631de3541_3 : Rule :=
  ⟨"“蓝色循环”治理模式", "通过整合政府、企业、公众等多方力量，依托数字化技术和市场化机制，构建收集、储存、运输、再生、高值利用、收益反哺完整闭环的海洋塑料废弃物治理新模式"⟩
theorem rule_938631de3541_3 (e : Review) :
    assess check_938631de3541_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_938631de3541_3.term = .yes ∧
      ((e.description check_938631de3541_3.meaning = .yes ∧ e.usage check_938631de3541_3.term = .no) ∨
       (e.description check_938631de3541_3.meaning = .no ∧ e.usage check_938631de3541_3.term = .yes)) :=
  conflict_iff check_938631de3541_3 e
example : tests check_938631de3541_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
