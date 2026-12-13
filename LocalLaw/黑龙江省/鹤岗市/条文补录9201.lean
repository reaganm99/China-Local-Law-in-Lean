import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第三条（节选）　本条例所称广场，是指由建筑、道路或者绿化带围合而成，配置一定的公共设施，具有一定的公共绿地规模和景观设施，供公众游憩、健身、娱乐或者进行纪念、避险等公共活动的开放性空间。
术语与末尾属类同一对象核对
-/
def check_2908e4d3bf54_3 : Rule :=
  ⟨"广场", "由建筑、道路或者绿化带围合而成，配置一定的公共设施，具有一定的公共绿地规模和景观设施，供公众游憩、健身、娱乐或者进行纪念、避险等公共活动", "开放性空间", none⟩
theorem rule_2908e4d3bf54_3 (e : Evidence) :
    positive (review check_2908e4d3bf54_3 e) ↔ confirmed check_2908e4d3bf54_3 e :=
  positive_iff check_2908e4d3bf54_3 e
example : tests check_2908e4d3bf54_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
