import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十一条（节选）　建筑施工企业或者农村建筑工匠承揽设计、施工业务，应当具有相应的资质，并对承揽的农村自建房屋施工质量和现场安全承担责任。
同案两步履行核对
-/
def check_853157b2be41_11 : Rule :=
  ⟨"建筑施工企业或者农村建筑工匠承揽设计、施工业务，应当", "具有相应的资质", "并", "对承揽的农村自建房屋施工质量和现场安全承担责任", .must⟩
theorem rule_853157b2be41_11 (e : Evidence) :
    review check_853157b2be41_11 e = .met ↔ complete check_853157b2be41_11 e :=
  met_iff check_853157b2be41_11 e
example : tests check_853157b2be41_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推动本行政区域社会主义精神文明建设。
并列行动分别核对
-/
def check_88a1a68cbcbc_7 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推动本行政区域社会主义精神文明建设", .must⟩
theorem rule_88a1a68cbcbc_7 (e : Evidence) :
    review check_88a1a68cbcbc_7 e = .met ↔ complete check_88a1a68cbcbc_7 e :=
  met_iff check_88a1a68cbcbc_7 e
example : tests check_88a1a68cbcbc_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十六条（节选）　法规解释应当坚持法制统一原则，不得违背或者超越上位法的规定。
同案履行及禁止核对
-/
def check_88a1a68cbcbc_56 : Rule :=
  ⟨"法规解释应当", "坚持法制统一原则", "不得", "违背或者超越上位法的规定", .mustNot⟩
theorem rule_88a1a68cbcbc_56 (e : Evidence) :
    review check_88a1a68cbcbc_56 e = .met ↔ complete check_88a1a68cbcbc_56 e :=
  met_iff check_88a1a68cbcbc_56 e
example : tests check_88a1a68cbcbc_56 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三十二条（节选）　节约用水设施应当与主体工程同时设计、同时施工、同时投入使用，不得擅自停止使用。
同案履行及禁止核对
-/
def check_f00cbfab531b_32 : Rule :=
  ⟨"节约用水设施应当", "与主体工程同时设计、同时施工、同时投入使用", "不得", "擅自停止使用", .mustNot⟩
theorem rule_f00cbfab531b_32 (e : Evidence) :
    review check_f00cbfab531b_32 e = .met ↔ complete check_f00cbfab531b_32 e :=
  met_iff check_f00cbfab531b_32 e
example : tests check_f00cbfab531b_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十二条（节选）　城市建成区内河道及河流沿线、道路沿线、临时闲置土地、建设工地中的裸露地面及其他裸露地面，有关部门应当制定防治方案，并依法采取绿化、硬化、遮盖或者透水铺装等措施防治扬尘污染。
同案两步履行核对
-/
def check_e7df511470a1_22 : Rule :=
  ⟨"城市建成区内河道及河流沿线、道路沿线、临时闲置土地、建设工地中的裸露地面及其他裸露地面，有关部门应当", "制定防治方案", "并", "依法采取绿化、硬化、遮盖或者透水铺装等措施防治扬尘污染", .must⟩
theorem rule_e7df511470a1_22 (e : Evidence) :
    review check_e7df511470a1_22 e = .met ↔ complete check_e7df511470a1_22 e :=
  met_iff check_e7df511470a1_22 e
example : tests check_e7df511470a1_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十三条（节选）　车站、商场、广场、公园、影剧院、宾馆、居民小区等公共场所，应当设置健康教育宣传栏，开展健康教育宣传。
并列行动分别核对
-/
def check_3ae52e018cc5_13 : Rule :=
  ⟨"车站、商场、广场、公园、影剧院、宾馆、居民小区等公共场所，应当", "设置健康教育宣传栏", "", "开展健康教育宣传", .must⟩
theorem rule_3ae52e018cc5_13 (e : Evidence) :
    review check_3ae52e018cc5_13 e = .met ↔ complete check_3ae52e018cc5_13 e :=
  met_iff check_3ae52e018cc5_13 e
example : tests check_3ae52e018cc5_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
