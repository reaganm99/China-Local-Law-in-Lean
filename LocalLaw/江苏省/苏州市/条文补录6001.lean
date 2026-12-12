import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十九条（节选）　城市更新项目中存在保留建筑的，建设用地使用权出让合同或者划拨决定书中应当明确保留建筑处置方案，并依法办理规划、建设和不动产登记手续。
同案两步履行核对
-/
def check_58fa8103b34b_29 : Rule :=
  ⟨"城市更新项目中存在保留建筑的，建设用地使用权出让合同或者划拨决定书中应当", "明确保留建筑处置方案", "并", "依法办理规划、建设和不动产登记手续", .must⟩
theorem rule_58fa8103b34b_29 (e : Evidence) :
    review check_58fa8103b34b_29 e = .met ↔ complete check_58fa8103b34b_29 e :=
  met_iff check_58fa8103b34b_29 e
example : tests check_58fa8103b34b_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十三条（节选）　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当落实综合行政执法体制改革要求，加强综合执法、联合执法、协作执法的组织协调。
并列行动分别核对
-/
def check_e1b40d7d1d8a_13 : Rule :=
  ⟨"县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当", "落实综合行政执法体制改革要求", "", "加强综合执法、联合执法、协作执法的组织协调", .must⟩
theorem rule_e1b40d7d1d8a_13 (e : Evidence) :
    review check_e1b40d7d1d8a_13 e = .met ↔ complete check_e1b40d7d1d8a_13 e :=
  met_iff check_e1b40d7d1d8a_13 e
example : tests check_e1b40d7d1d8a_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第十一条（节选）　对文物保护单位进行修缮，应当根据文物保护单位的级别报相应的文物行政主管部门批准，并按照批准的修缮计划、工程设计方案以及相关技术规范实施。
同案两步履行核对
-/
def check_2e2051e25932_11 : Rule :=
  ⟨"对文物保护单位进行修缮，应当", "根据文物保护单位的级别报相应的文物行政主管部门批准", "并", "按照批准的修缮计划、工程设计方案以及相关技术规范实施", .must⟩
theorem rule_2e2051e25932_11 (e : Evidence) :
    review check_2e2051e25932_11 e = .met ↔ complete check_2e2051e25932_11 e :=
  met_iff check_2e2051e25932_11 e
example : tests check_2e2051e25932_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二十二条（节选）　工会、共产主义青年团、妇女联合会、文学艺术界联合会、科学技术协会、残疾人联合会等人民团体，应当提供职工教育、青少年社会实践、家庭教育、文学艺术教学、科学技术普及、残疾人教育等终身学习资源，开展终身学习活动。
并列行动分别核对
-/
def check_20e22f94e454_22 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、文学艺术界联合会、科学技术协会、残疾人联合会等人民团体，应当", "提供职工教育、青少年社会实践、家庭教育、文学艺术教学、科学技术普及、残疾人教育等终身学习资源", "", "开展终身学习活动", .must⟩
theorem rule_20e22f94e454_22 (e : Evidence) :
    review check_20e22f94e454_22 e = .met ↔ complete check_20e22f94e454_22 e :=
  met_iff check_20e22f94e454_22 e
example : tests check_20e22f94e454_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
