import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第二条（节选）　有关炳灵寺石窟的保护和管理，法律、行政法规已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_7e3216d586dd_2 : Rule :=
  ⟨"有关炳灵寺石窟的保护和管理，", "法律、行政法规已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_7e3216d586dd_2 (e : Evidence) :
    review check_7e3216d586dd_2 e = branch check_7e3216d586dd_2 ↔ matched check_7e3216d586dd_2 e :=
  branch_iff check_7e3216d586dd_2 e
example : tests check_7e3216d586dd_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_7e3216d586dd_27 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_7e3216d586dd_27 (e : Evidence) :
    review check_7e3216d586dd_27 e = branch check_7e3216d586dd_27 ↔ matched check_7e3216d586dd_27 e :=
  branch_iff check_7e3216d586dd_27 e
example : tests check_7e3216d586dd_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_01d800fe30f9_28 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_01d800fe30f9_28 (e : Evidence) :
    review check_01d800fe30f9_28 e = branch check_01d800fe30f9_28 ↔ matched check_01d800fe30f9_28 e :=
  branch_iff check_01d800fe30f9_28 e
example : tests check_01d800fe30f9_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第二条（节选）　法律、行政法规对乡村振兴促进工作已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_27fb002d2d23_2 : Rule :=
  ⟨"", "法律、行政法规对乡村振兴促进工作已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_27fb002d2d23_2 (e : Evidence) :
    review check_27fb002d2d23_2 e = branch check_27fb002d2d23_2 ↔ matched check_27fb002d2d23_2 e :=
  branch_iff check_27fb002d2d23_2 e
example : tests check_27fb002d2d23_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_62c94517d1d2_35 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_62c94517d1d2_35 (e : Evidence) :
    review check_62c94517d1d2_35 e = branch check_62c94517d1d2_35 ↔ matched check_62c94517d1d2_35 e :=
  branch_iff check_62c94517d1d2_35 e
example : tests check_62c94517d1d2_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第二条（节选）　法律、行政法规对产品质量监督管理已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_23e5babcda3f_2 : Rule :=
  ⟨"", "法律、行政法规对产品质量监督管理已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_23e5babcda3f_2 (e : Evidence) :
    review check_23e5babcda3f_2 e = branch check_23e5babcda3f_2 ↔ matched check_23e5babcda3f_2 e :=
  branch_iff check_23e5babcda3f_2 e
example : tests check_23e5babcda3f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_23e5babcda3f_24 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_23e5babcda3f_24 (e : Evidence) :
    review check_23e5babcda3f_24 e = branch check_23e5babcda3f_24 ↔ matched check_23e5babcda3f_24 e :=
  branch_iff check_23e5babcda3f_24 e
example : tests check_23e5babcda3f_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十一条（节选）　提请常务委员会会议审议的议案，应当在会议召开七日前提交常务委员会，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_98e040e8498d_21 : Rule :=
  ⟨"提请常务委员会会议审议的议案，应当在会议召开七日前提交常务委员会，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_98e040e8498d_21 (e : Evidence) :
    review check_98e040e8498d_21 e = branch check_98e040e8498d_21 ↔ matched check_98e040e8498d_21 e :=
  branch_iff check_98e040e8498d_21 e
example : tests check_98e040e8498d_21 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第十四条（节选）　除法律、法规另有规定外，经营主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预。
另有规定例外核对
-/
def check_b04f1925291a_14 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，经营主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预", .law, [.regulation], false⟩
theorem rule_b04f1925291a_14 (e : Evidence) :
    review check_b04f1925291a_14 e = branch check_b04f1925291a_14 ↔ matched check_b04f1925291a_14 e :=
  branch_iff check_b04f1925291a_14 e
example : tests check_b04f1925291a_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第二十五条（节选）　除法律、法规、规章另有规定外，迁移后持有的有效许可证件不再重复办理。
另有规定例外核对
-/
def check_b04f1925291a_25 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，迁移后持有的有效许可证件不再重复办理", .law, [.regulation, .rules], false⟩
theorem rule_b04f1925291a_25 (e : Evidence) :
    review check_b04f1925291a_25 e = branch check_b04f1925291a_25 ↔ matched check_b04f1925291a_25 e :=
  branch_iff check_b04f1925291a_25 e
example : tests check_b04f1925291a_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二条（节选）　法律、行政法规对会计管理工作已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_e3ba323f7c05_2 : Rule :=
  ⟨"", "法律、行政法规对会计管理工作已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_e3ba323f7c05_2 (e : Evidence) :
    review check_e3ba323f7c05_2 e = branch check_e3ba323f7c05_2 ↔ matched check_e3ba323f7c05_2 e :=
  branch_iff check_e3ba323f7c05_2 e
example : tests check_e3ba323f7c05_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_e3ba323f7c05_29 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_e3ba323f7c05_29 (e : Evidence) :
    review check_e3ba323f7c05_29 e = branch check_e3ba323f7c05_29 ↔ matched check_e3ba323f7c05_29 e :=
  branch_iff check_e3ba323f7c05_29 e
example : tests check_e3ba323f7c05_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_ceb74e470c72_48 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_ceb74e470c72_48 (e : Evidence) :
    review check_ceb74e470c72_48 e = branch check_ceb74e470c72_48 ↔ matched check_ceb74e470c72_48 e :=
  branch_iff check_ceb74e470c72_48 e
example : tests check_ceb74e470c72_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第六十二条（节选）　法律、行政法规对侵犯中小企业权益的违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_8feb23118829_62 : Rule :=
  ⟨"", "法律、行政法规对侵犯中小企业权益的违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_8feb23118829_62 (e : Evidence) :
    review check_8feb23118829_62 e = branch check_8feb23118829_62 ↔ matched check_8feb23118829_62 e :=
  branch_iff check_8feb23118829_62 e
example : tests check_8feb23118829_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二条（节选）　法律、行政法规对全民健身已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_646e60b1800d_2 : Rule :=
  ⟨"", "法律、行政法规对全民健身已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_646e60b1800d_2 (e : Evidence) :
    review check_646e60b1800d_2 e = branch check_646e60b1800d_2 ↔ matched check_646e60b1800d_2 e :=
  branch_iff check_646e60b1800d_2 e
example : tests check_646e60b1800d_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_646e60b1800d_46 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_646e60b1800d_46 (e : Evidence) :
    review check_646e60b1800d_46 e = branch check_646e60b1800d_46 ↔ matched check_646e60b1800d_46 e :=
  branch_iff check_646e60b1800d_46 e
example : tests check_646e60b1800d_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_096982c4a34c_44 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_096982c4a34c_44 (e : Evidence) :
    review check_096982c4a34c_44 e = branch check_096982c4a34c_44 ↔ matched check_096982c4a34c_44 e :=
  branch_iff check_096982c4a34c_44 e
example : tests check_096982c4a34c_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第七十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_85b302223cfa_79 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_85b302223cfa_79 (e : Evidence) :
    review check_85b302223cfa_79 e = branch check_85b302223cfa_79 ↔ matched check_85b302223cfa_79 e :=
  branch_iff check_85b302223cfa_79 e
example : tests check_85b302223cfa_79 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十一条（节选）　除国家另有规定外，兰白自创区国有土地使用权出让收入的留成部分，依法可以作为兰白自创区基础设施建设资金实行专项管理。
另有规定例外核对
-/
def check_32685eeb93e6_11 : Rule :=
  ⟨"除", "国家另有规定", "外，兰白自创区国有土地使用权出让收入的留成部分，依法可以作为兰白自创区基础设施建设资金实行专项管理", .state, [], false⟩
theorem rule_32685eeb93e6_11 (e : Evidence) :
    review check_32685eeb93e6_11 e = branch check_32685eeb93e6_11 ↔ matched check_32685eeb93e6_11 e :=
  branch_iff check_32685eeb93e6_11 e
example : tests check_32685eeb93e6_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_32685eeb93e6_49 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_32685eeb93e6_49 (e : Evidence) :
    review check_32685eeb93e6_49 e = branch check_32685eeb93e6_49 ↔ matched check_32685eeb93e6_49 e :=
  branch_iff check_32685eeb93e6_49 e
example : tests check_32685eeb93e6_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_cc23b9ca1c1b_67 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_cc23b9ca1c1b_67 (e : Evidence) :
    review check_cc23b9ca1c1b_67 e = branch check_cc23b9ca1c1b_67 ↔ matched check_cc23b9ca1c1b_67 e :=
  branch_iff check_cc23b9ca1c1b_67 e
example : tests check_cc23b9ca1c1b_67 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_34baffc9cf3a_38 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_34baffc9cf3a_38 (e : Evidence) :
    review check_34baffc9cf3a_38 e = branch check_34baffc9cf3a_38 ↔ matched check_34baffc9cf3a_38 e :=
  branch_iff check_34baffc9cf3a_38 e
example : tests check_34baffc9cf3a_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_3f8c023d0159_34 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_3f8c023d0159_34 (e : Evidence) :
    review check_3f8c023d0159_34 e = branch check_3f8c023d0159_34 ↔ matched check_3f8c023d0159_34 e :=
  branch_iff check_3f8c023d0159_34 e
example : tests check_3f8c023d0159_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_fb350007d8fa_35 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_fb350007d8fa_35 (e : Evidence) :
    review check_fb350007d8fa_35 e = branch check_fb350007d8fa_35 ↔ matched check_fb350007d8fa_35 e :=
  branch_iff check_fb350007d8fa_35 e
example : tests check_fb350007d8fa_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二条（节选）　法律、行政法规对农村能源工作已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_81a17cc5c82d_2 : Rule :=
  ⟨"", "法律、行政法规对农村能源工作已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_81a17cc5c82d_2 (e : Evidence) :
    review check_81a17cc5c82d_2 e = branch check_81a17cc5c82d_2 ↔ matched check_81a17cc5c82d_2 e :=
  branch_iff check_81a17cc5c82d_2 e
example : tests check_81a17cc5c82d_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_81a17cc5c82d_29 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_81a17cc5c82d_29 (e : Evidence) :
    review check_81a17cc5c82d_29 e = branch check_81a17cc5c82d_29 ↔ matched check_81a17cc5c82d_29 e :=
  branch_iff check_81a17cc5c82d_29 e
example : tests check_81a17cc5c82d_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_5eb2087f7e16_33 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_5eb2087f7e16_33 (e : Evidence) :
    review check_5eb2087f7e16_33 e = branch check_5eb2087f7e16_33 ↔ matched check_5eb2087f7e16_33 e :=
  branch_iff check_5eb2087f7e16_33 e
example : tests check_5eb2087f7e16_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第三十四条（节选）　法律、行政法规对单用途预付消费卡违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_15dd48d27e6a_34 : Rule :=
  ⟨"", "法律、行政法规对单用途预付消费卡违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_15dd48d27e6a_34 (e : Evidence) :
    review check_15dd48d27e6a_34 e = branch check_15dd48d27e6a_34 ↔ matched check_15dd48d27e6a_34 e :=
  branch_iff check_15dd48d27e6a_34 e
example : tests check_15dd48d27e6a_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_861fa29a8974_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_861fa29a8974_42 (e : Evidence) :
    review check_861fa29a8974_42 e = branch check_861fa29a8974_42 ↔ matched check_861fa29a8974_42 e :=
  branch_iff check_861fa29a8974_42 e
example : tests check_861fa29a8974_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_6576b4bf35c6_33 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_6576b4bf35c6_33 (e : Evidence) :
    review check_6576b4bf35c6_33 e = branch check_6576b4bf35c6_33 ↔ matched check_6576b4bf35c6_33 e :=
  branch_iff check_6576b4bf35c6_33 e
example : tests check_6576b4bf35c6_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_d934c067feff_28 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_d934c067feff_28 (e : Evidence) :
    review check_d934c067feff_28 e = branch check_d934c067feff_28 ↔ matched check_d934c067feff_28 e :=
  branch_iff check_d934c067feff_28 e
example : tests check_d934c067feff_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第二条（节选）　法律、行政法规对城市房地产开发、交易、管理等已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_bd49e22160c2_2 : Rule :=
  ⟨"", "法律、行政法规对城市房地产开发、交易、管理等已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_bd49e22160c2_2 (e : Evidence) :
    review check_bd49e22160c2_2 e = branch check_bd49e22160c2_2 ↔ matched check_bd49e22160c2_2 e :=
  branch_iff check_bd49e22160c2_2 e
example : tests check_bd49e22160c2_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_bd49e22160c2_33 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_bd49e22160c2_33 (e : Evidence) :
    review check_bd49e22160c2_33 e = branch check_bd49e22160c2_33 ↔ matched check_bd49e22160c2_33 e :=
  branch_iff check_bd49e22160c2_33 e
example : tests check_bd49e22160c2_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_17d1838a5481_40 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_17d1838a5481_40 (e : Evidence) :
    review check_17d1838a5481_40 e = branch check_17d1838a5481_40 ↔ matched check_17d1838a5481_40 e :=
  branch_iff check_17d1838a5481_40 e
example : tests check_17d1838a5481_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_2c9bd9d35166_68 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_2c9bd9d35166_68 (e : Evidence) :
    review check_2c9bd9d35166_68 e = branch check_2c9bd9d35166_68 ↔ matched check_2c9bd9d35166_68 e :=
  branch_iff check_2c9bd9d35166_68 e
example : tests check_2c9bd9d35166_68 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第九十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_4bc68c1b298e_93 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_4bc68c1b298e_93 (e : Evidence) :
    review check_4bc68c1b298e_93 e = branch check_4bc68c1b298e_93 ↔ matched check_4bc68c1b298e_93 e :=
  branch_iff check_4bc68c1b298e_93 e
example : tests check_4bc68c1b298e_93 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第四十二条（节选）　违反本办法规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a6347e270ec6_42 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_a6347e270ec6_42 (e : Evidence) :
    review check_a6347e270ec6_42 e = branch check_a6347e270ec6_42 ↔ matched check_a6347e270ec6_42 e :=
  branch_iff check_a6347e270ec6_42 e
example : tests check_a6347e270ec6_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第六十一条（节选）　法律对代表选举已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_c41837ddbaee_61 : Rule :=
  ⟨"", "法律对代表选举已有规定", "的，依照其规定执行", .law, [], true⟩
theorem rule_c41837ddbaee_61 (e : Evidence) :
    review check_c41837ddbaee_61 e = branch check_c41837ddbaee_61 ↔ matched check_c41837ddbaee_61 e :=
  branch_iff check_c41837ddbaee_61 e
example : tests check_c41837ddbaee_61 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第四十八条（节选）　法律、行政法规对土地违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_b31370d62281_48 : Rule :=
  ⟨"", "法律、行政法规对土地违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_b31370d62281_48 (e : Evidence) :
    review check_b31370d62281_48 e = branch check_b31370d62281_48 ↔ matched check_b31370d62281_48 e :=
  branch_iff check_b31370d62281_48 e
example : tests check_b31370d62281_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第二条（节选）　法律、行政法规对居民委员会的设立、组成、职责、运行等已有规定的，依照其规定。
另有规定援引核对
-/
def check_2a0cb65e55dd_2 : Rule :=
  ⟨"", "法律、行政法规对居民委员会的设立、组成、职责、运行等已有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_2a0cb65e55dd_2 (e : Evidence) :
    review check_2a0cb65e55dd_2 e = branch check_2a0cb65e55dd_2 ↔ matched check_2a0cb65e55dd_2 e :=
  branch_iff check_2a0cb65e55dd_2 e
example : tests check_2a0cb65e55dd_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二条（节选）　法律、行政法规对工会组织和工会工作已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_78619d819541_2 : Rule :=
  ⟨"", "法律、行政法规对工会组织和工会工作已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_78619d819541_2 (e : Evidence) :
    review check_78619d819541_2 e = branch check_78619d819541_2 ↔ matched check_78619d819541_2 e :=
  branch_iff check_78619d819541_2 e
example : tests check_78619d819541_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第四十三条（节选）　违反本办法规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_78619d819541_43 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_78619d819541_43 (e : Evidence) :
    review check_78619d819541_43 e = branch check_78619d819541_43 ↔ matched check_78619d819541_43 e :=
  branch_iff check_78619d819541_43 e
example : tests check_78619d819541_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第八十二条（节选）　法律、行政法规对未成年人保护违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_48f5db816f89_82 : Rule :=
  ⟨"", "法律、行政法规对未成年人保护违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_48f5db816f89_82 (e : Evidence) :
    review check_48f5db816f89_82 e = branch check_48f5db816f89_82 ↔ matched check_48f5db816f89_82 e :=
  branch_iff check_48f5db816f89_82 e
example : tests check_48f5db816f89_82 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第二条（节选）　法律、行政法规对村民委员会的设立、组成、职责、运行等已有规定的，依照其规定。
另有规定援引核对
-/
def check_1363eea8ec3d_2 : Rule :=
  ⟨"", "法律、行政法规对村民委员会的设立、组成、职责、运行等已有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_1363eea8ec3d_2 (e : Evidence) :
    review check_1363eea8ec3d_2 e = branch check_1363eea8ec3d_2 ↔ matched check_1363eea8ec3d_2 e :=
  branch_iff check_1363eea8ec3d_2 e
example : tests check_1363eea8ec3d_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第二条（节选）　法律、行政法规对森林、林木的保护、培育、利用和森林、林木、林地的经营管理另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_f705b04fed9c_2 : Rule :=
  ⟨"", "法律、行政法规对森林、林木的保护、培育、利用和森林、林木、林地的经营管理另有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_f705b04fed9c_2 (e : Evidence) :
    review check_f705b04fed9c_2 e = branch check_f705b04fed9c_2 ↔ matched check_f705b04fed9c_2 e :=
  branch_iff check_f705b04fed9c_2 e
example : tests check_f705b04fed9c_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第六十条（节选）　国家对森林公园管理已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_f705b04fed9c_60 : Rule :=
  ⟨"", "国家对森林公园管理已有规定", "的，按照其规定执行", .state, [], true⟩
theorem rule_f705b04fed9c_60 (e : Evidence) :
    review check_f705b04fed9c_60 e = branch check_f705b04fed9c_60 ↔ matched check_f705b04fed9c_60 e :=
  branch_iff check_f705b04fed9c_60 e
example : tests check_f705b04fed9c_60 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第六十一条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_0c3c655e3f95_61 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_0c3c655e3f95_61 (e : Evidence) :
    review check_0c3c655e3f95_61 e = branch check_0c3c655e3f95_61 ↔ matched check_0c3c655e3f95_61 e :=
  branch_iff check_0c3c655e3f95_61 e
example : tests check_0c3c655e3f95_61 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二十三条（节选）　禁止捕捞有重要经济价值的水生动物苗种，禁止使用电力、鱼鹰捕鱼和敲䑩作业，但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_390c586843c6_23 : Rule :=
  ⟨"禁止捕捞有重要经济价值的水生动物苗种，禁止使用电力、鱼鹰捕鱼和敲䑩作业，但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_390c586843c6_23 (e : Evidence) :
    review check_390c586843c6_23 e = branch check_390c586843c6_23 ↔ matched check_390c586843c6_23 e :=
  branch_iff check_390c586843c6_23 e
example : tests check_390c586843c6_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二十六条（节选）　违反本办法规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_390c586843c6_26 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_390c586843c6_26 (e : Evidence) :
    review check_390c586843c6_26 e = branch check_390c586843c6_26 ↔ matched check_390c586843c6_26 e :=
  branch_iff check_390c586843c6_26 e
example : tests check_390c586843c6_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第二十四条（节选）　违反本办法规定的其他行为，法律、行政法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_32cd9c7b7453_24 : Rule :=
  ⟨"违反本办法规定的其他行为，", "法律、行政法规已有处罚规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_32cd9c7b7453_24 (e : Evidence) :
    review check_32cd9c7b7453_24 e = branch check_32cd9c7b7453_24 ↔ matched check_32cd9c7b7453_24 e :=
  branch_iff check_32cd9c7b7453_24 e
example : tests check_32cd9c7b7453_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十九条（节选）　禁止在沙化土地上砍挖灌木、药材及其他固沙植物，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_1355fee6d584_19 : Rule :=
  ⟨"禁止在沙化土地上砍挖灌木、药材及其他固沙植物，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_1355fee6d584_19 (e : Evidence) :
    review check_1355fee6d584_19 e = branch check_1355fee6d584_19 ↔ matched check_1355fee6d584_19 e :=
  branch_iff check_1355fee6d584_19 e
example : tests check_1355fee6d584_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第三十一条（节选）　违反本办法规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_1355fee6d584_31 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_1355fee6d584_31 (e : Evidence) :
    review check_1355fee6d584_31 e = branch check_1355fee6d584_31 ↔ matched check_1355fee6d584_31 e :=
  branch_iff check_1355fee6d584_31 e
example : tests check_1355fee6d584_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第四十五条（节选）　违反本办法规定的其他行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_1f2c3ed51a00_45 : Rule :=
  ⟨"违反本办法规定的其他行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_1f2c3ed51a00_45 (e : Evidence) :
    review check_1f2c3ed51a00_45 e = branch check_1f2c3ed51a00_45 ↔ matched check_1f2c3ed51a00_45 e :=
  branch_iff check_1f2c3ed51a00_45 e
example : tests check_1f2c3ed51a00_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_dfe0c77d9a1e_57 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_dfe0c77d9a1e_57 (e : Evidence) :
    review check_dfe0c77d9a1e_57 e = branch check_dfe0c77d9a1e_57 ↔ matched check_dfe0c77d9a1e_57 e :=
  branch_iff check_dfe0c77d9a1e_57 e
example : tests check_dfe0c77d9a1e_57 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第七十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_977271dc10d2_70 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_977271dc10d2_70 (e : Evidence) :
    review check_977271dc10d2_70 e = branch check_977271dc10d2_70 ↔ matched check_977271dc10d2_70 e :=
  branch_iff check_977271dc10d2_70 e
example : tests check_977271dc10d2_70 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二条（节选）　法律、行政法规对广告活动已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_78669e779933_2 : Rule :=
  ⟨"", "法律、行政法规对广告活动已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_78669e779933_2 (e : Evidence) :
    review check_78669e779933_2 e = branch check_78669e779933_2 ↔ matched check_78669e779933_2 e :=
  branch_iff check_78669e779933_2 e
example : tests check_78669e779933_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第四十条（节选）　法律、行政法规对广告违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_78669e779933_40 : Rule :=
  ⟨"", "法律、行政法规对广告违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_78669e779933_40 (e : Evidence) :
    review check_78669e779933_40 e = branch check_78669e779933_40 ↔ matched check_78669e779933_40 e :=
  branch_iff check_78669e779933_40 e
example : tests check_78669e779933_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第二十二条（节选）　法律、行政法规对废旧农膜回收利用违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_ca489e241d4b_22 : Rule :=
  ⟨"", "法律、行政法规对废旧农膜回收利用违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_ca489e241d4b_22 (e : Evidence) :
    review check_ca489e241d4b_22 e = branch check_ca489e241d4b_22 ↔ matched check_ca489e241d4b_22 e :=
  branch_iff check_ca489e241d4b_22 e
example : tests check_ca489e241d4b_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_29f5b95a65f5_45 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_29f5b95a65f5_45 (e : Evidence) :
    review check_29f5b95a65f5_45 e = branch check_29f5b95a65f5_45 ↔ matched check_29f5b95a65f5_45 e :=
  branch_iff check_29f5b95a65f5_45 e
example : tests check_29f5b95a65f5_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第三十八条（节选）　法律、行政法规对建设工程勘察、设计违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_87475d177329_38 : Rule :=
  ⟨"", "法律、行政法规对建设工程勘察、设计违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_87475d177329_38 (e : Evidence) :
    review check_87475d177329_38 e = branch check_87475d177329_38 ↔ matched check_87475d177329_38 e :=
  branch_iff check_87475d177329_38 e
example : tests check_87475d177329_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_40eb5e28222a_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_40eb5e28222a_52 (e : Evidence) :
    review check_40eb5e28222a_52 e = branch check_40eb5e28222a_52 ↔ matched check_40eb5e28222a_52 e :=
  branch_iff check_40eb5e28222a_52 e
example : tests check_40eb5e28222a_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_e2086a87a87f_34 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_e2086a87a87f_34 (e : Evidence) :
    review check_e2086a87a87f_34 e = branch check_e2086a87a87f_34 ↔ matched check_e2086a87a87f_34 e :=
  branch_iff check_e2086a87a87f_34 e
example : tests check_e2086a87a87f_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第三十四条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制开发区内经营主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向开发区内经营主体收费或者变相收费。
另有规定例外核对
-/
def check_a2f21c192f35_34 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制开发区内经营主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向开发区内经营主体收费或者变相收费", .law, [.regulation], false⟩
theorem rule_a2f21c192f35_34 (e : Evidence) :
    review check_a2f21c192f35_34 e = branch check_a2f21c192f35_34 ↔ matched check_a2f21c192f35_34 e :=
  branch_iff check_a2f21c192f35_34 e
example : tests check_a2f21c192f35_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、行政法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_f9888a05829f_30 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、行政法规已有处罚规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_f9888a05829f_30 (e : Evidence) :
    review check_f9888a05829f_30 e = branch check_f9888a05829f_30 ↔ matched check_f9888a05829f_30 e :=
  branch_iff check_f9888a05829f_30 e
example : tests check_f9888a05829f_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_4a43c0af6082_59 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_4a43c0af6082_59 (e : Evidence) :
    review check_4a43c0af6082_59 e = branch check_4a43c0af6082_59 ↔ matched check_4a43c0af6082_59 e :=
  branch_iff check_4a43c0af6082_59 e
example : tests check_4a43c0af6082_59 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第二条（节选）　法律、行政法规对技术交易、技术交易服务以及其他与技术市场相关的活动已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_ee87960ac23f_2 : Rule :=
  ⟨"", "法律、行政法规对技术交易、技术交易服务以及其他与技术市场相关的活动已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_ee87960ac23f_2 (e : Evidence) :
    review check_ee87960ac23f_2 e = branch check_ee87960ac23f_2 ↔ matched check_ee87960ac23f_2 e :=
  branch_iff check_ee87960ac23f_2 e
example : tests check_ee87960ac23f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_ee87960ac23f_22 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_ee87960ac23f_22 (e : Evidence) :
    review check_ee87960ac23f_22 e = branch check_ee87960ac23f_22 ↔ matched check_ee87960ac23f_22 e :=
  branch_iff check_ee87960ac23f_22 e
example : tests check_ee87960ac23f_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十八条（节选）　国家另有规定的从其规定。
另有规定援引核对
-/
def check_bbe0c75b8c95_18 : Rule :=
  ⟨"", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_bbe0c75b8c95_18 (e : Evidence) :
    review check_bbe0c75b8c95_18 e = branch check_bbe0c75b8c95_18 ↔ matched check_bbe0c75b8c95_18 e :=
  branch_iff check_bbe0c75b8c95_18 e
example : tests check_bbe0c75b8c95_18 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第十一条（节选）　除法律、行政法规另有规定外，因履行职责或者提供公共服务需要收集数据的，应当取得被收集主体的同意，并明确告知收集、使用数据的目的、方式和范围以及更正数据的渠道等事项。
另有规定例外核对
-/
def check_178da1c14f8d_11 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，因履行职责或者提供公共服务需要收集数据的，应当取得被收集主体的同意，并明确告知收集、使用数据的目的、方式和范围以及更正数据的渠道等事项", .law, [.administrative], false⟩
theorem rule_178da1c14f8d_11 (e : Evidence) :
    review check_178da1c14f8d_11 e = branch check_178da1c14f8d_11 ↔ matched check_178da1c14f8d_11 e :=
  branch_iff check_178da1c14f8d_11 e
example : tests check_178da1c14f8d_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第四十九条（节选）　违反本条例的其他行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_7b990d1ddba2_49 : Rule :=
  ⟨"违反本条例的其他行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_7b990d1ddba2_49 (e : Evidence) :
    review check_7b990d1ddba2_49 e = branch check_7b990d1ddba2_49 ↔ matched check_7b990d1ddba2_49 e :=
  branch_iff check_7b990d1ddba2_49 e
example : tests check_7b990d1ddba2_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十八条（节选）　禁止任何单位和个人无林木种子生产经营许可证或者违反林木种子生产经营许可证的规定生产、经营林木种苗，法律另有规定的除外。
另有规定例外核对
-/
def check_72699bfb0296_18 : Rule :=
  ⟨"禁止任何单位和个人无林木种子生产经营许可证或者违反林木种子生产经营许可证的规定生产、经营林木种苗，", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_72699bfb0296_18 (e : Evidence) :
    review check_72699bfb0296_18 e = branch check_72699bfb0296_18 ↔ matched check_72699bfb0296_18 e :=
  branch_iff check_72699bfb0296_18 e
example : tests check_72699bfb0296_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十六条（节选）　法律法规对林木种苗管理已经有规定的，依照其规定执行。
另有规定援引核对
-/
def check_72699bfb0296_36 : Rule :=
  ⟨"", "法律法规对林木种苗管理已经有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_72699bfb0296_36 (e : Evidence) :
    review check_72699bfb0296_36 e = branch check_72699bfb0296_36 ↔ matched check_72699bfb0296_36 e :=
  branch_iff check_72699bfb0296_36 e
example : tests check_72699bfb0296_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第二十二条（节选）　法律、行政法规对生产、销售假冒伪劣商品的行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_bcf33b333e4e_22 : Rule :=
  ⟨"", "法律、行政法规对生产、销售假冒伪劣商品的行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_bcf33b333e4e_22 (e : Evidence) :
    review check_bcf33b333e4e_22 e = branch check_bcf33b333e4e_22 ↔ matched check_bcf33b333e4e_22 e :=
  branch_iff check_bcf33b333e4e_22 e
example : tests check_bcf33b333e4e_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二条（节选）　法律、行政法规对标准另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_b3cc62ac21d0_2 : Rule :=
  ⟨"", "法律、行政法规对标准另有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_b3cc62ac21d0_2 (e : Evidence) :
    review check_b3cc62ac21d0_2 e = branch check_b3cc62ac21d0_2 ↔ matched check_b3cc62ac21d0_2 e :=
  branch_iff check_b3cc62ac21d0_2 e
example : tests check_b3cc62ac21d0_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_bc9a48e43f00_50 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_bc9a48e43f00_50 (e : Evidence) :
    review check_bc9a48e43f00_50 e = branch check_bc9a48e43f00_50 ↔ matched check_bc9a48e43f00_50 e :=
  branch_iff check_bc9a48e43f00_50 e
example : tests check_bc9a48e43f00_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_f9605f80d088_46 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_f9605f80d088_46 (e : Evidence) :
    review check_f9605f80d088_46 e = branch check_f9605f80d088_46 ↔ matched check_f9605f80d088_46 e :=
  branch_iff check_f9605f80d088_46 e
example : tests check_f9605f80d088_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_5b1655f14cd9_36 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_5b1655f14cd9_36 (e : Evidence) :
    review check_5b1655f14cd9_36 e = branch check_5b1655f14cd9_36 ↔ matched check_5b1655f14cd9_36 e :=
  branch_iff check_5b1655f14cd9_36 e
example : tests check_5b1655f14cd9_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_bf5fd5d5fa35_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_bf5fd5d5fa35_42 (e : Evidence) :
    review check_bf5fd5d5fa35_42 e = branch check_bf5fd5d5fa35_42 ↔ matched check_bf5fd5d5fa35_42 e :=
  branch_iff check_bf5fd5d5fa35_42 e
example : tests check_bf5fd5d5fa35_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三十七条（节选）　法律、行政法规对水路交通违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_644bd831af48_37 : Rule :=
  ⟨"", "法律、行政法规对水路交通违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_644bd831af48_37 (e : Evidence) :
    review check_644bd831af48_37 e = branch check_644bd831af48_37 ↔ matched check_644bd831af48_37 e :=
  branch_iff check_644bd831af48_37 e
example : tests check_644bd831af48_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_e2029201b2bb_40 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_e2029201b2bb_40 (e : Evidence) :
    review check_e2029201b2bb_40 e = branch check_e2029201b2bb_40 ↔ matched check_e2029201b2bb_40 e :=
  branch_iff check_e2029201b2bb_40 e
example : tests check_e2029201b2bb_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a6b504e9dcdb_31 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_a6b504e9dcdb_31 (e : Evidence) :
    review check_a6b504e9dcdb_31 e = branch check_a6b504e9dcdb_31 ↔ matched check_a6b504e9dcdb_31 e :=
  branch_iff check_a6b504e9dcdb_31 e
example : tests check_a6b504e9dcdb_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第二十八条（节选）　法律、行政法规对法治宣传教育工作已有规定的，依照其规定。
另有规定援引核对
-/
def check_6c35e2814077_28 : Rule :=
  ⟨"", "法律、行政法规对法治宣传教育工作已有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_6c35e2814077_28 (e : Evidence) :
    review check_6c35e2814077_28 e = branch check_6c35e2814077_28 ↔ matched check_6c35e2814077_28 e :=
  branch_iff check_6c35e2814077_28 e
example : tests check_6c35e2814077_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_7426b1d4b6c0_43 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_7426b1d4b6c0_43 (e : Evidence) :
    review check_7426b1d4b6c0_43 e = branch check_7426b1d4b6c0_43 ↔ matched check_7426b1d4b6c0_43 e :=
  branch_iff check_7426b1d4b6c0_43 e
example : tests check_7426b1d4b6c0_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第二十六条（节选）　法律、行政法规对涉案财物价格认定违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_1aced5cf45ae_26 : Rule :=
  ⟨"", "法律、行政法规对涉案财物价格认定违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_1aced5cf45ae_26 (e : Evidence) :
    review check_1aced5cf45ae_26 e = branch check_1aced5cf45ae_26 ↔ matched check_1aced5cf45ae_26 e :=
  branch_iff check_1aced5cf45ae_26 e
example : tests check_1aced5cf45ae_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第十五条（节选）　法律、行政法规对烟草专卖违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a0dd52356138_15 : Rule :=
  ⟨"", "法律、行政法规对烟草专卖违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_a0dd52356138_15 (e : Evidence) :
    review check_a0dd52356138_15 e = branch check_a0dd52356138_15 ↔ matched check_a0dd52356138_15 e :=
  branch_iff check_a0dd52356138_15 e
example : tests check_a0dd52356138_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第二条（节选）　法律、行政法规对燃气管理已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_35cd305b4b5f_2 : Rule :=
  ⟨"", "法律、行政法规对燃气管理已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_35cd305b4b5f_2 (e : Evidence) :
    review check_35cd305b4b5f_2 e = branch check_35cd305b4b5f_2 ↔ matched check_35cd305b4b5f_2 e :=
  branch_iff check_35cd305b4b5f_2 e
example : tests check_35cd305b4b5f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_35cd305b4b5f_58 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_35cd305b4b5f_58 (e : Evidence) :
    review check_35cd305b4b5f_58 e = branch check_35cd305b4b5f_58 ↔ matched check_35cd305b4b5f_58 e :=
  branch_iff check_35cd305b4b5f_58 e
example : tests check_35cd305b4b5f_58 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_793aa82f8cb6_43 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_793aa82f8cb6_43 (e : Evidence) :
    review check_793aa82f8cb6_43 e = branch check_793aa82f8cb6_43 ↔ matched check_793aa82f8cb6_43 e :=
  branch_iff check_793aa82f8cb6_43 e
example : tests check_793aa82f8cb6_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十五条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_2b94c47f8c63_15 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_2b94c47f8c63_15 (e : Evidence) :
    review check_2b94c47f8c63_15 e = branch check_2b94c47f8c63_15 ↔ matched check_2b94c47f8c63_15 e :=
  branch_iff check_2b94c47f8c63_15 e
example : tests check_2b94c47f8c63_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_2b94c47f8c63_38 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_2b94c47f8c63_38 (e : Evidence) :
    review check_2b94c47f8c63_38 e = branch check_2b94c47f8c63_38 ↔ matched check_2b94c47f8c63_38 e :=
  branch_iff check_2b94c47f8c63_38 e
example : tests check_2b94c47f8c63_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二条（节选）　法律、行政法规对电网规划、建设、保护及其监督管理另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_24a561237054_2 : Rule :=
  ⟨"", "法律、行政法规对电网规划、建设、保护及其监督管理另有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_24a561237054_2 (e : Evidence) :
    review check_24a561237054_2 e = branch check_24a561237054_2 ↔ matched check_24a561237054_2 e :=
  branch_iff check_24a561237054_2 e
example : tests check_24a561237054_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第五十条（节选）　法律、行政法规对电网建设与保护违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_24a561237054_50 : Rule :=
  ⟨"", "法律、行政法规对电网建设与保护违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_24a561237054_50 (e : Evidence) :
    review check_24a561237054_50 e = branch check_24a561237054_50 ↔ matched check_24a561237054_50 e :=
  branch_iff check_24a561237054_50 e
example : tests check_24a561237054_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、行政法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_0a64da2d4846_47 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、行政法规已有处罚规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_0a64da2d4846_47 (e : Evidence) :
    review check_0a64da2d4846_47 e = branch check_0a64da2d4846_47 ↔ matched check_0a64da2d4846_47 e :=
  branch_iff check_0a64da2d4846_47 e
example : tests check_0a64da2d4846_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二条（节选）　法律、行政法规对流域水资源的开发、利用、节约和保护已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_ae6cbba6408a_2 : Rule :=
  ⟨"", "法律、行政法规对流域水资源的开发、利用、节约和保护已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_ae6cbba6408a_2 (e : Evidence) :
    review check_ae6cbba6408a_2 e = branch check_ae6cbba6408a_2 ↔ matched check_ae6cbba6408a_2 e :=
  branch_iff check_ae6cbba6408a_2 e
example : tests check_ae6cbba6408a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_ae6cbba6408a_38 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_ae6cbba6408a_38 (e : Evidence) :
    review check_ae6cbba6408a_38 e = branch check_ae6cbba6408a_38 ↔ matched check_ae6cbba6408a_38 e :=
  branch_iff check_ae6cbba6408a_38 e
example : tests check_ae6cbba6408a_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第二条（节选）　法律、行政法规对社会信用另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_8569de9331d4_2 : Rule :=
  ⟨"", "法律、行政法规对社会信用另有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_8569de9331d4_2 (e : Evidence) :
    review check_8569de9331d4_2 e = branch check_8569de9331d4_2 ↔ matched check_8569de9331d4_2 e :=
  branch_iff check_8569de9331d4_2 e
example : tests check_8569de9331d4_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第二十三条（节选）　自然人的公共信用信息可以通过依法授权查询、政务共享的方式披露，不得公开公示，国家另有规定的除外。
另有规定例外核对
-/
def check_8569de9331d4_23 : Rule :=
  ⟨"自然人的公共信用信息可以通过依法授权查询、政务共享的方式披露，不得公开公示，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_8569de9331d4_23 (e : Evidence) :
    review check_8569de9331d4_23 e = branch check_8569de9331d4_23 ↔ matched check_8569de9331d4_23 e :=
  branch_iff check_8569de9331d4_23 e
example : tests check_8569de9331d4_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第五十二条（节选）　法律、行政法规对涉毒违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_1856cfe5cbc9_52 : Rule :=
  ⟨"", "法律、行政法规对涉毒违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_1856cfe5cbc9_52 (e : Evidence) :
    review check_1856cfe5cbc9_52 e = branch check_1856cfe5cbc9_52 ↔ matched check_1856cfe5cbc9_52 e :=
  branch_iff check_1856cfe5cbc9_52 e
example : tests check_1856cfe5cbc9_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_746700117999_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_746700117999_42 (e : Evidence) :
    review check_746700117999_42 e = branch check_746700117999_42 ↔ matched check_746700117999_42 e :=
  branch_iff check_746700117999_42 e
example : tests check_746700117999_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十五条（节选）　县级以上人民政府统计机构及有关部门开展统计调查取得的统计资料应当共享，国家另有规定的除外。
另有规定例外核对
-/
def check_2072d20e77dd_25 : Rule :=
  ⟨"县级以上人民政府统计机构及有关部门开展统计调查取得的统计资料应当共享，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_2072d20e77dd_25 (e : Evidence) :
    review check_2072d20e77dd_25 e = branch check_2072d20e77dd_25 ↔ matched check_2072d20e77dd_25 e :=
  branch_iff check_2072d20e77dd_25 e
example : tests check_2072d20e77dd_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_90463e8bf2b2_39 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_90463e8bf2b2_39 (e : Evidence) :
    review check_90463e8bf2b2_39 e = branch check_90463e8bf2b2_39 ↔ matched check_90463e8bf2b2_39 e :=
  branch_iff check_90463e8bf2b2_39 e
example : tests check_90463e8bf2b2_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第二十条（节选）　但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_a20a495ffee9_20 : Rule :=
  ⟨"但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_a20a495ffee9_20 (e : Evidence) :
    review check_a20a495ffee9_20 e = branch check_a20a495ffee9_20 ↔ matched check_a20a495ffee9_20 e :=
  branch_iff check_a20a495ffee9_20 e
example : tests check_a20a495ffee9_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十六条（节选）　禁止在荒漠、半荒漠和严重退化、沙化、盐碱化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_5b8b8f54d7cc_26 : Rule :=
  ⟨"禁止在荒漠、半荒漠和严重退化、沙化、盐碱化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_5b8b8f54d7cc_26 (e : Evidence) :
    review check_5b8b8f54d7cc_26 e = branch check_5b8b8f54d7cc_26 ↔ matched check_5b8b8f54d7cc_26 e :=
  branch_iff check_5b8b8f54d7cc_26 e
example : tests check_5b8b8f54d7cc_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_5b8b8f54d7cc_41 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_5b8b8f54d7cc_41 (e : Evidence) :
    review check_5b8b8f54d7cc_41 e = branch check_5b8b8f54d7cc_41 ↔ matched check_5b8b8f54d7cc_41 e :=
  branch_iff check_5b8b8f54d7cc_41 e
example : tests check_5b8b8f54d7cc_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十九条（节选）　法律、行政法规对计量违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_93924bd2c634_19 : Rule :=
  ⟨"", "法律、行政法规对计量违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_93924bd2c634_19 (e : Evidence) :
    review check_93924bd2c634_19 e = branch check_93924bd2c634_19 ↔ matched check_93924bd2c634_19 e :=
  branch_iff check_93924bd2c634_19 e
example : tests check_93924bd2c634_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_1ee18854a5aa_24 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_1ee18854a5aa_24 (e : Evidence) :
    review check_1ee18854a5aa_24 e = branch check_1ee18854a5aa_24 ↔ matched check_1ee18854a5aa_24 e :=
  branch_iff check_1ee18854a5aa_24 e
example : tests check_1ee18854a5aa_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百二十四条（节选）　法律、行政法规对道路交通安全违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_00d78b626194_124 : Rule :=
  ⟨"", "法律、行政法规对道路交通安全违法行为已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_00d78b626194_124 (e : Evidence) :
    review check_00d78b626194_124 e = branch check_00d78b626194_124 ↔ matched check_00d78b626194_124 e :=
  branch_iff check_00d78b626194_124 e
example : tests check_00d78b626194_124 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_8bdce6e75612_59 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_8bdce6e75612_59 (e : Evidence) :
    review check_8bdce6e75612_59 e = branch check_8bdce6e75612_59 ↔ matched check_8bdce6e75612_59 e :=
  branch_iff check_8bdce6e75612_59 e
example : tests check_8bdce6e75612_59 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_6f8d478bc6cb_63 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_6f8d478bc6cb_63 (e : Evidence) :
    review check_6f8d478bc6cb_63 e = branch check_6f8d478bc6cb_63 ↔ matched check_6f8d478bc6cb_63 e :=
  branch_iff check_6f8d478bc6cb_63 e
example : tests check_6f8d478bc6cb_63 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_41afca0ff24d_26 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_41afca0ff24d_26 (e : Evidence) :
    review check_41afca0ff24d_26 e = branch check_41afca0ff24d_26 ↔ matched check_41afca0ff24d_26 e :=
  branch_iff check_41afca0ff24d_26 e
example : tests check_41afca0ff24d_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_3ff8b573fae6_57 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_3ff8b573fae6_57 (e : Evidence) :
    review check_3ff8b573fae6_57 e = branch check_3ff8b573fae6_57 ↔ matched check_3ff8b573fae6_57 e :=
  branch_iff check_3ff8b573fae6_57 e
example : tests check_3ff8b573fae6_57 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_82d8b8c1f167_62 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_82d8b8c1f167_62 (e : Evidence) :
    review check_82d8b8c1f167_62 e = branch check_82d8b8c1f167_62 ↔ matched check_82d8b8c1f167_62 e :=
  branch_iff check_82d8b8c1f167_62 e
example : tests check_82d8b8c1f167_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第二条（节选）　法律、行政法规另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_7331dedaea1a_2 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_7331dedaea1a_2 (e : Evidence) :
    review check_7331dedaea1a_2 e = branch check_7331dedaea1a_2 ↔ matched check_7331dedaea1a_2 e :=
  branch_iff check_7331dedaea1a_2 e
example : tests check_7331dedaea1a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_49d6357abb60_41 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_49d6357abb60_41 (e : Evidence) :
    review check_49d6357abb60_41 e = branch check_49d6357abb60_41 ↔ matched check_49d6357abb60_41 e :=
  branch_iff check_49d6357abb60_41 e
example : tests check_49d6357abb60_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第九十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_480693c61ae8_95 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_480693c61ae8_95 (e : Evidence) :
    review check_480693c61ae8_95 e = branch check_480693c61ae8_95 ↔ matched check_480693c61ae8_95 e :=
  branch_iff check_480693c61ae8_95 e
example : tests check_480693c61ae8_95 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第三十二条（节选）　法律、法规对自然保护区管理已经有规定的，依照其规定执行。
另有规定援引核对
-/
def check_1e1f4e18ed9e_32 : Rule :=
  ⟨"", "法律、法规对自然保护区管理已经有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_1e1f4e18ed9e_32 (e : Evidence) :
    review check_1e1f4e18ed9e_32 e = branch check_1e1f4e18ed9e_32 ↔ matched check_1e1f4e18ed9e_32 e :=
  branch_iff check_1e1f4e18ed9e_32 e
example : tests check_1e1f4e18ed9e_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
