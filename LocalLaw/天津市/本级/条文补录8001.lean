import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十八条（节选）　国家对外商投资项目和外商投资企业管理另有规定的，从其规定。
另有规定援引核对
-/
def check_fa197034e485_18 : Rule :=
  ⟨"", "国家对外商投资项目和外商投资企业管理另有规定", "的，从其规定", .state, [], true⟩
theorem rule_fa197034e485_18 (e : Evidence) :
    review check_fa197034e485_18 e = branch check_fa197034e485_18 ↔ matched check_fa197034e485_18 e :=
  branch_iff check_fa197034e485_18 e
example : tests check_fa197034e485_18 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第二十六条（节选）　未办理不动产首次登记的，不得办理不动产其他类型登记，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_33d26e8efb13_26 : Rule :=
  ⟨"未办理不动产首次登记的，不得办理不动产其他类型登记，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_33d26e8efb13_26 (e : Evidence) :
    review check_33d26e8efb13_26 e = branch check_33d26e8efb13_26 ↔ matched check_33d26e8efb13_26 e :=
  branch_iff check_33d26e8efb13_26 e
example : tests check_33d26e8efb13_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十八条（节选）　违反本条例规定的行为，法律或者行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_78f151ec4977_58 : Rule :=
  ⟨"违反本条例规定的行为，", "法律或者行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_78f151ec4977_58 (e : Evidence) :
    review check_78f151ec4977_58 e = branch check_78f151ec4977_58 ↔ matched check_78f151ec4977_58 e :=
  branch_iff check_78f151ec4977_58 e
example : tests check_78f151ec4977_58 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第十条（节选）　职工大会或者职工代表大会每年至少召开一次，国家对国有企业、集体企业另有规定的，从其规定。
另有规定援引核对
-/
def check_4b0d181c5d4e_10 : Rule :=
  ⟨"职工大会或者职工代表大会每年至少召开一次，", "国家对国有企业、集体企业另有规定", "的，从其规定", .state, [], true⟩
theorem rule_4b0d181c5d4e_10 (e : Evidence) :
    review check_4b0d181c5d4e_10 e = branch check_4b0d181c5d4e_10 ↔ matched check_4b0d181c5d4e_10 e :=
  branch_iff check_4b0d181c5d4e_10 e
example : tests check_4b0d181c5d4e_10 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二十五条（节选）　双方对交费时间另有约定的，从其约定。
另有约定援引核对
-/
def check_0ce0f903c0b2_25 : Rule :=
  ⟨"", "双方对交费时间另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_0ce0f903c0b2_25 (e : Evidence) :
    review check_0ce0f903c0b2_25 e = branch check_0ce0f903c0b2_25 ↔ matched check_0ce0f903c0b2_25 e :=
  branch_iff check_0ce0f903c0b2_25 e
example : tests check_0ce0f903c0b2_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第十九条（节选）　通过共享平台可以获得的数据，政务部门不得向相关单位和个人重复采集，上级部门和单位不得要求下级部门和单位重复上报，法律法规另有规定的除外。
另有规定例外核对
-/
def check_2523c83fab3b_19 : Rule :=
  ⟨"通过共享平台可以获得的数据，政务部门不得向相关单位和个人重复采集，上级部门和单位不得要求下级部门和单位重复上报，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_2523c83fab3b_19 (e : Evidence) :
    review check_2523c83fab3b_19 e = branch check_2523c83fab3b_19 ↔ matched check_2523c83fab3b_19 e :=
  branch_iff check_2523c83fab3b_19 e
example : tests check_2523c83fab3b_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_ccea61a72eec_47 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_ccea61a72eec_47 (e : Evidence) :
    review check_ccea61a72eec_47 e = branch check_ccea61a72eec_47 ↔ matched check_ccea61a72eec_47 e :=
  branch_iff check_ccea61a72eec_47 e
example : tests check_ccea61a72eec_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第十条（节选）　有条件的，可以采用招标、投标方式，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_3983896a840e_10 : Rule :=
  ⟨"有条件的，可以采用招标、投标方式，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_3983896a840e_10 (e : Evidence) :
    review check_3983896a840e_10 e = branch check_3983896a840e_10 ↔ matched check_3983896a840e_10 e :=
  branch_iff check_3983896a840e_10 e
example : tests check_3983896a840e_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三条（节选）　法律、行政法规另有规定的从其规定。
另有规定援引核对
-/
def check_d66391822e46_3 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_d66391822e46_3 (e : Evidence) :
    review check_d66391822e46_3 e = branch check_d66391822e46_3 ↔ matched check_d66391822e46_3 e :=
  branch_iff check_d66391822e46_3 e
example : tests check_d66391822e46_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_cb0a147a2168_49 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_cb0a147a2168_49 (e : Evidence) :
    review check_cb0a147a2168_49 e = branch check_cb0a147a2168_49 ↔ matched check_cb0a147a2168_49 e :=
  branch_iff check_cb0a147a2168_49 e
example : tests check_cb0a147a2168_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十条（节选）　医院病房不得设置在地下，但法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_d03b7849f840_20 : Rule :=
  ⟨"医院病房不得设置在地下，但", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_d03b7849f840_20 (e : Evidence) :
    review check_d03b7849f840_20 e = branch check_d03b7849f840_20 ↔ matched check_d03b7849f840_20 e :=
  branch_iff check_d03b7849f840_20 e
example : tests check_d03b7849f840_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第五十一条（节选）　违反本条例规定，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_3456a7933764_51 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_3456a7933764_51 (e : Evidence) :
    review check_3456a7933764_51 e = branch check_3456a7933764_51 ↔ matched check_3456a7933764_51 e :=
  branch_iff check_3456a7933764_51 e
example : tests check_3456a7933764_51 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第四十一条（节选）　违反本办法规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_e3ecc4fc9aeb_41 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_e3ecc4fc9aeb_41 (e : Evidence) :
    review check_e3ecc4fc9aeb_41 e = branch check_e3ecc4fc9aeb_41 ↔ matched check_e3ecc4fc9aeb_41 e :=
  branch_iff check_e3ecc4fc9aeb_41 e
example : tests check_e3ecc4fc9aeb_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第九条（节选）　承包集体所有的土地营造的森林、林木，其所有权属于承包方，双方另有约定的从其约定。
另有约定援引核对
-/
def check_2e2c415bb730_9 : Rule :=
  ⟨"承包集体所有的土地营造的森林、林木，其所有权属于承包方，", "双方另有约定", "的从其约定", .agreement, [], true⟩
theorem rule_2e2c415bb730_9 (e : Evidence) :
    review check_2e2c415bb730_9 e = branch check_2e2c415bb730_9 ↔ matched check_2e2c415bb730_9 e :=
  branch_iff check_2e2c415bb730_9 e
example : tests check_2e2c415bb730_9 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十七条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_c3fd5a83cc88_17 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_c3fd5a83cc88_17 (e : Evidence) :
    review check_c3fd5a83cc88_17 e = branch check_c3fd5a83cc88_17 ↔ matched check_c3fd5a83cc88_17 e :=
  branch_iff check_c3fd5a83cc88_17 e
example : tests check_c3fd5a83cc88_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第七十七条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_d33e5e249ba3_77 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_d33e5e249ba3_77 (e : Evidence) :
    review check_d33e5e249ba3_77 e = branch check_d33e5e249ba3_77 ↔ matched check_d33e5e249ba3_77 e :=
  branch_iff check_d33e5e249ba3_77 e
example : tests check_d33e5e249ba3_77 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第十条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_11269947277d_10 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_11269947277d_10 (e : Evidence) :
    review check_11269947277d_10 e = branch check_11269947277d_10 ↔ matched check_11269947277d_10 e :=
  branch_iff check_11269947277d_10 e
example : tests check_11269947277d_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第八条（节选）　法律、法规对批准主体另有规定的，从其规定。
另有规定援引核对
-/
def check_ace1addfd1ec_8 : Rule :=
  ⟨"", "法律、法规对批准主体另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_ace1addfd1ec_8 (e : Evidence) :
    review check_ace1addfd1ec_8 e = branch check_ace1addfd1ec_8 ↔ matched check_ace1addfd1ec_8 e :=
  branch_iff check_ace1addfd1ec_8 e
example : tests check_ace1addfd1ec_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第十二条（节选）　法律、法规对提供服务另有规定的除外。
另有规定例外核对
-/
def check_50f9571e3ab5_12 : Rule :=
  ⟨"", "法律、法规对提供服务另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_50f9571e3ab5_12 (e : Evidence) :
    review check_50f9571e3ab5_12 e = branch check_50f9571e3ab5_12 ↔ matched check_50f9571e3ab5_12 e :=
  branch_iff check_50f9571e3ab5_12 e
example : tests check_50f9571e3ab5_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第九条（节选）　社会保障卡依法具有在京津冀办理社会保障及其他公共服务事项的身份凭证功能，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_40bc20663135_9 : Rule :=
  ⟨"社会保障卡依法具有在京津冀办理社会保障及其他公共服务事项的身份凭证功能，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_40bc20663135_9 (e : Evidence) :
    review check_40bc20663135_9 e = branch check_40bc20663135_9 ↔ matched check_40bc20663135_9 e :=
  branch_iff check_40bc20663135_9 e
example : tests check_40bc20663135_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十四条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_faf73ea8e947_64 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_faf73ea8e947_64 (e : Evidence) :
    review check_faf73ea8e947_64 e = branch check_faf73ea8e947_64 ↔ matched check_faf73ea8e947_64 e :=
  branch_iff check_faf73ea8e947_64 e
example : tests check_faf73ea8e947_64 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十二条（节选）　除法律、法规、规章另有规定外，企业迁移后其持有的有效许可证件不再重复办理。
另有规定例外核对
-/
def check_faf73ea8e947_72 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，企业迁移后其持有的有效许可证件不再重复办理", .law, [.regulation, .rules], false⟩
theorem rule_faf73ea8e947_72 (e : Evidence) :
    review check_faf73ea8e947_72 e = branch check_faf73ea8e947_72 ↔ matched check_faf73ea8e947_72 e :=
  branch_iff check_faf73ea8e947_72 e
example : tests check_faf73ea8e947_72 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_b1d0296d60e2_41 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_b1d0296d60e2_41 (e : Evidence) :
    review check_b1d0296d60e2_41 e = branch check_b1d0296d60e2_41 ↔ matched check_b1d0296d60e2_41 e :=
  branch_iff check_b1d0296d60e2_41 e
example : tests check_b1d0296d60e2_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_1565e1b7abde_62 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_1565e1b7abde_62 (e : Evidence) :
    review check_1565e1b7abde_62 e = branch check_1565e1b7abde_62 ↔ matched check_1565e1b7abde_62 e :=
  branch_iff check_1565e1b7abde_62 e
example : tests check_1565e1b7abde_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第四十条（节选）　违反本规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_8a4910fa2c92_40 : Rule :=
  ⟨"违反本规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_8a4910fa2c92_40 (e : Evidence) :
    review check_8a4910fa2c92_40 e = branch check_8a4910fa2c92_40 ↔ matched check_8a4910fa2c92_40 e :=
  branch_iff check_8a4910fa2c92_40 e
example : tests check_8a4910fa2c92_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规、规章已有处理规定的，从其规定。
另有规定援引核对
-/
def check_fdd73ddfb5d6_40 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规、规章已有处理规定", "的，从其规定", .law, [.regulation, .rules], true⟩
theorem rule_fdd73ddfb5d6_40 (e : Evidence) :
    review check_fdd73ddfb5d6_40 e = branch check_fdd73ddfb5d6_40 ↔ matched check_fdd73ddfb5d6_40 e :=
  branch_iff check_fdd73ddfb5d6_40 e
example : tests check_fdd73ddfb5d6_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二十六条（节选）　使用特定海域不足三个月的排他性用海活动，海域使用人应当向海洋行政主管部门提出临时用海申请，国家另有规定的除外。
另有规定例外核对
-/
def check_8d1b01266d62_26 : Rule :=
  ⟨"使用特定海域不足三个月的排他性用海活动，海域使用人应当向海洋行政主管部门提出临时用海申请，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_8d1b01266d62_26 (e : Evidence) :
    review check_8d1b01266d62_26 e = branch check_8d1b01266d62_26 ↔ matched check_8d1b01266d62_26 e :=
  branch_iff check_8d1b01266d62_26 e
example : tests check_8d1b01266d62_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第五十七条（节选）　法律另有规定的，依照其规定。
另有规定援引核对
-/
def check_25aa9dd86caf_57 : Rule :=
  ⟨"", "法律另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_25aa9dd86caf_57 (e : Evidence) :
    review check_25aa9dd86caf_57 e = branch check_25aa9dd86caf_57 ↔ matched check_25aa9dd86caf_57 e :=
  branch_iff check_25aa9dd86caf_57 e
example : tests check_25aa9dd86caf_57 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十二条（节选）　向信用信息共享平台、信用服务机构等申请查询信用主体失信信息的期限为五年，国家另有规定的除外。
另有规定例外核对
-/
def check_3f085cebdfae_42 : Rule :=
  ⟨"向信用信息共享平台、信用服务机构等申请查询信用主体失信信息的期限为五年，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_3f085cebdfae_42 (e : Evidence) :
    review check_3f085cebdfae_42 e = branch check_3f085cebdfae_42 ↔ matched check_3f085cebdfae_42 e :=
  branch_iff check_3f085cebdfae_42 e
example : tests check_3f085cebdfae_42 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十五条（节选）　除法律、行政法规另有规定外，禁止将永久基本农田转为其他农用地；
另有规定例外核对
-/
def check_23a30bbbffe6_15 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，禁止将永久基本农田转为其他农用地", .law, [.administrative], false⟩
theorem rule_23a30bbbffe6_15 (e : Evidence) :
    review check_23a30bbbffe6_15 e = branch check_23a30bbbffe6_15 ↔ matched check_23a30bbbffe6_15 e :=
  branch_iff check_23a30bbbffe6_15 e
example : tests check_23a30bbbffe6_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_23a30bbbffe6_72 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_23a30bbbffe6_72 (e : Evidence) :
    review check_23a30bbbffe6_72 e = branch check_23a30bbbffe6_72 ↔ matched check_23a30bbbffe6_72 e :=
  branch_iff check_23a30bbbffe6_72 e
example : tests check_23a30bbbffe6_72 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_b60a6dd5fd31_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_b60a6dd5fd31_52 (e : Evidence) :
    review check_b60a6dd5fd31_52 e = branch check_b60a6dd5fd31_52 ↔ matched check_b60a6dd5fd31_52 e :=
  branch_iff check_b60a6dd5fd31_52 e
example : tests check_b60a6dd5fd31_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第四十条（节选）　对违反本条例规定的行为，有关法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_d81165adba48_40 : Rule :=
  ⟨"对违反本条例规定的行为，", "有关法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_d81165adba48_40 (e : Evidence) :
    review check_d81165adba48_40 e = branch check_d81165adba48_40 ↔ matched check_d81165adba48_40 e :=
  branch_iff check_d81165adba48_40 e
example : tests check_d81165adba48_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十七条（节选）　违反本条例规定的行为，有关法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_8b2b9d4ca953_57 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_8b2b9d4ca953_57 (e : Evidence) :
    review check_8b2b9d4ca953_57 e = branch check_8b2b9d4ca953_57 ↔ matched check_8b2b9d4ca953_57 e :=
  branch_iff check_8b2b9d4ca953_57 e
example : tests check_8b2b9d4ca953_57 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十一条（节选）　任何单位和个人不得使用非国家法定计量单位，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_7a93d9ae69e7_11 : Rule :=
  ⟨"任何单位和个人不得使用非国家法定计量单位，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_7a93d9ae69e7_11 (e : Evidence) :
    review check_7a93d9ae69e7_11 e = branch check_7a93d9ae69e7_11 ↔ matched check_7a93d9ae69e7_11 e :=
  branch_iff check_7a93d9ae69e7_11 e
example : tests check_7a93d9ae69e7_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十三条（节选）　在自然保护地和禁猎（渔）区、禁猎（渔）期内，禁止猎捕以及其他妨碍野生动物生息繁衍的活动，但法律法规另有规定的除外。
另有规定例外核对
-/
def check_898ca07b41fa_23 : Rule :=
  ⟨"在自然保护地和禁猎（渔）区、禁猎（渔）期内，禁止猎捕以及其他妨碍野生动物生息繁衍的活动，但", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_898ca07b41fa_23 (e : Evidence) :
    review check_898ca07b41fa_23 e = branch check_898ca07b41fa_23 ↔ matched check_898ca07b41fa_23 e :=
  branch_iff check_898ca07b41fa_23 e
example : tests check_898ca07b41fa_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第三十五条（节选）　违反本条例规定，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_64f87b800f49_35 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_64f87b800f49_35 (e : Evidence) :
    review check_64f87b800f49_35 e = branch check_64f87b800f49_35 ↔ matched check_64f87b800f49_35 e :=
  branch_iff check_64f87b800f49_35 e
example : tests check_64f87b800f49_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
