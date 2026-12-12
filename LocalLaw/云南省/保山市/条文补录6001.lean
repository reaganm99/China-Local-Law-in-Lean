import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第四十八条（节选）　常务委员会或者有关委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。
并列行动分别核对
-/
def check_6ff3f224b483_48 : Rule :=
  ⟨"常务委员会或者有关委员会应当", "建立健全立法专家顾问制度", "", "完善立法专家结构和管理办法", .must⟩
theorem rule_6ff3f224b483_48 (e : Evidence) :
    review check_6ff3f224b483_48 e = .met ↔ complete check_6ff3f224b483_48 e :=
  met_iff check_6ff3f224b483_48 e
example : tests check_6ff3f224b483_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第十八条（节选）　运载煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭、覆盖、清洗等措施，不得泄漏、散落、飞扬。
同案履行及禁止核对
-/
def check_d7c4982696b7_18 : Rule :=
  ⟨"运载煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭、覆盖、清洗等措施", "不得", "泄漏、散落、飞扬", .mustNot⟩
theorem rule_d7c4982696b7_18 (e : Evidence) :
    review check_d7c4982696b7_18 e = .met ↔ complete check_d7c4982696b7_18 e :=
  met_iff check_d7c4982696b7_18 e
example : tests check_d7c4982696b7_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第二十四条（节选）　市、县（市、区）人民政府或者有关部门应当组织制定市民公约，指导行业协会、住宅小区等依法制定完善自律自治规范。
并列行动分别核对
-/
def check_124ce75c09d8_24 : Rule :=
  ⟨"市、县（市、区）人民政府或者有关部门应当", "组织制定市民公约", "", "指导行业协会、住宅小区等依法制定完善自律自治规范", .must⟩
theorem rule_124ce75c09d8_24 (e : Evidence) :
    review check_124ce75c09d8_24 e = .met ↔ complete check_124ce75c09d8_24 e :=
  met_iff check_124ce75c09d8_24 e
example : tests check_124ce75c09d8_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第十二条（节选）　在松山战役战场遗址建设控制地带内进行建设活动，应当符合《松山战役旧址文物保护规划》，并经依法批准。
同案两步履行核对
-/
def check_43f55ebdc6cc_12 : Rule :=
  ⟨"在松山战役战场遗址建设控制地带内进行建设活动，应当", "符合《松山战役旧址文物保护规划》", "并", "经依法批准", .must⟩
theorem rule_43f55ebdc6cc_12 (e : Evidence) :
    review check_43f55ebdc6cc_12 e = .met ↔ complete check_43f55ebdc6cc_12 e :=
  met_iff check_43f55ebdc6cc_12 e
example : tests check_43f55ebdc6cc_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第十三条（节选）　任何组织和个人在松山战役战场遗址发现文物，应当报告文物行政主管部门并及时上交，不得隐匿不报或者占为己有。
同案履行及禁止核对
-/
def check_43f55ebdc6cc_13 : Rule :=
  ⟨"任何组织和个人在松山战役战场遗址发现文物，应当", "报告文物行政主管部门并及时上交", "不得", "隐匿不报或者占为己有", .mustNot⟩
theorem rule_43f55ebdc6cc_13 (e : Evidence) :
    review check_43f55ebdc6cc_13 e = .met ↔ complete check_43f55ebdc6cc_13 e :=
  met_iff check_43f55ebdc6cc_13 e
example : tests check_43f55ebdc6cc_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
