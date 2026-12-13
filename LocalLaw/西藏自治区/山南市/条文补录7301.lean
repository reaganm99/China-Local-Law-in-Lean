import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三条（节选）　本条例所称城市建设管理，是指对城市的规划与建设、市容市貌、城市绿化、生活垃圾和建筑垃圾管理、市政公用设施等公共事务进行管理、监督和服务的活动。
定义的属类与限定语核对
-/
def check_45e070625b82_3 : Rule :=
  ⟨"城市建设管理", "对城市的规划与建设、市容市貌、城市绿化、生活垃圾和建筑垃圾管理、市政公用设施等公共事务进行管理、监督和服务", "活动", []⟩
theorem rule_45e070625b82_3 (e : Evidence) :
    review check_45e070625b82_3 e = .matched ↔ fits check_45e070625b82_3 e :=
  matched_iff check_45e070625b82_3 e
example : tests check_45e070625b82_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律法规规定，体现社会主义核心价值观，符合社会道德和公序良俗的要求，引领新时代文明风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_7e072be06668_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律法规规定，体现社会主义核心价值观，符合社会道德和公序良俗的要求，引领新时代文明风尚，推动社会文明进步", "行为", []⟩
theorem rule_7e072be06668_3 (e : Evidence) :
    review check_7e072be06668_3 e = .matched ↔ fits check_7e072be06668_3 e :=
  matched_iff check_7e072be06668_3 e
example : tests check_7e072be06668_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第三条（节选）　本条例所称砂石料矿产资源，是指河道两岸之间的水域、沙洲、滩地、行洪区、两岸堤防及护堤地和水库、人工水道、蓄滞洪区等管理与保护范围以外的地表及地下的砂石土类矿产资源。
定义的属类与限定语核对
-/
def check_ad216f7c397d_3 : Rule :=
  ⟨"砂石料矿产资源", "河道两岸之间的水域、沙洲、滩地、行洪区、两岸堤防及护堤地和水库、人工水道、蓄滞洪区等管理与保护范围以外的地表及地下", "砂石土类矿产资源", []⟩
theorem rule_ad216f7c397d_3 (e : Evidence) :
    review check_ad216f7c397d_3 e = .matched ↔ fits check_ad216f7c397d_3 e :=
  matched_iff check_ad216f7c397d_3 e
example : tests check_ad216f7c397d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二条（节选）　本条例所称雅鲁藏布江流域，是指本市行政区域内由雅鲁藏布江干流、支流、湖泊、湿地等形成的集水区域。
定义的属类与限定语核对
-/
def check_c45053ce1cc2_2 : Rule :=
  ⟨"雅鲁藏布江流域", "本市行政区域内由雅鲁藏布江干流、支流、湖泊、湿地等形成", "集水区域", []⟩
theorem rule_c45053ce1cc2_2 (e : Evidence) :
    review check_c45053ce1cc2_2 e = .matched ↔ fits check_c45053ce1cc2_2 e :=
  matched_iff check_c45053ce1cc2_2 e
example : tests check_c45053ce1cc2_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
