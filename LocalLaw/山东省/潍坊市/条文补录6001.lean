import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十一条（节选）　承办单位在热线事项办理过程中，发现有本条例第十九条第一款所列情形或者服务对象拒不配合导致无法办理的，应当书面提请市12345热线工作机构审核后终止办理，并向服务对象作出解释。
同案两步履行核对
-/
def check_fd39b590c43e_21 : Rule :=
  ⟨"承办单位在热线事项办理过程中，发现有本条例第十九条第一款所列情形或者服务对象拒不配合导致无法办理的，应当", "书面提请市12345热线工作机构审核后终止办理", "并", "向服务对象作出解释", .must⟩
theorem rule_fd39b590c43e_21 (e : Evidence) :
    review check_fd39b590c43e_21 e = .met ↔ complete check_fd39b590c43e_21 e :=
  met_iff check_fd39b590c43e_21 e
example : tests check_fd39b590c43e_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第二十六条（节选）　对未经批准擅自停止供热、被依法吊销供热经营许可证，以及因不可抗力导致无法保障安全稳定供热的，经市、县（市、区）人民政府批准，供热主管部门应当及时组织应急接管，并在供热范围内公告。
同案两步履行核对
-/
def check_b895a1a5951d_26 : Rule :=
  ⟨"对未经批准擅自停止供热、被依法吊销供热经营许可证，以及因不可抗力导致无法保障安全稳定供热的，经市、县（市、区）人民政府批准，供热主管部门应当", "及时组织应急接管", "并", "在供热范围内公告", .must⟩
theorem rule_b895a1a5951d_26 (e : Evidence) :
    review check_b895a1a5951d_26 e = .met ↔ complete check_b895a1a5951d_26 e :=
  met_iff check_b895a1a5951d_26 e
example : tests check_b895a1a5951d_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第七条（节选）　广播、电视、报刊、网络等新闻媒体应当开展海绵城市建设的公益宣传，引导全社会积极参与海绵城市建设。
并列行动分别核对
-/
def check_4d56495935c9_7 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", "开展海绵城市建设的公益宣传", "", "引导全社会积极参与海绵城市建设", .must⟩
theorem rule_4d56495935c9_7 (e : Evidence) :
    review check_4d56495935c9_7 e = .met ↔ complete check_4d56495935c9_7 e :=
  met_iff check_4d56495935c9_7 e
example : tests check_4d56495935c9_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十一条（节选）　依法批准的青州历史文化名城保护规划、历史文化街区保护规划，应当严格实施，不得擅自修改。
同案履行及禁止核对
-/
def check_b4d17d614b45_11 : Rule :=
  ⟨"依法批准的青州历史文化名城保护规划、历史文化街区保护规划，应当", "严格实施", "不得", "擅自修改", .mustNot⟩
theorem rule_b4d17d614b45_11 (e : Evidence) :
    review check_b4d17d614b45_11 e = .met ↔ complete check_b4d17d614b45_11 e :=
  met_iff check_b4d17d614b45_11 e
example : tests check_b4d17d614b45_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十八条（节选）　风筝文化产业从业者应当诚信经营，不得侵犯他人的注册商标专用权、专利权、著作权等权利。
同案履行及禁止核对
-/
def check_167b85096c28_28 : Rule :=
  ⟨"风筝文化产业从业者应当", "诚信经营", "不得", "侵犯他人的注册商标专用权、专利权、著作权等权利", .mustNot⟩
theorem rule_167b85096c28_28 (e : Evidence) :
    review check_167b85096c28_28 e = .met ↔ complete check_167b85096c28_28 e :=
  met_iff check_167b85096c28_28 e
example : tests check_167b85096c28_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
