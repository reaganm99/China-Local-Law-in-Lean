import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第十六条（节选）　开发区国有土地使用权出让应当签订土地使用合同明确土地使用条件和期限。
同一记录办理事项核对
-/
def check_da0d7566ae59_16 : Rule :=
  ⟨"开发区国有土地使用权出让应当", false, .actSign, "土地使用合同明确土地使用条件和期限"⟩
theorem rule_da0d7566ae59_16 (e : Evidence) :
    review check_da0d7566ae59_16 e = .matched ↔ backed check_da0d7566ae59_16 e :=
  matched_iff check_da0d7566ae59_16 e
example : tests check_da0d7566ae59_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第二十八条（节选）　业主大会成立前，前期物业服务合同和临时管理规约应当明确约定车辆停车管理以及车辆违规停放处理措施等内容。
同一记录办理事项核对
-/
def check_22daafd5699d_28 : Rule :=
  ⟨"业主大会成立前，前期物业服务合同和临时管理规约应当", false, .actSpecify, "约定车辆停车管理以及车辆违规停放处理措施等内容"⟩
theorem rule_22daafd5699d_28 (e : Evidence) :
    review check_22daafd5699d_28 e = .matched ↔ backed check_22daafd5699d_28 e :=
  matched_iff check_22daafd5699d_28 e
example : tests check_22daafd5699d_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第二十四条（节选）　在管廊安全控制区与既有管线保护区重叠的区域内，需要施工作业的，应当遵循相互避让规则，
同一记录办理事项核对
-/
def check_a61a62e2ed06_24 : Rule :=
  ⟨"在管廊安全控制区与既有管线保护区重叠的区域内，需要施工作业的，应当", false, .actFollow, "相互避让规则"⟩
theorem rule_a61a62e2ed06_24 (e : Evidence) :
    review check_a61a62e2ed06_24 e = .matched ↔ backed check_a61a62e2ed06_24 e :=
  matched_iff check_a61a62e2ed06_24 e
example : tests check_a61a62e2ed06_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的立法指导思想和原则，
同一记录办理事项核对
-/
def check_1cf7b48db569_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的立法指导思想和原则"⟩
theorem rule_1cf7b48db569_3 (e : Evidence) :
    review check_1cf7b48db569_3 e = .matched ↔ backed check_1cf7b48db569_3 e :=
  matched_iff check_1cf7b48db569_3 e
example : tests check_1cf7b48db569_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第七条（节选）　申请在原有城市桥梁上敷设或者架设各种市政管线、电力线、信息通信线等设施的，申请人应当提交桥梁原设计单位出具的技术安全意见及相关材料，
同一记录办理事项核对
-/
def check_3146eda80855_7 : Rule :=
  ⟨"申请在原有城市桥梁上敷设或者架设各种市政管线、电力线、信息通信线等设施的，申请人应当", false, .actSubmit, "桥梁原设计单位出具的技术安全意见及相关材料"⟩
theorem rule_3146eda80855_7 (e : Evidence) :
    review check_3146eda80855_7 e = .matched ↔ backed check_3146eda80855_7 e :=
  matched_iff check_3146eda80855_7 e
example : tests check_3146eda80855_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第十三条（节选）　大明山保护总体规划的编制，应当落实绿色发展理念，
同一记录办理事项核对
-/
def check_594d0714b7a3_13 : Rule :=
  ⟨"大明山保护总体规划的编制，应当", false, .actImplement, "绿色发展理念"⟩
theorem rule_594d0714b7a3_13 (e : Evidence) :
    review check_594d0714b7a3_13 e = .matched ↔ backed check_594d0714b7a3_13 e :=
  matched_iff check_594d0714b7a3_13 e
example : tests check_594d0714b7a3_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第十六条（节选）　城郊结合部、开发区和工业园区等区域的道路及乡镇主要街道，应当采取机械化吸尘式清扫、洒水、冲洗等防尘措施。
同一记录办理事项核对
-/
def check_24ad716a342c_16 : Rule :=
  ⟨"城郊结合部、开发区和工业园区等区域的道路及乡镇主要街道，应当", false, .actTake, "机械化吸尘式清扫、洒水、冲洗等防尘措施"⟩
theorem rule_24ad716a342c_16 (e : Evidence) :
    review check_24ad716a342c_16 e = .matched ↔ backed check_24ad716a342c_16 e :=
  matched_iff check_24ad716a342c_16 e
example : tests check_24ad716a342c_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十四条（节选）　大中型水库和重要的小型水库应当建立水情自动测报和调度系统。
同一记录办理事项核对
-/
def check_1577178cee66_14 : Rule :=
  ⟨"大中型水库和重要的小型水库应当", false, .actBuild, "水情自动测报和调度系统"⟩
theorem rule_1577178cee66_14 (e : Evidence) :
    review check_1577178cee66_14 e = .matched ↔ backed check_1577178cee66_14 e :=
  matched_iff check_1577178cee66_14 e
example : tests check_1577178cee66_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二十条（节选）　水库周边第一重山脊线内的林木不属于水源涵养林的，市、县（区）人民政府应当作出规划，
同一记录办理事项核对
-/
def check_1577178cee66_20 : Rule :=
  ⟨"水库周边第一重山脊线内的林木不属于水源涵养林的，市、县（区）人民政府应当", false, .actRender, "规划"⟩
theorem rule_1577178cee66_20 (e : Evidence) :
    review check_1577178cee66_20 e = .matched ↔ backed check_1577178cee66_20 e :=
  matched_iff check_1577178cee66_20 e
example : tests check_1577178cee66_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十一条（节选）　机关事务管理等部门应当编制禁止和限制采购的一次性办公用品目录。
同一记录办理事项核对
-/
def check_6a263c1c4962_31 : Rule :=
  ⟨"机关事务管理等部门应当", false, .actPrepare, "禁止和限制采购的一次性办公用品目录"⟩
theorem rule_6a263c1c4962_31 (e : Evidence) :
    review check_6a263c1c4962_31 e = .matched ↔ backed check_6a263c1c4962_31 e :=
  matched_iff check_6a263c1c4962_31 e
example : tests check_6a263c1c4962_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十一条（节选）　城中村应当划定符合安全条件的电动自行车集中停放区域和临时充电点。
同一记录办理事项核对
-/
def check_35a80e532b79_31 : Rule :=
  ⟨"城中村应当", false, .actDemarcate, "符合安全条件的电动自行车集中停放区域和临时充电点"⟩
theorem rule_35a80e532b79_31 (e : Evidence) :
    review check_35a80e532b79_31 e = .matched ↔ backed check_35a80e532b79_31 e :=
  matched_iff check_35a80e532b79_31 e
example : tests check_35a80e532b79_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十三条（节选）　电动自行车充电场所管理者、充电设施服务经营者应当建立保障用电安全的制度和措施，
同一记录办理事项核对
-/
def check_35a80e532b79_33 : Rule :=
  ⟨"电动自行车充电场所管理者、充电设施服务经营者应当", false, .actBuild, "保障用电安全的制度和措施"⟩
theorem rule_35a80e532b79_33 (e : Evidence) :
    review check_35a80e532b79_33 e = .matched ↔ backed check_35a80e532b79_33 e :=
  matched_iff check_35a80e532b79_33 e
example : tests check_35a80e532b79_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十四条（节选）　在郁江干流或者支流申办水上旅游、运动等经营项目的，有关部门审批前应当征求环境保护、城乡建设和水利部门的意见。
同一记录办理事项核对
-/
def check_04302eb74247_14 : Rule :=
  ⟨"在郁江干流或者支流申办水上旅游、运动等经营项目的，有关部门审批前应当", false, .actSeek, "环境保护、城乡建设和水利部门的意见"⟩
theorem rule_04302eb74247_14 (e : Evidence) :
    review check_04302eb74247_14 e = .matched ↔ backed check_04302eb74247_14 e :=
  matched_iff check_04302eb74247_14 e
example : tests check_04302eb74247_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
