import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二十九条（节选）　（二）功能型无人车，是指搭载传感器、控制器、执行器等装置，融合通信与网络技术，具备自动驾驶功能，用于物流、巡检、零售、环卫、短途接驳等特定用途的轮式装备。
分项释义同一对象核对
-/
def check_2a059e1b9798_29 : Rule :=
  ⟨"功能型无人车", "搭载传感器、控制器、执行器等装置，融合通信与网络技术，具备自动驾驶功能，用于物流、巡检、零售、环卫、短途接驳等特定用途", "轮式装备", none⟩
theorem rule_2a059e1b9798_29 (e : Evidence) :
    positive (review check_2a059e1b9798_29 e) ↔ confirmed check_2a059e1b9798_29 e :=
  positive_iff check_2a059e1b9798_29 e
example : tests check_2a059e1b9798_29 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第三条（节选）　本条例所称秸秆，是指水稻、大（小）麦、玉米、油菜以及其他具有地上茎秆的农作物茎叶。
术语与末尾属类同一对象核对
-/
def check_29dd184984ab_3 : Rule :=
  ⟨"秸秆", "水稻、大（小）麦、玉米、油菜以及其他具有地上茎秆", "农作物茎叶", none⟩
theorem rule_29dd184984ab_3 (e : Evidence) :
    positive (review check_29dd184984ab_3 e) ↔ confirmed check_29dd184984ab_3 e :=
  positive_iff check_29dd184984ab_3 e
example : tests check_29dd184984ab_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
