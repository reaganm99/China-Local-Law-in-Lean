import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第三十二条（节选）　实施村屯道路硬化应当同时配套建设道路排水、排污沟渠，并与主体工程同时设计、同时施工、同时验收。
同案两步履行核对
-/
def check_72bb4eca39cd_32 : Rule :=
  ⟨"实施村屯道路硬化应当", "同时配套建设道路排水、排污沟渠", "并", "与主体工程同时设计、同时施工、同时验收", .must⟩
theorem rule_72bb4eca39cd_32 (e : Evidence) :
    review check_72bb4eca39cd_32 e = .met ↔ complete check_72bb4eca39cd_32 e :=
  met_iff check_72bb4eca39cd_32 e
example : tests check_72bb4eca39cd_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第四十条（节选）　向污水集中处理设施排放工业废水的企业事业单位和其他生产经营者，应当在排污口建设取样井，并为生态环境、水利部门和受纳废水的污水集中处理设施运营单位提供取样、监测流量的便利条件。
同案两步履行核对
-/
def check_3d2ad24e5d8b_40 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的企业事业单位和其他生产经营者，应当", "在排污口建设取样井", "并", "为生态环境、水利部门和受纳废水的污水集中处理设施运营单位提供取样、监测流量的便利条件", .must⟩
theorem rule_3d2ad24e5d8b_40 (e : Evidence) :
    review check_3d2ad24e5d8b_40 e = .met ↔ complete check_3d2ad24e5d8b_40 e :=
  met_iff check_3d2ad24e5d8b_40 e
example : tests check_3d2ad24e5d8b_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第十七条（节选）　从事食品生产经营应当依法取得生产经营许可或者登记，并按照核准的项目和范围依法生产经营。
同案两步履行核对
-/
def check_17b6ffb4d880_17 : Rule :=
  ⟨"从事食品生产经营应当", "依法取得生产经营许可或者登记", "并", "按照核准的项目和范围依法生产经营", .must⟩
theorem rule_17b6ffb4d880_17 (e : Evidence) :
    review check_17b6ffb4d880_17 e = .met ↔ complete check_17b6ffb4d880_17 e :=
  met_iff check_17b6ffb4d880_17 e
example : tests check_17b6ffb4d880_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
