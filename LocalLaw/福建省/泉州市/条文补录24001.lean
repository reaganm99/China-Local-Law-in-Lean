import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二条（节选）　本条例所称海丝史迹是指历史上反映泉州由海外通商贸易、文化交流等活动留存下来的具有历史、艺术、科学价值的遗迹、遗址，包括体现海外通商贸易的码头、桥梁、航海设施、商品生产基地；
地方文件明列术语与完整释义
-/
def check_65606d3832da_2 : Rule :=
  ⟨"海丝史迹", "历史上反映泉州由海外通商贸易、文化交流等活动留存下来的具有历史、艺术、科学价值的遗迹、遗址，包括体现海外通商贸易的码头、桥梁、航海设施、商品生产基地"⟩
theorem rule_65606d3832da_2 (e : Review) :
    assess check_65606d3832da_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_65606d3832da_2.term = .yes ∧
      ((e.description check_65606d3832da_2.meaning = .yes ∧ e.usage check_65606d3832da_2.term = .no) ∨
       (e.description check_65606d3832da_2.meaning = .no ∧ e.usage check_65606d3832da_2.term = .yes)) :=
  conflict_iff check_65606d3832da_2 e
example : tests check_65606d3832da_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
