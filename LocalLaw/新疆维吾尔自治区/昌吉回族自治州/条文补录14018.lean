import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三条（节选）　本条例所称全域旅游是指在本行政区域内，以旅游业为优势产业，利用自然资源、人文景观及文化、科技等旅游资源，实现区域资源有机整合，相关产业深度融合，促进经济社会全面发展的新模式。
本法规术语与完整定义的双向比对
-/
def check_a4761baa7bf7_3 : Rule :=
  ⟨"全域旅游", "在本行政区域内，以旅游业为优势产业，利用自然资源、人文景观及文化、科技等旅游资源，实现区域资源有机整合，相关产业深度融合，促进经济社会全面发展的新模式"⟩
theorem rule_a4761baa7bf7_3 (e : Review) :
    assess check_a4761baa7bf7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a4761baa7bf7_3.term = .yes ∧
      ((e.description check_a4761baa7bf7_3.meaning = .yes ∧ e.usage check_a4761baa7bf7_3.term = .no) ∨
       (e.description check_a4761baa7bf7_3.meaning = .no ∧ e.usage check_a4761baa7bf7_3.term = .yes)) :=
  conflict_iff check_a4761baa7bf7_3 e
example : tests check_a4761baa7bf7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二条（节选）　本条例所称的景区，是指位于奇台县半截沟镇南部山区，包括汉疏勒古城、万亩旱田、天山怪坡、花海子、大峡谷、三道编子、黑涝坝等，因自然和人为因素形成的适宜参观游览、休闲度假、康乐健身等旅游需求和旅游服务的区域。
本法规术语与完整定义的双向比对
-/
def check_aa508585ef3c_2 : Rule :=
  ⟨"景区", "位于奇台县半截沟镇南部山区，包括汉疏勒古城、万亩旱田、天山怪坡、花海子、大峡谷、三道编子、黑涝坝等，因自然和人为因素形成的适宜参观游览、休闲度假、康乐健身等旅游需求和旅游服务的区域"⟩
theorem rule_aa508585ef3c_2 (e : Review) :
    assess check_aa508585ef3c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aa508585ef3c_2.term = .yes ∧
      ((e.description check_aa508585ef3c_2.meaning = .yes ∧ e.usage check_aa508585ef3c_2.term = .no) ∨
       (e.description check_aa508585ef3c_2.meaning = .no ∧ e.usage check_aa508585ef3c_2.term = .yes)) :=
  conflict_iff check_aa508585ef3c_2 e
example : tests check_aa508585ef3c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
