import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当对本级人民政府有关部门执行本条例情况进行监督，并将执行情况作为年度和任期考核的重要内容。
同案两步履行核对
-/
def check_bc5d833a08e2_32 : Rule :=
  ⟨"市、县（市、区）人民政府应当", "对本级人民政府有关部门执行本条例情况进行监督", "并", "将执行情况作为年度和任期考核的重要内容", .must⟩
theorem rule_bc5d833a08e2_32 (e : Evidence) :
    review check_bc5d833a08e2_32 e = .met ↔ complete check_bc5d833a08e2_32 e :=
  met_iff check_bc5d833a08e2_32 e
example : tests check_bc5d833a08e2_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第三十五条（节选）　装饰、装修房屋产生的建筑垃圾和废弃家具、家用电器等大件垃圾，应当按照物业服务企业或者居（村）民委员会指定的地点堆放，不得随意堆放、倾倒。
同案履行及禁止核对
-/
def check_c7acdcf67786_35 : Rule :=
  ⟨"装饰、装修房屋产生的建筑垃圾和废弃家具、家用电器等大件垃圾，应当", "按照物业服务企业或者居（村）民委员会指定的地点堆放", "不得", "随意堆放、倾倒", .mustNot⟩
theorem rule_c7acdcf67786_35 (e : Evidence) :
    review check_c7acdcf67786_35 e = .met ↔ complete check_c7acdcf67786_35 e :=
  met_iff check_c7acdcf67786_35 e
example : tests check_c7acdcf67786_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第四十条（节选）　维修管道、清疏河道或者排水管（沟）等产生的淤泥、污物，施工单位应当直接装入运输车辆，不得堆放在城市道路上。
同案履行及禁止核对
-/
def check_c7acdcf67786_40 : Rule :=
  ⟨"维修管道、清疏河道或者排水管（沟）等产生的淤泥、污物，施工单位应当", "直接装入运输车辆", "不得", "堆放在城市道路上", .mustNot⟩
theorem rule_c7acdcf67786_40 (e : Evidence) :
    review check_c7acdcf67786_40 e = .met ↔ complete check_c7acdcf67786_40 e :=
  met_iff check_c7acdcf67786_40 e
example : tests check_c7acdcf67786_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第四十一条（节选）　在城市道路上运输垃圾、渣土、砂石、土方、灰浆、粪便等散装或者流体物料的车辆，应当采取密封、包扎、覆盖等措施防止物料散落、飞扬或者泄漏，并按照规定的路线、时段行驶。
同案两步履行核对
-/
def check_c7acdcf67786_41 : Rule :=
  ⟨"在城市道路上运输垃圾、渣土、砂石、土方、灰浆、粪便等散装或者流体物料的车辆，应当", "采取密封、包扎、覆盖等措施防止物料散落、飞扬或者泄漏", "并", "按照规定的路线、时段行驶", .must⟩
theorem rule_c7acdcf67786_41 (e : Evidence) :
    review check_c7acdcf67786_41 e = .met ↔ complete check_c7acdcf67786_41 e :=
  met_iff check_c7acdcf67786_41 e
example : tests check_c7acdcf67786_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第十二条（节选）　编制河道保护与管理规划应当进行全面调查和科学评估，并通过论证会、听证会或者其他方式征求社会公众的意见。
同案两步履行核对
-/
def check_1804721f0bae_12 : Rule :=
  ⟨"编制河道保护与管理规划应当", "进行全面调查和科学评估", "并", "通过论证会、听证会或者其他方式征求社会公众的意见", .must⟩
theorem rule_1804721f0bae_12 (e : Evidence) :
    review check_1804721f0bae_12 e = .met ↔ complete check_1804721f0bae_12 e :=
  met_iff check_1804721f0bae_12 e
example : tests check_1804721f0bae_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十二条（节选）　跨汛期施工的工程项目，应当制定安全度汛措施，并事先报有管理权限的水行政主管部门审查同意。
同案两步履行核对
-/
def check_1804721f0bae_22 : Rule :=
  ⟨"跨汛期施工的工程项目，应当", "制定安全度汛措施", "并", "事先报有管理权限的水行政主管部门审查同意", .must⟩
theorem rule_1804721f0bae_22 (e : Evidence) :
    review check_1804721f0bae_22 e = .met ↔ complete check_1804721f0bae_22 e :=
  met_iff check_1804721f0bae_22 e
example : tests check_1804721f0bae_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第十三条（节选）　纳入清单的网格化服务管理事项，网格联动部门应当配备专门人员处置化解，提供必要的政策咨询、教育培训、业务指导、信息支持和经费保障。
并列行动分别核对
-/
def check_b000c7a555cc_13 : Rule :=
  ⟨"纳入清单的网格化服务管理事项，网格联动部门应当", "配备专门人员处置化解", "", "提供必要的政策咨询、教育培训、业务指导、信息支持和经费保障", .must⟩
theorem rule_b000c7a555cc_13 (e : Evidence) :
    review check_b000c7a555cc_13 e = .met ↔ complete check_b000c7a555cc_13 e :=
  met_iff check_b000c7a555cc_13 e
example : tests check_b000c7a555cc_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
