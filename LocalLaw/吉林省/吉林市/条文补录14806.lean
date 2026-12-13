import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第二十二条（节选）　本条例所称城市建成区是指城区范围内实际开发建设起来的集中连片的、市政公用设施和公共设施基本具备的地区。
本法规术语与完整定义的双向比对
-/
def check_c3481f729050_22 : Rule :=
  ⟨"城市建成区", "城区范围内实际开发建设起来的集中连片的、市政公用设施和公共设施基本具备的地区"⟩
theorem rule_c3481f729050_22 (e : Review) :
    assess check_c3481f729050_22 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c3481f729050_22.term = .yes ∧
      ((e.description check_c3481f729050_22.meaning = .yes ∧ e.usage check_c3481f729050_22.term = .no) ∨
       (e.description check_c3481f729050_22.meaning = .no ∧ e.usage check_c3481f729050_22.term = .yes)) :=
  conflict_iff check_c3481f729050_22 e
example : tests check_c3481f729050_22 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
