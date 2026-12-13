import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第三条（节选）　本条例所称河长制湖长制，是指在水域设立河长、湖长（以下统称河（湖）长），由河（湖）长对其责任水域的管理、保护、治理予以监督和协调，督促或者建议政府及相关主管部门履行职责，解决责任水域突出问题的体制和机制。
本法规术语与完整定义的双向比对
-/
def check_cff69a0b8181_3 : Rule :=
  ⟨"河长制湖长制", "在水域设立河长、湖长（以下统称河（湖）长），由河（湖）长对其责任水域的管理、保护、治理予以监督和协调，督促或者建议政府及相关主管部门履行职责，解决责任水域突出问题的体制和机制"⟩
theorem rule_cff69a0b8181_3 (e : Review) :
    assess check_cff69a0b8181_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cff69a0b8181_3.term = .yes ∧
      ((e.description check_cff69a0b8181_3.meaning = .yes ∧ e.usage check_cff69a0b8181_3.term = .no) ∨
       (e.description check_cff69a0b8181_3.meaning = .no ∧ e.usage check_cff69a0b8181_3.term = .yes)) :=
  conflict_iff check_cff69a0b8181_3 e
example : tests check_cff69a0b8181_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第三条（节选）　本条例所称饮用水水源地是指用于或者规划用于城乡居民生活饮用的取水水域和密切相关的陆域，饮用水水源地分为集中式饮用水水源地和分散式饮用水水源地。
本法规术语与完整定义的双向比对
-/
def check_aa2f5b14d9e3_3 : Rule :=
  ⟨"饮用水水源地", "用于或者规划用于城乡居民生活饮用的取水水域和密切相关的陆域，饮用水水源地分为集中式饮用水水源地和分散式饮用水水源地"⟩
theorem rule_aa2f5b14d9e3_3 (e : Review) :
    assess check_aa2f5b14d9e3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aa2f5b14d9e3_3.term = .yes ∧
      ((e.description check_aa2f5b14d9e3_3.meaning = .yes ∧ e.usage check_aa2f5b14d9e3_3.term = .no) ∨
       (e.description check_aa2f5b14d9e3_3.meaning = .no ∧ e.usage check_aa2f5b14d9e3_3.term = .yes)) :=
  conflict_iff check_aa2f5b14d9e3_3 e
example : tests check_aa2f5b14d9e3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
