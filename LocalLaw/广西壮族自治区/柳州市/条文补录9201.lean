import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第三条（节选）　本条例所称广场是指具有一定绿地规模、配置一定景观设施，供公众游憩或者进行纪念、集会、避险等公共活动的开放性空间。
术语与末尾属类同一对象核对
-/
def check_fdcc39418e9d_3 : Rule :=
  ⟨"广场", "具有一定绿地规模、配置一定景观设施，供公众游憩或者进行纪念、集会、避险等公共活动", "开放性空间", none⟩
theorem rule_fdcc39418e9d_3 (e : Evidence) :
    positive (review check_fdcc39418e9d_3 e) ↔ confirmed check_fdcc39418e9d_3 e :=
  positive_iff check_fdcc39418e9d_3 e
example : tests check_fdcc39418e9d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第三条（节选）　（二）专用充电基础设施，是指专为单位特定范围的车辆以及专为公交、环卫等特定领域的车辆提供充换电服务的基础设施。
分项释义同一对象核对
-/
def check_3d6189a46710_3 : Rule :=
  ⟨"专用充电基础设施", "专为单位特定范围的车辆以及专为公交、环卫等特定领域的车辆提供充换电服务", "基础设施", none⟩
theorem rule_3d6189a46710_3 (e : Evidence) :
    positive (review check_3d6189a46710_3 e) ↔ confirmed check_3d6189a46710_3 e :=
  positive_iff check_3d6189a46710_3 e
example : tests check_3d6189a46710_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
