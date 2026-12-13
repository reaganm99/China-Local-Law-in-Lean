import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第三十一条（节选）　本条例所称县（市）是指龙泉市、庆元县。
本法规术语与完整定义的双向比对
-/
def check_81adc6cd3826_31 : Rule :=
  ⟨"县（市）", "龙泉市、庆元县"⟩
theorem rule_81adc6cd3826_31 (e : Review) :
    assess check_81adc6cd3826_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_81adc6cd3826_31.term = .yes ∧
      ((e.description check_81adc6cd3826_31.meaning = .yes ∧ e.usage check_81adc6cd3826_31.term = .no) ∨
       (e.description check_81adc6cd3826_31.meaning = .no ∧ e.usage check_81adc6cd3826_31.term = .yes)) :=
  conflict_iff check_81adc6cd3826_31 e
example : tests check_81adc6cd3826_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二条（节选）　本条例所称居家养老服务，是指以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府的基本公共服务、社会组织的公益性和互助性服务、企业的市场化服务共同组成，为居家老年人提供的养老服务。
本法规术语与完整定义的双向比对
-/
def check_30d928cca349_2 : Rule :=
  ⟨"居家养老服务", "以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府的基本公共服务、社会组织的公益性和互助性服务、企业的市场化服务共同组成，为居家老年人提供的养老服务"⟩
theorem rule_30d928cca349_2 (e : Review) :
    assess check_30d928cca349_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_30d928cca349_2.term = .yes ∧
      ((e.description check_30d928cca349_2.meaning = .yes ∧ e.usage check_30d928cca349_2.term = .no) ∨
       (e.description check_30d928cca349_2.meaning = .no ∧ e.usage check_30d928cca349_2.term = .yes)) :=
  conflict_iff check_30d928cca349_2 e
example : tests check_30d928cca349_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第三十三条（节选）　本条例中所称十三闸，是指源于清朝中期，由青田县方山乡龙现村村民在本村水渠石槽上开凿的十三个大小不一的分水闸口，形成引山水灌溉梯田种稻养鱼的灌溉系统，俗称为“十三闸”。
本法规术语与完整定义的双向比对
-/
def check_5fe519a4b377_33 : Rule :=
  ⟨"十三闸", "源于清朝中期，由青田县方山乡龙现村村民在本村水渠石槽上开凿的十三个大小不一的分水闸口，形成引山水灌溉梯田种稻养鱼的灌溉系统，俗称为“十三闸”"⟩
theorem rule_5fe519a4b377_33 (e : Review) :
    assess check_5fe519a4b377_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5fe519a4b377_33.term = .yes ∧
      ((e.description check_5fe519a4b377_33.meaning = .yes ∧ e.usage check_5fe519a4b377_33.term = .no) ∨
       (e.description check_5fe519a4b377_33.meaning = .no ∧ e.usage check_5fe519a4b377_33.term = .yes)) :=
  conflict_iff check_5fe519a4b377_33 e
example : tests check_5fe519a4b377_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
