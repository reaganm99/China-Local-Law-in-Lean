import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第二十五条（节选）　机动车驾驶人在道路停车泊位停放车辆的，应当按照规定停放，不得持续占用免费道路停车泊位超过四十八小时。
同案履行及禁止核对
-/
def check_7425016024ba_25 : Rule :=
  ⟨"机动车驾驶人在道路停车泊位停放车辆的，应当", "按照规定停放", "不得", "持续占用免费道路停车泊位超过四十八小时", .mustNot⟩
theorem rule_7425016024ba_25 (e : Evidence) :
    review check_7425016024ba_25 e = .met ↔ complete check_7425016024ba_25 e :=
  met_iff check_7425016024ba_25 e
example : tests check_7425016024ba_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十八条（节选）　列入六堡茶文化保护名录的茶园、厂房、茶仓等重要场所，应当采取保护协议等方式进行管理，不得擅自改变其原有用途性质。
同案履行及禁止核对
-/
def check_679791455ea8_18 : Rule :=
  ⟨"列入六堡茶文化保护名录的茶园、厂房、茶仓等重要场所，应当", "采取保护协议等方式进行管理", "不得", "擅自改变其原有用途性质", .mustNot⟩
theorem rule_679791455ea8_18 (e : Evidence) :
    review check_679791455ea8_18 e = .met ↔ complete check_679791455ea8_18 e :=
  met_iff check_679791455ea8_18 e
example : tests check_679791455ea8_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十条（节选）　饲养宠物应当遵守有关规定，不得影响环境卫生。
同案履行及禁止核对
-/
def check_51a243f639ad_30 : Rule :=
  ⟨"饲养宠物应当", "遵守有关规定", "不得", "影响环境卫生", .mustNot⟩
theorem rule_51a243f639ad_30 (e : Evidence) :
    review check_51a243f639ad_30 e = .met ↔ complete check_51a243f639ad_30 e :=
  met_iff check_51a243f639ad_30 e
example : tests check_51a243f639ad_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十六条（节选）　在城市道路运输建筑土方、建筑垃圾、渣土和散装物料以及灰浆等流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒，并按照规定时间、路线行驶。
同案两步履行核对
-/
def check_51a243f639ad_36 : Rule :=
  ⟨"在城市道路运输建筑土方、建筑垃圾、渣土和散装物料以及灰浆等流体物料的车辆，应当", "采取密闭或者其他措施防止物料遗撒", "并", "按照规定时间、路线行驶", .must⟩
theorem rule_51a243f639ad_36 (e : Evidence) :
    review check_51a243f639ad_36 e = .met ↔ complete check_51a243f639ad_36 e :=
  met_iff check_51a243f639ad_36 e
example : tests check_51a243f639ad_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十七条（节选）　城市新区开发、旧区改建、住宅小区建设、道路改扩或者其他大型公用建筑建设，应当按照城市环境卫生标准配套建设公共厕所、垃圾中转站、分类式垃圾屋等环境卫生设施，并与其主体工程同时设计、同时施工、同时验收、同时投入使用。
同案两步履行核对
-/
def check_51a243f639ad_37 : Rule :=
  ⟨"城市新区开发、旧区改建、住宅小区建设、道路改扩或者其他大型公用建筑建设，应当", "按照城市环境卫生标准配套建设公共厕所、垃圾中转站、分类式垃圾屋等环境卫生设施", "并", "与其主体工程同时设计、同时施工、同时验收、同时投入使用", .must⟩
theorem rule_51a243f639ad_37 (e : Evidence) :
    review check_51a243f639ad_37 e = .met ↔ complete check_51a243f639ad_37 e :=
  met_iff check_51a243f639ad_37 e
example : tests check_51a243f639ad_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
