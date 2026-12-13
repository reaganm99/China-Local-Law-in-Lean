import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三条（节选）　本条例所称乡村清洁是指对乡村道路、公共区域、林带、农田、草场、水渠、住宅庭院、房前屋后等进行的环境卫生整治以及对生产、生活垃圾、污水、废弃物等的收集处理和日常管理活动。
本法规术语与完整定义的双向比对
-/
def check_d069bc92b48a_3 : Rule :=
  ⟨"乡村清洁", "对乡村道路、公共区域、林带、农田、草场、水渠、住宅庭院、房前屋后等进行的环境卫生整治以及对生产、生活垃圾、污水、废弃物等的收集处理和日常管理活动"⟩
theorem rule_d069bc92b48a_3 (e : Review) :
    assess check_d069bc92b48a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d069bc92b48a_3.term = .yes ∧
      ((e.description check_d069bc92b48a_3.meaning = .yes ∧ e.usage check_d069bc92b48a_3.term = .no) ∨
       (e.description check_d069bc92b48a_3.meaning = .no ∧ e.usage check_d069bc92b48a_3.term = .yes)) :=
  conflict_iff check_d069bc92b48a_3 e
example : tests check_d069bc92b48a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第二十三条（节选）　本条例所称集中式饮用水水源是指通过输水管网送到用户，并且供水人口一般在一千人以上的在用、备用和规划水源。
本法规术语与完整定义的双向比对
-/
def check_89277aa35227_23 : Rule :=
  ⟨"集中式饮用水水源", "通过输水管网送到用户，并且供水人口一般在一千人以上的在用、备用和规划水源"⟩
theorem rule_89277aa35227_23 (e : Review) :
    assess check_89277aa35227_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_89277aa35227_23.term = .yes ∧
      ((e.description check_89277aa35227_23.meaning = .yes ∧ e.usage check_89277aa35227_23.term = .no) ∨
       (e.description check_89277aa35227_23.meaning = .no ∧ e.usage check_89277aa35227_23.term = .yes)) :=
  conflict_iff check_89277aa35227_23 e
example : tests check_89277aa35227_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
