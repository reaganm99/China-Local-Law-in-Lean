import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第三条（节选）　本条例所称城镇居民二次供水，是指通过二次供水设施将城镇公共供水经过储存、加压，再供给至城镇居民家庭使用的供水方式。
本法规术语与完整定义的双向比对
-/
def check_2d399d8d95c9_3 : Rule :=
  ⟨"城镇居民二次供水", "通过二次供水设施将城镇公共供水经过储存、加压，再供给至城镇居民家庭使用的供水方式"⟩
theorem rule_2d399d8d95c9_3 (e : Review) :
    assess check_2d399d8d95c9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2d399d8d95c9_3.term = .yes ∧
      ((e.description check_2d399d8d95c9_3.meaning = .yes ∧ e.usage check_2d399d8d95c9_3.term = .no) ∨
       (e.description check_2d399d8d95c9_3.meaning = .no ∧ e.usage check_2d399d8d95c9_3.term = .yes)) :=
  conflict_iff check_2d399d8d95c9_3 e
example : tests check_2d399d8d95c9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
