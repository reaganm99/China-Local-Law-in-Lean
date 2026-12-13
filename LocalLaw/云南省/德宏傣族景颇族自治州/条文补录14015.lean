import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二条（节选）　本条例所称乡村清洁是指对城市建成区以外的乡村垃圾、污水、废弃物等进行收集处理和日常管理。
本法规术语与完整定义的双向比对
-/
def check_15fd050bfd24_2 : Rule :=
  ⟨"乡村清洁", "对城市建成区以外的乡村垃圾、污水、废弃物等进行收集处理和日常管理"⟩
theorem rule_15fd050bfd24_2 (e : Review) :
    assess check_15fd050bfd24_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_15fd050bfd24_2.term = .yes ∧
      ((e.description check_15fd050bfd24_2.meaning = .yes ∧ e.usage check_15fd050bfd24_2.term = .no) ∨
       (e.description check_15fd050bfd24_2.meaning = .no ∧ e.usage check_15fd050bfd24_2.term = .yes)) :=
  conflict_iff check_15fd050bfd24_2 e
example : tests check_15fd050bfd24_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第三条（节选）　本条例所称城中田园，是指由自治州人民政府按照相关法律法规的规定划定并公布的芒市城中范围内的永久基本农田、一般耕地、园地、水域水系、树木植被等元素构成的生态田园。
本法规术语与完整定义的双向比对
-/
def check_75ff19f9805e_3 : Rule :=
  ⟨"城中田园", "由自治州人民政府按照相关法律法规的规定划定并公布的芒市城中范围内的永久基本农田、一般耕地、园地、水域水系、树木植被等元素构成的生态田园"⟩
theorem rule_75ff19f9805e_3 (e : Review) :
    assess check_75ff19f9805e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_75ff19f9805e_3.term = .yes ∧
      ((e.description check_75ff19f9805e_3.meaning = .yes ∧ e.usage check_75ff19f9805e_3.term = .no) ∨
       (e.description check_75ff19f9805e_3.meaning = .no ∧ e.usage check_75ff19f9805e_3.term = .yes)) :=
  conflict_iff check_75ff19f9805e_3 e
example : tests check_75ff19f9805e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
