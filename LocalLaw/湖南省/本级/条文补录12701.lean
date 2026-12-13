import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二条（节选）　本条例所称公共体育设施，是指各级人民政府或者社会力量举办的，不以营利为目的、向公众开放用于体育健身活动的场地、设备和器材。
本法规术语与完整定义的双向比对
-/
def check_b53a8b4113ec_2 : Rule :=
  ⟨"公共体育设施", "各级人民政府或者社会力量举办的，不以营利为目的、向公众开放用于体育健身活动的场地、设备和器材"⟩
theorem rule_b53a8b4113ec_2 (e : Review) :
    assess check_b53a8b4113ec_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b53a8b4113ec_2.term = .yes ∧
      ((e.description check_b53a8b4113ec_2.meaning = .yes ∧ e.usage check_b53a8b4113ec_2.term = .no) ∨
       (e.description check_b53a8b4113ec_2.meaning = .no ∧ e.usage check_b53a8b4113ec_2.term = .yes)) :=
  conflict_iff check_b53a8b4113ec_2 e
example : tests check_b53a8b4113ec_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二条（节选）　本条例所称土地利用总体规划，是指各级人民政府对本行政区域的土地开发、利用、治理和保护所作的总体安排和布局。
本法规术语与完整定义的双向比对
-/
def check_7d17c1adf523_2 : Rule :=
  ⟨"土地利用总体规划", "各级人民政府对本行政区域的土地开发、利用、治理和保护所作的总体安排和布局"⟩
theorem rule_7d17c1adf523_2 (e : Review) :
    assess check_7d17c1adf523_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7d17c1adf523_2.term = .yes ∧
      ((e.description check_7d17c1adf523_2.meaning = .yes ∧ e.usage check_7d17c1adf523_2.term = .no) ∨
       (e.description check_7d17c1adf523_2.meaning = .no ∧ e.usage check_7d17c1adf523_2.term = .yes)) :=
  conflict_iff check_7d17c1adf523_2 e
example : tests check_7d17c1adf523_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省社区养老服务设施配建若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ce483aad2ec7
原文节选
第一条（节选）　本规定所称社区养老服务设施，是指为社区老年人提供生活照料、居住托养、康复护理、精神慰藉、文体娱乐等养老服务的房屋、场地及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_996f82d39fbe_1 : Rule :=
  ⟨"社区养老服务设施", "为社区老年人提供生活照料、居住托养、康复护理、精神慰藉、文体娱乐等养老服务的房屋、场地及其附属设施"⟩
theorem rule_996f82d39fbe_1 (e : Review) :
    assess check_996f82d39fbe_1 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_996f82d39fbe_1.term = .yes ∧
      ((e.description check_996f82d39fbe_1.meaning = .yes ∧ e.usage check_996f82d39fbe_1.term = .no) ∨
       (e.description check_996f82d39fbe_1.meaning = .no ∧ e.usage check_996f82d39fbe_1.term = .yes)) :=
  conflict_iff check_996f82d39fbe_1 e
example : tests check_996f82d39fbe_1 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
