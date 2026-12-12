import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第二十条（节选）　市人大常委会关于重大事项的决定、决议，有关国家机关应当认真执行，并在决定、决议规定的时间内或者决定、决议生效后六个月内向市人大常委会报告执行情况；
同案两步履行核对
-/
def check_e38eebb4a9e8_20 : Rule :=
  ⟨"市人大常委会关于重大事项的决定、决议，有关国家机关应当", "认真执行", "并", "在决定、决议规定的时间内或者决定、决议生效后六个月内向市人大常委会报告执行情况", .must⟩
theorem rule_e38eebb4a9e8_20 (e : Evidence) :
    review check_e38eebb4a9e8_20 e = .met ↔ complete check_e38eebb4a9e8_20 e :=
  met_iff check_e38eebb4a9e8_20 e
example : tests check_e38eebb4a9e8_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第十一条（节选）　房屋室内装饰装修专业技术人员和特种作业人员，应当接受专业技能培训，实行持证上岗。
并列行动分别核对
-/
def check_41179af19f2f_11 : Rule :=
  ⟨"房屋室内装饰装修专业技术人员和特种作业人员，应当", "接受专业技能培训", "", "实行持证上岗", .must⟩
theorem rule_41179af19f2f_11 (e : Evidence) :
    review check_41179af19f2f_11 e = .met ↔ complete check_41179af19f2f_11 e :=
  met_iff check_41179af19f2f_11 e
example : tests check_41179af19f2f_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第八条（节选）　新建、改建、扩建各类建筑物，应当根据停车场专项规划和停车场配建标准建设停车场，并与主体建筑同时设计、同时施工、同时使用。
同案两步履行核对
-/
def check_e342a16ff523_8 : Rule :=
  ⟨"新建、改建、扩建各类建筑物，应当", "根据停车场专项规划和停车场配建标准建设停车场", "并", "与主体建筑同时设计、同时施工、同时使用", .must⟩
theorem rule_e342a16ff523_8 (e : Evidence) :
    review check_e342a16ff523_8 e = .met ↔ complete check_e342a16ff523_8 e :=
  met_iff check_e342a16ff523_8 e
example : tests check_e342a16ff523_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第三十九条（节选）　有关部门对残疾人联合会提出的意见或者建议应当按照规定调查处理，并及时将处理情况书面告知残疾人联合会。
同案两步履行核对
-/
def check_c08150552c65_39 : Rule :=
  ⟨"有关部门对残疾人联合会提出的意见或者建议应当", "按照规定调查处理", "并", "及时将处理情况书面告知残疾人联合会", .must⟩
theorem rule_c08150552c65_39 (e : Evidence) :
    review check_c08150552c65_39 e = .met ↔ complete check_c08150552c65_39 e :=
  met_iff check_c08150552c65_39 e
example : tests check_c08150552c65_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
