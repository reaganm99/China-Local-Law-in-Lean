import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第五十条（节选）　（一）科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果；
分项释义同一对象核对
-/
def check_e2406d99cb28_50 : Rule :=
  ⟨"科技成果", "通过科学研究与技术开发所产生的具有实用价值", "成果", none⟩
theorem rule_e2406d99cb28_50 (e : Evidence) :
    positive (review check_e2406d99cb28_50 e) ↔ confirmed check_e2406d99cb28_50 e :=
  positive_iff check_e2406d99cb28_50 e
example : tests check_e2406d99cb28_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第四十三条（节选）　（四）历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
分项释义同一对象核对
-/
def check_6a7768162515_43 : Rule :=
  ⟨"历史文化街区", "经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", none⟩
theorem rule_6a7768162515_43 (e : Evidence) :
    positive (review check_6a7768162515_43 e) ↔ confirmed check_6a7768162515_43 e :=
  positive_iff check_6a7768162515_43 e
example : tests check_6a7768162515_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第五十四条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等；
释义及其明列示例核对
-/
def check_0a5e361c8c30_54 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气和人工煤气等"⟩
theorem rule_0a5e361c8c30_54 (e : Evidence) :
    positive (review check_0a5e361c8c30_54 e) ↔ confirmed check_0a5e361c8c30_54 e :=
  positive_iff check_0a5e361c8c30_54 e
example : tests check_0a5e361c8c30_54 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第五十条（节选）　（四）输电线路走廊，是指在计算导线最大风偏和安全距离情况下，35千伏及以上高压架空输电线路两边导线向外侧延伸一定距离所形成的两条平行线之间的专用通道。
分项释义同一对象核对
-/
def check_6609f2a8cf6b_50 : Rule :=
  ⟨"输电线路走廊", "在计算导线最大风偏和安全距离情况下，35千伏及以上高压架空输电线路两边导线向外侧延伸一定距离所形成的两条平行线之间", "专用通道", none⟩
theorem rule_6609f2a8cf6b_50 (e : Evidence) :
    positive (review check_6609f2a8cf6b_50 e) ↔ confirmed check_6609f2a8cf6b_50 e :=
  positive_iff check_6609f2a8cf6b_50 e
example : tests check_6609f2a8cf6b_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第八十六条（节选）　（三）汽车租赁，是指在约定时间内租赁经营者将供租赁的乘用汽车交付承租人使用，收取租赁费用，不提供驾驶劳务的经营方式。
分项释义同一对象核对
-/
def check_12453068b92d_86 : Rule :=
  ⟨"汽车租赁", "在约定时间内租赁经营者将供租赁的乘用汽车交付承租人使用，收取租赁费用，不提供驾驶劳务", "经营方式", none⟩
theorem rule_12453068b92d_86 (e : Evidence) :
    positive (review check_12453068b92d_86 e) ↔ confirmed check_12453068b92d_86 e :=
  positive_iff check_12453068b92d_86 e
example : tests check_12453068b92d_86 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第五十三条（节选）　（一）高速公路是指按照国家公路工程技术标准建设，经验收合格向社会公告，专供汽车分方向、分车道高速行驶并全部控制出入的公路，包括高速公路桥梁、高速公路匝道、匝道桥、高速公路隧道和高速公路渡口；
释义及其明列示例核对
-/
def check_41a05fc83c29_53 : Rule :=
  ⟨"高速公路", "按照国家公路工程技术标准建设，经验收合格向社会公告，专供汽车分方向、分车道高速行驶并全部控制出入", "公路", some "高速公路桥梁、高速公路匝道、匝道桥、高速公路隧道和高速公路渡口"⟩
theorem rule_41a05fc83c29_53 (e : Evidence) :
    positive (review check_41a05fc83c29_53 e) ↔ confirmed check_41a05fc83c29_53 e :=
  positive_iff check_41a05fc83c29_53 e
example : tests check_41a05fc83c29_53 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
