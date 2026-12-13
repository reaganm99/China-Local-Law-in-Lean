import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二条（节选）　本条例所称国土绿化,是指植树造林、种植花草、封山育林、恢复植被及其抚育管理等活动。
本法规术语与完整定义的双向比对
-/
def check_4eb250060ce2_2 : Rule :=
  ⟨"国土绿化", "植树造林、种植花草、封山育林、恢复植被及其抚育管理等活动"⟩
theorem rule_4eb250060ce2_2 (e : Review) :
    assess check_4eb250060ce2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4eb250060ce2_2.term = .yes ∧
      ((e.description check_4eb250060ce2_2.meaning = .yes ∧ e.usage check_4eb250060ce2_2.term = .no) ∨
       (e.description check_4eb250060ce2_2.meaning = .no ∧ e.usage check_4eb250060ce2_2.term = .yes)) :=
  conflict_iff check_4eb250060ce2_2 e
example : tests check_4eb250060ce2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第三条（节选）　本条例所称地下管线，是指建设于地下的给水、排水、燃气、热力、电力、通信、广播电视、交通信号、工业等管道线缆和地下综合管廊以及相关附属设施。
本法规术语与完整定义的双向比对
-/
def check_c7fd25d443ef_3 : Rule :=
  ⟨"地下管线", "建设于地下的给水、排水、燃气、热力、电力、通信、广播电视、交通信号、工业等管道线缆和地下综合管廊以及相关附属设施"⟩
theorem rule_c7fd25d443ef_3 (e : Review) :
    assess check_c7fd25d443ef_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7fd25d443ef_3.term = .yes ∧
      ((e.description check_c7fd25d443ef_3.meaning = .yes ∧ e.usage check_c7fd25d443ef_3.term = .no) ∨
       (e.description check_c7fd25d443ef_3.meaning = .no ∧ e.usage check_c7fd25d443ef_3.term = .yes)) :=
  conflict_iff check_c7fd25d443ef_3 e
example : tests check_c7fd25d443ef_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第五十四条（节选）　本条例所称道路是指城市道路。
本法规术语与完整定义的双向比对
-/
def check_c7fd25d443ef_54 : Rule :=
  ⟨"道路", "城市道路"⟩
theorem rule_c7fd25d443ef_54 (e : Review) :
    assess check_c7fd25d443ef_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7fd25d443ef_54.term = .yes ∧
      ((e.description check_c7fd25d443ef_54.meaning = .yes ∧ e.usage check_c7fd25d443ef_54.term = .no) ∨
       (e.description check_c7fd25d443ef_54.meaning = .no ∧ e.usage check_c7fd25d443ef_54.term = .yes)) :=
  conflict_iff check_c7fd25d443ef_54 e
example : tests check_c7fd25d443ef_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
