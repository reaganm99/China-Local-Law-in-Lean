import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第三条（节选）　本条例所称公园，是指具有良好的景观和较完善的配套设施，具备改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育、防灾避险等功能的公共绿地，包括综合公园、社区公园、相关专类公园和游园等。
释义及其明列示例核对
-/
def check_ad63e44c3c02_3 : Rule :=
  ⟨"公园", "具有良好的景观和较完善的配套设施，具备改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育、防灾避险等功能", "公共绿地", some "综合公园、社区公园、相关专类公园和游园等"⟩
theorem rule_ad63e44c3c02_3 (e : Evidence) :
    positive (review check_ad63e44c3c02_3 e) ↔ confirmed check_ad63e44c3c02_3 e :=
  positive_iff check_ad63e44c3c02_3 e
example : tests check_ad63e44c3c02_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第四十二条（节选）　（一）综合公园，是指功能齐全，适合开展各类户外活动，具有完善的游憩和配套管理服务设施，规模一般不低于十万平方米的公园；
分项释义同一对象核对
-/
def check_ad63e44c3c02_42 : Rule :=
  ⟨"综合公园", "功能齐全，适合开展各类户外活动，具有完善的游憩和配套管理服务设施，规模一般不低于十万平方米", "公园", none⟩
theorem rule_ad63e44c3c02_42 (e : Evidence) :
    positive (review check_ad63e44c3c02_42 e) ↔ confirmed check_ad63e44c3c02_42 e :=
  positive_iff check_ad63e44c3c02_42 e
example : tests check_ad63e44c3c02_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第三十七条（节选）　本条例所称绿地率是指建设工程配套绿化用地面积占建设用地总面积的比例。
术语与末尾属类同一对象核对
-/
def check_1f22c159645e_37 : Rule :=
  ⟨"绿地率", "建设工程配套绿化用地面积占建设用地总面积", "比例", none⟩
theorem rule_1f22c159645e_37 (e : Evidence) :
    positive (review check_1f22c159645e_37 e) ↔ confirmed check_1f22c159645e_37 e :=
  positive_iff check_1f22c159645e_37 e
example : tests check_1f22c159645e_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
