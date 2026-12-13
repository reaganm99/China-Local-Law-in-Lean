import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第二条（节选）　本条例所称法规，是指珠海设区的市法规和经济特区法规。
本法规术语与完整定义的双向比对
-/
def check_4bf95396d49a_2 : Rule :=
  ⟨"法规", "珠海设区的市法规和经济特区法规"⟩
theorem rule_4bf95396d49a_2 (e : Review) :
    assess check_4bf95396d49a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4bf95396d49a_2.term = .yes ∧
      ((e.description check_4bf95396d49a_2.meaning = .yes ∧ e.usage check_4bf95396d49a_2.term = .no) ∨
       (e.description check_4bf95396d49a_2.meaning = .no ∧ e.usage check_4bf95396d49a_2.term = .yes)) :=
  conflict_iff check_4bf95396d49a_2 e
example : tests check_4bf95396d49a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第五十七条（节选）　本条例所称道路，是指本市行政区域内的城市道路和公路，包括桥梁、隧道和其他附属设施。
本法规术语与完整定义的双向比对
-/
def check_e5f1db6603dc_57 : Rule :=
  ⟨"道路", "本市行政区域内的城市道路和公路，包括桥梁、隧道和其他附属设施"⟩
theorem rule_e5f1db6603dc_57 (e : Review) :
    assess check_e5f1db6603dc_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e5f1db6603dc_57.term = .yes ∧
      ((e.description check_e5f1db6603dc_57.meaning = .yes ∧ e.usage check_e5f1db6603dc_57.term = .no) ∨
       (e.description check_e5f1db6603dc_57.meaning = .no ∧ e.usage check_e5f1db6603dc_57.term = .yes)) :=
  conflict_iff check_e5f1db6603dc_57 e
example : tests check_e5f1db6603dc_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
