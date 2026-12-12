import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第三十五条（节选）　向常务委员会提出法规案，应当同时提出法规草案文本及其说明，并提供法规草案依据稿等必要的参阅资料。
同案两步履行核对
-/
def check_4bf95396d49a_35 : Rule :=
  ⟨"向常务委员会提出法规案，应当", "同时提出法规草案文本及其说明", "并", "提供法规草案依据稿等必要的参阅资料", .must⟩
theorem rule_4bf95396d49a_35 (e : Evidence) :
    review check_4bf95396d49a_35 e = .met ↔ complete check_4bf95396d49a_35 e :=
  met_iff check_4bf95396d49a_35 e
example : tests check_4bf95396d49a_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第五条（节选）　商品交易活动应当遵循平等、自愿、公平、诚实信用的原则，遵守公认的商业道德。
并列行动分别核对
-/
def check_301cf70e3713_5 : Rule :=
  ⟨"商品交易活动应当", "遵循平等、自愿、公平、诚实信用的原则", "", "遵守公认的商业道德", .must⟩
theorem rule_301cf70e3713_5 (e : Evidence) :
    review check_301cf70e3713_5 e = .met ↔ complete check_301cf70e3713_5 e :=
  met_iff check_301cf70e3713_5 e
example : tests check_301cf70e3713_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十一条（节选）　经营者应当依法纳税，并按国家有关规定缴纳市场管理费。
同案两步履行核对
-/
def check_301cf70e3713_21 : Rule :=
  ⟨"经营者应当", "依法纳税", "并", "按国家有关规定缴纳市场管理费", .must⟩
theorem rule_301cf70e3713_21 (e : Evidence) :
    review check_301cf70e3713_21 e = .met ↔ complete check_301cf70e3713_21 e :=
  met_iff check_301cf70e3713_21 e
example : tests check_301cf70e3713_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十二条（节选）　经营者应当在经营场地明显处悬挂营业执照，不得在市场统一划定的经营场地之外摆摊设点。
同案履行及禁止核对
-/
def check_301cf70e3713_22 : Rule :=
  ⟨"经营者应当", "在经营场地明显处悬挂营业执照", "不得", "在市场统一划定的经营场地之外摆摊设点", .mustNot⟩
theorem rule_301cf70e3713_22 (e : Evidence) :
    review check_301cf70e3713_22 e = .met ↔ complete check_301cf70e3713_22 e :=
  met_iff check_301cf70e3713_22 e
example : tests check_301cf70e3713_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第四十四条（节选）　地下管线建设单位及产权、管理单位向市城市建设档案管理机构报送的地下管线工程档案应当真实、准确、完整，不得涂改、伪造。
同案履行及禁止核对
-/
def check_e5f1db6603dc_44 : Rule :=
  ⟨"地下管线建设单位及产权、管理单位向市城市建设档案管理机构报送的地下管线工程档案应当", "真实、准确、完整", "不得", "涂改、伪造", .mustNot⟩
theorem rule_e5f1db6603dc_44 (e : Evidence) :
    review check_e5f1db6603dc_44 e = .met ↔ complete check_e5f1db6603dc_44 e :=
  met_iff check_e5f1db6603dc_44 e
example : tests check_e5f1db6603dc_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三十二条（节选）　现场指挥应当执行市海上搜救中心的指令，并及时向市海上搜救中心报告现场情况和搜救结果。
同案两步履行核对
-/
def check_3c4dcfe661fa_32 : Rule :=
  ⟨"现场指挥应当", "执行市海上搜救中心的指令", "并", "及时向市海上搜救中心报告现场情况和搜救结果", .must⟩
theorem rule_3c4dcfe661fa_32 (e : Evidence) :
    review check_3c4dcfe661fa_32 e = .met ↔ complete check_3c4dcfe661fa_32 e :=
  met_iff check_3c4dcfe661fa_32 e
example : tests check_3c4dcfe661fa_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十六条（节选）　在港区内建设临时性建筑物、构筑物和设施应当经港口主管部门审核同意，并按基本建设程序报批。
同案两步履行核对
-/
def check_4ad8bd349c7e_16 : Rule :=
  ⟨"在港区内建设临时性建筑物、构筑物和设施应当", "经港口主管部门审核同意", "并", "按基本建设程序报批", .must⟩
theorem rule_4ad8bd349c7e_16 (e : Evidence) :
    review check_4ad8bd349c7e_16 e = .met ↔ complete check_4ad8bd349c7e_16 e :=
  met_iff check_4ad8bd349c7e_16 e
example : tests check_4ad8bd349c7e_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
