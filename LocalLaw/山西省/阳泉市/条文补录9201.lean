import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第五十一条（节选）　（三）绿线，是指城市各类绿地范围的控制线。
分项释义同一对象核对
-/
def check_6b9dbf899700_51 : Rule :=
  ⟨"绿线", "城市各类绿地范围", "控制线", none⟩
theorem rule_6b9dbf899700_51 (e : Evidence) :
    positive (review check_6b9dbf899700_51 e) ↔ confirmed check_6b9dbf899700_51 e :=
  positive_iff check_6b9dbf899700_51 e
example : tests check_6b9dbf899700_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三条（节选）　本条例所称电动自行车是指以蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能，符合强制性国家标准的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_6d4f4192b9b5_3 : Rule :=
  ⟨"电动自行车", "以蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能，符合强制性国家标准", "两轮自行车", none⟩
theorem rule_6d4f4192b9b5_3 (e : Evidence) :
    positive (review check_6d4f4192b9b5_3 e) ↔ confirmed check_6d4f4192b9b5_3 e :=
  positive_iff check_6d4f4192b9b5_3 e
example : tests check_6d4f4192b9b5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
