import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十八条（节选）　提出市级国家机关领导人员候选人的提名人，应当书面向会议介绍候选人的基本情况和提名理由，并对市人大代表提出的问题作口头或者书面说明。
同案两步履行核对
-/
def check_6dfd6f3d15ff_48 : Rule :=
  ⟨"提出市级国家机关领导人员候选人的提名人，应当", "书面向会议介绍候选人的基本情况和提名理由", "并", "对市人大代表提出的问题作口头或者书面说明", .must⟩
theorem rule_6dfd6f3d15ff_48 (e : Evidence) :
    review check_6dfd6f3d15ff_48 e = .met ↔ complete check_6dfd6f3d15ff_48 e :=
  met_iff check_6dfd6f3d15ff_48 e
example : tests check_6dfd6f3d15ff_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推动本行政区域社会主义精神文明建设。
并列行动分别核对
-/
def check_c616770fb9e7_6 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推动本行政区域社会主义精神文明建设", .must⟩
theorem rule_c616770fb9e7_6 (e : Evidence) :
    review check_c616770fb9e7_6 e = .met ↔ complete check_c616770fb9e7_6 e :=
  met_iff check_c616770fb9e7_6 e
example : tests check_c616770fb9e7_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十九条（节选）　提请常务委员会审议的法规案，应当于常务委员会会议举行的三十日前报送常务委员会办公室，并附法规案文本和说明以及有关资料。
同案两步履行核对
-/
def check_c616770fb9e7_39 : Rule :=
  ⟨"提请常务委员会审议的法规案，应当", "于常务委员会会议举行的三十日前报送常务委员会办公室", "并", "附法规案文本和说明以及有关资料", .must⟩
theorem rule_c616770fb9e7_39 (e : Evidence) :
    review check_c616770fb9e7_39 e = .met ↔ complete check_c616770fb9e7_39 e :=
  met_iff check_c616770fb9e7_39 e
example : tests check_c616770fb9e7_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第十八条（节选）　居民装修房屋和不需办理施工许可的小型工程产生的建筑垃圾，应当与生活垃圾分别收集，并堆放到指定地点。
同案两步履行核对
-/
def check_266a91480f88_18 : Rule :=
  ⟨"居民装修房屋和不需办理施工许可的小型工程产生的建筑垃圾，应当", "与生活垃圾分别收集", "并", "堆放到指定地点", .must⟩
theorem rule_266a91480f88_18 (e : Evidence) :
    review check_266a91480f88_18 e = .met ↔ complete check_266a91480f88_18 e :=
  met_iff check_266a91480f88_18 e
example : tests check_266a91480f88_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十六条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_65fbfef5b1cd_26 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_65fbfef5b1cd_26 (e : Evidence) :
    review check_65fbfef5b1cd_26 e = .met ↔ complete check_65fbfef5b1cd_26 e :=
  met_iff check_65fbfef5b1cd_26 e
example : tests check_65fbfef5b1cd_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十七条（节选）　对长城及古堡进行勘察或者田野勘探应当运用考古学方法，不得对长城及古堡基址进行破坏性挖掘、勘探。
同案履行及禁止核对
-/
def check_daef48505913_17 : Rule :=
  ⟨"对长城及古堡进行勘察或者田野勘探应当", "运用考古学方法", "不得", "对长城及古堡基址进行破坏性挖掘、勘探", .mustNot⟩
theorem rule_daef48505913_17 (e : Evidence) :
    review check_daef48505913_17 e = .met ↔ complete check_daef48505913_17 e :=
  met_iff check_daef48505913_17 e
example : tests check_daef48505913_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
