import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十八条（节选）　城乡规划主管部门、市城市管理行政执法部门或者有关乡、镇人民政府应当公布举报电话，
同一记录办理事项核对
-/
def check_452da1ed019b_38 : Rule :=
  ⟨"城乡规划主管部门、市城市管理行政执法部门或者有关乡、镇人民政府应当", false, .actPublish, "举报电话"⟩
theorem rule_452da1ed019b_38 (e : Evidence) :
    review check_452da1ed019b_38 e = .matched ↔ backed check_452da1ed019b_38 e :=
  matched_iff check_452da1ed019b_38 e
example : tests check_452da1ed019b_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .matched, .noRecord] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十四条（节选）　市、区人民政府及其有关部门对城市管理中涉及公民、法人和其他组织利益的事项，应当采取听证会、座谈会、登报、互联网发布等形式征求市民和专家的意见。
同一记录办理事项核对
-/
def check_9618c25b6bd6_14 : Rule :=
  ⟨"市、区人民政府及其有关部门对城市管理中涉及公民、法人和其他组织利益的事项，应当", false, .actTake, "听证会、座谈会、登报、互联网发布等形式征求市民和专家的意见"⟩
theorem rule_9618c25b6bd6_14 (e : Evidence) :
    review check_9618c25b6bd6_14 e = .matched ↔ backed check_9618c25b6bd6_14 e :=
  matched_iff check_9618c25b6bd6_14 e
example : tests check_9618c25b6bd6_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第十九条（节选）　工业园区管理机构应当建立突发环境事件风险防范体系，
同一记录办理事项核对
-/
def check_6c695ef1562d_19 : Rule :=
  ⟨"工业园区管理机构应当", false, .actBuild, "突发环境事件风险防范体系"⟩
theorem rule_6c695ef1562d_19 (e : Evidence) :
    review check_6c695ef1562d_19 e = .matched ↔ backed check_6c695ef1562d_19 e :=
  matched_iff check_6c695ef1562d_19 e
example : tests check_6c695ef1562d_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十九条（节选）　施工现场专业人员以及非本市施工、监理单位在昌分支机构管理人员，应当接受建设主管部门的定期监督检查。
同一记录办理事项核对
-/
def check_dd59a274bea0_29 : Rule :=
  ⟨"施工现场专业人员以及非本市施工、监理单位在昌分支机构管理人员，应当", false, .actUndergo, "建设主管部门的定期监督检查"⟩
theorem rule_dd59a274bea0_29 (e : Evidence) :
    review check_dd59a274bea0_29 e = .matched ↔ backed check_dd59a274bea0_29 e :=
  matched_iff check_dd59a274bea0_29 e
example : tests check_dd59a274bea0_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第二十九条（节选）　市人民政府发展改革、交通运输、商务、邮政等部门应当完善城乡物流基础设施，
同一记录办理事项核对
-/
def check_807617607413_29 : Rule :=
  ⟨"市人民政府发展改革、交通运输、商务、邮政等部门应当", false, .actImprove, "城乡物流基础设施"⟩
theorem rule_807617607413_29 (e : Evidence) :
    review check_807617607413_29 e = .matched ↔ backed check_807617607413_29 e :=
  matched_iff check_807617607413_29 e
example : tests check_807617607413_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第四十三条（节选）　市、县（区）人民政府民政、卫生健康、政务服务数据等部门应当建立健全老年人、残疾人等在出行、就医、消费等方面的服务保障措施，
同一记录办理事项核对
-/
def check_807617607413_43 : Rule :=
  ⟨"市、县（区）人民政府民政、卫生健康、政务服务数据等部门应当", false, .actBuildAndImprove, "老年人、残疾人等在出行、就医、消费等方面的服务保障措施"⟩
theorem rule_807617607413_43 (e : Evidence) :
    review check_807617607413_43 e = .matched ↔ backed check_807617607413_43 e :=
  matched_iff check_807617607413_43 e
example : tests check_807617607413_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十三条（节选）　各窗口服务行业、单位应当制定相关文明行为规范引导措施，
同一记录办理事项核对
-/
def check_ba6bf778f9ca_33 : Rule :=
  ⟨"各窗口服务行业、单位应当", false, .actMake, "相关文明行为规范引导措施"⟩
theorem rule_ba6bf778f9ca_33 (e : Evidence) :
    review check_ba6bf778f9ca_33 e = .matched ↔ backed check_ba6bf778f9ca_33 e :=
  matched_iff check_ba6bf778f9ca_33 e
example : tests check_ba6bf778f9ca_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十八条（节选）　抢修室内燃气设施时，用户应当配合抢修人员拆除影响抢修作业的装饰、装修物和其他构筑物。
同一记录办理事项核对
-/
def check_dfc427545f59_28 : Rule :=
  ⟨"抢修室内燃气设施时，用户应当", false, .actAssist, "抢修人员拆除影响抢修作业的装饰、装修物和其他构筑物"⟩
theorem rule_dfc427545f59_28 (e : Evidence) :
    review check_dfc427545f59_28 e = .matched ↔ backed check_dfc427545f59_28 e :=
  matched_iff check_dfc427545f59_28 e
example : tests check_dfc427545f59_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十七条（节选）　禁止吸烟的场所，其管理者或者经营者应当设置醒目的禁止吸烟标识和监管电话，
同一记录办理事项核对
-/
def check_467c592e8ec3_27 : Rule :=
  ⟨"禁止吸烟的场所，其管理者或者经营者应当", false, .actSetUp, "醒目的禁止吸烟标识和监管电话"⟩
theorem rule_467c592e8ec3_27 (e : Evidence) :
    review check_467c592e8ec3_27 e = .matched ↔ backed check_467c592e8ec3_27 e :=
  matched_iff check_467c592e8ec3_27 e
example : tests check_467c592e8ec3_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十一条（节选）　市爱卫会应当建立委员会会议、工作报告、重大事项协调、分级督查考核等制度，
同一记录办理事项核对
-/
def check_467c592e8ec3_31 : Rule :=
  ⟨"市爱卫会应当", false, .actBuild, "委员会会议、工作报告、重大事项协调、分级督查考核等制度"⟩
theorem rule_467c592e8ec3_31 (e : Evidence) :
    review check_467c592e8ec3_31 e = .matched ↔ backed check_467c592e8ec3_31 e :=
  matched_iff check_467c592e8ec3_31 e
example : tests check_467c592e8ec3_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三十六条（节选）　企业职工培训经费使用情况应当接受税务、劳动行政部门检查，
同一记录办理事项核对
-/
def check_d4e08f31507b_36 : Rule :=
  ⟨"企业职工培训经费使用情况应当", false, .actUndergo, "税务、劳动行政部门检查"⟩
theorem rule_d4e08f31507b_36 (e : Evidence) :
    review check_d4e08f31507b_36 e = .matched ↔ backed check_d4e08f31507b_36 e :=
  matched_iff check_d4e08f31507b_36 e
example : tests check_d4e08f31507b_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
