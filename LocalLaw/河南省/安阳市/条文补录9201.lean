import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第四十一条（节选）　城市绿地，指以自然植被和人工植被为主要存在形式的绿地。
术语与末尾属类同一对象核对
-/
def check_8fc54c951ed8_41 : Rule :=
  ⟨"城市绿地", "以自然植被和人工植被为主要存在形式", "绿地", none⟩
theorem rule_8fc54c951ed8_41 (e : Evidence) :
    positive (review check_8fc54c951ed8_41 e) ↔ confirmed check_8fc54c951ed8_41 e :=
  positive_iff check_8fc54c951ed8_41 e
example : tests check_8fc54c951ed8_41 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第二十四条（节选）　本条例所称雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
术语与末尾属类同一对象核对
-/
def check_91f45789c93e_24 : Rule :=
  ⟨"雨水年径流总量控制率", "通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量", "比值", none⟩
theorem rule_91f45789c93e_24 (e : Evidence) :
    positive (review check_91f45789c93e_24 e) ↔ confirmed check_91f45789c93e_24 e :=
  positive_iff check_91f45789c93e_24 e
example : tests check_91f45789c93e_24 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
