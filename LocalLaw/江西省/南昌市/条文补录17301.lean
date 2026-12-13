import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三条（节选）　本规定所称城市绿化，是指在城市规划区内进行的植树、种草、栽花、育苗和园林设施建设、保护及其管理等活动。
地方用语在完整释义下的个案归类
-/
def check_a6ecceefda9d_3 : Rule :=
  ⟨"城市绿化", "在城市规划区内进行的植树、种草、栽花、育苗和园林设施建设、保护及其管理等活动"⟩
theorem rule_a6ecceefda9d_3 (e : Review) :
    assess check_a6ecceefda9d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a6ecceefda9d_3.term = .yes ∧
      ((e.description check_a6ecceefda9d_3.meaning = .yes ∧ e.usage check_a6ecceefda9d_3.term = .no) ∨
       (e.description check_a6ecceefda9d_3.meaning = .no ∧ e.usage check_a6ecceefda9d_3.term = .yes)) :=
  conflict_iff check_a6ecceefda9d_3 e
example : tests check_a6ecceefda9d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第四十五条（节选）　本条例所称公众聚集场所，是指学校、幼儿园、医疗机构、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、宾馆、影剧院、图书馆、儿童活动中心、养老机构等。
地方用语在完整释义下的个案归类
-/
def check_0b990ed5de5e_45 : Rule :=
  ⟨"公众聚集场所", "学校、幼儿园、医疗机构、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、宾馆、影剧院、图书馆、儿童活动中心、养老机构等"⟩
theorem rule_0b990ed5de5e_45 (e : Review) :
    assess check_0b990ed5de5e_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0b990ed5de5e_45.term = .yes ∧
      ((e.description check_0b990ed5de5e_45.meaning = .yes ∧ e.usage check_0b990ed5de5e_45.term = .no) ∨
       (e.description check_0b990ed5de5e_45.meaning = .no ∧ e.usage check_0b990ed5de5e_45.term = .yes)) :=
  conflict_iff check_0b990ed5de5e_45 e
example : tests check_0b990ed5de5e_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
