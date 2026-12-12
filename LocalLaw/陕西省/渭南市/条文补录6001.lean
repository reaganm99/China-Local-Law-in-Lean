import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第十四条（节选）　编制、修订或者调整北部山区生态环境保护总体规划、实施方案、各类专项规划，应当组织专家论证，并征求社会公众意见。
同案两步履行核对
-/
def check_0373655375c3_14 : Rule :=
  ⟨"编制、修订或者调整北部山区生态环境保护总体规划、实施方案、各类专项规划，应当", "组织专家论证", "并", "征求社会公众意见", .must⟩
theorem rule_0373655375c3_14 (e : Evidence) :
    review check_0373655375c3_14 e = .met ↔ complete check_0373655375c3_14 e :=
  met_iff check_0373655375c3_14 e
example : tests check_0373655375c3_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十一条（节选）　任何单位和个人都应当按照有关规定排放污水、分类投放生活垃圾，不得破坏、擅自停用污水处理和生活垃圾分类处理设施。
同案履行及禁止核对
-/
def check_0373655375c3_41 : Rule :=
  ⟨"任何单位和个人都应当", "按照有关规定排放污水、分类投放生活垃圾", "不得", "破坏、擅自停用污水处理和生活垃圾分类处理设施", .mustNot⟩
theorem rule_0373655375c3_41 (e : Evidence) :
    review check_0373655375c3_41 e = .met ↔ complete check_0373655375c3_41 e :=
  met_iff check_0373655375c3_41 e
example : tests check_0373655375c3_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第二十条（节选）　废品回收站点应当围挡、遮盖，不得在居民社区、公共场所堆放、晾晒废品。
同案履行及禁止核对
-/
def check_b8fd2ca845e3_20 : Rule :=
  ⟨"废品回收站点应当", "围挡、遮盖", "不得", "在居民社区、公共场所堆放、晾晒废品", .mustNot⟩
theorem rule_b8fd2ca845e3_20 (e : Evidence) :
    review check_b8fd2ca845e3_20 e = .met ↔ complete check_b8fd2ca845e3_20 e :=
  met_iff check_b8fd2ca845e3_20 e
example : tests check_b8fd2ca845e3_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第二十一条（节选）　非机动车应当在划定的停车区域有序停放，不得影响交通通行和市容。
同案履行及禁止核对
-/
def check_b8fd2ca845e3_21 : Rule :=
  ⟨"非机动车应当", "在划定的停车区域有序停放", "不得", "影响交通通行和市容", .mustNot⟩
theorem rule_b8fd2ca845e3_21 (e : Evidence) :
    review check_b8fd2ca845e3_21 e = .met ↔ complete check_b8fd2ca845e3_21 e :=
  met_iff check_b8fd2ca845e3_21 e
example : tests check_b8fd2ca845e3_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十八条（节选）　建筑垃圾、工程渣土等废弃物应当在指定的地点放置，不得随意倾倒、抛撒或者堆放。
同案履行及禁止核对
-/
def check_b8fd2ca845e3_38 : Rule :=
  ⟨"建筑垃圾、工程渣土等废弃物应当", "在指定的地点放置", "不得", "随意倾倒、抛撒或者堆放", .mustNot⟩
theorem rule_b8fd2ca845e3_38 (e : Evidence) :
    review check_b8fd2ca845e3_38 e = .met ↔ complete check_b8fd2ca845e3_38 e :=
  met_iff check_b8fd2ca845e3_38 e
example : tests check_b8fd2ca845e3_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十八条（节选）　运输煤炭、水泥、石灰、石膏、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_baec4ad0fda2_28 : Rule :=
  ⟨"运输煤炭、水泥、石灰、石膏、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_baec4ad0fda2_28 (e : Evidence) :
    review check_baec4ad0fda2_28 e = .met ↔ complete check_baec4ad0fda2_28 e :=
  met_iff check_baec4ad0fda2_28 e
example : tests check_baec4ad0fda2_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
