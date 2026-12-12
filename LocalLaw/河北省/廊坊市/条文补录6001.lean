import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_e3cf3aa6b199_10 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_e3cf3aa6b199_10 (e : Evidence) :
    review check_e3cf3aa6b199_10 e = .met ↔ complete check_e3cf3aa6b199_10 e :=
  met_iff check_e3cf3aa6b199_10 e
example : tests check_e3cf3aa6b199_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第十八条（节选）　城市公园绿地建设应当与城市规模匹配，并符合防灾避险要求。
同案两步履行核对
-/
def check_ed712c418b8c_18 : Rule :=
  ⟨"城市公园绿地建设应当", "与城市规模匹配", "并", "符合防灾避险要求", .must⟩
theorem rule_ed712c418b8c_18 (e : Evidence) :
    review check_ed712c418b8c_18 e = .met ↔ complete check_ed712c418b8c_18 e :=
  met_iff check_ed712c418b8c_18 e
example : tests check_ed712c418b8c_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第九条（节选）　任何单位和个人都应当尊重市容和环境卫生作业人员的劳动，不得妨碍、阻挠市容和环境卫生作业人员履行职责。
同案履行及禁止核对
-/
def check_7b42560fa6aa_9 : Rule :=
  ⟨"任何单位和个人都应当", "尊重市容和环境卫生作业人员的劳动", "不得", "妨碍、阻挠市容和环境卫生作业人员履行职责", .mustNot⟩
theorem rule_7b42560fa6aa_9 (e : Evidence) :
    review check_7b42560fa6aa_9 e = .met ↔ complete check_7b42560fa6aa_9 e :=
  met_iff check_7b42560fa6aa_9 e
example : tests check_7b42560fa6aa_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十六条（节选）　装饰、装修房屋产生的建筑垃圾应当在物业服务企业或者居（村）民委员会指定的地点堆放，并与生活垃圾和其他废弃物分别归集。
同案两步履行核对
-/
def check_7b42560fa6aa_26 : Rule :=
  ⟨"装饰、装修房屋产生的建筑垃圾应当", "在物业服务企业或者居（村）民委员会指定的地点堆放", "并", "与生活垃圾和其他废弃物分别归集", .must⟩
theorem rule_7b42560fa6aa_26 (e : Evidence) :
    review check_7b42560fa6aa_26 e = .met ↔ complete check_7b42560fa6aa_26 e :=
  met_iff check_7b42560fa6aa_26 e
example : tests check_7b42560fa6aa_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第二十五条（节选）　志愿服务经费的筹集、使用和管理应当公开，并依法接受有关部门、志愿者、捐赠人和社会的监督。
同案两步履行核对
-/
def check_17ad3fe628fc_25 : Rule :=
  ⟨"志愿服务经费的筹集、使用和管理应当", "公开", "并", "依法接受有关部门、志愿者、捐赠人和社会的监督", .must⟩
theorem rule_17ad3fe628fc_25 (e : Evidence) :
    review check_17ad3fe628fc_25 e = .met ↔ complete check_17ad3fe628fc_25 e :=
  met_iff check_17ad3fe628fc_25 e
example : tests check_17ad3fe628fc_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第十二条（节选）　与学校、幼儿园毗邻的主干道应当设置安全设施，保障学生安全通行。
并列行动分别核对
-/
def check_e347f538f52d_12 : Rule :=
  ⟨"与学校、幼儿园毗邻的主干道应当", "设置安全设施", "", "保障学生安全通行", .must⟩
theorem rule_e347f538f52d_12 (e : Evidence) :
    review check_e347f538f52d_12 e = .met ↔ complete check_e347f538f52d_12 e :=
  met_iff check_e347f538f52d_12 e
example : tests check_e347f538f52d_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
