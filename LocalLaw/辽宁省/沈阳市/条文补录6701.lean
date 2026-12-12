import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第八条（节选）　市和区、县（市）人民政府应当完善以普通学校随班就读为主体、以特殊教育学校为骨干、以送教服务为补充的多种形式的特殊教育体系建设，
同一记录办理事项核对
-/
def check_2f77d31f0e78_8 : Rule :=
  ⟨"市和区、县（市）人民政府应当", false, .actImprove, "以普通学校随班就读为主体、以特殊教育学校为骨干、以送教服务为补充的多种形式的特殊教育体系建设"⟩
theorem rule_2f77d31f0e78_8 (e : Evidence) :
    review check_2f77d31f0e78_8 e = .matched ↔ backed check_2f77d31f0e78_8 e :=
  matched_iff check_2f77d31f0e78_8 e
example : tests check_2f77d31f0e78_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十七条（节选）　市和区、县（市）人民政府及其有关主管部门应当完善公共资源交易平台建设，
同一记录办理事项核对
-/
def check_1374f146715e_17 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关主管部门应当", false, .actImprove, "公共资源交易平台建设"⟩
theorem rule_1374f146715e_17 (e : Evidence) :
    review check_1374f146715e_17 e = .matched ↔ backed check_1374f146715e_17 e :=
  matched_iff check_1374f146715e_17 e
example : tests check_1374f146715e_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第三条（节选）　农田水利设施的规划、建设、运行、维护等，应当遵循政府主导、部门协作、农民参与、社会支持的方针，
同一记录办理事项核对
-/
def check_3bf5821a4a0a_3 : Rule :=
  ⟨"农田水利设施的规划、建设、运行、维护等，应当", false, .actFollow, "政府主导、部门协作、农民参与、社会支持的方针"⟩
theorem rule_3bf5821a4a0a_3 (e : Evidence) :
    review check_3bf5821a4a0a_3 e = .matched ↔ backed check_3bf5821a4a0a_3 e :=
  matched_iff check_3bf5821a4a0a_3 e
example : tests check_3bf5821a4a0a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十六条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_cbc36c1f145c_56 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_cbc36c1f145c_56 (e : Evidence) :
    review check_cbc36c1f145c_56 e = .matched ↔ backed check_cbc36c1f145c_56 e :=
  matched_iff check_cbc36c1f145c_56 e
example : tests check_cbc36c1f145c_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第二十二条（节选）　地铁应当设置安全保护区。
同一记录办理事项核对
-/
def check_7cf88e5d32b3_22 : Rule :=
  ⟨"地铁应当", false, .actSetUp, "安全保护区"⟩
theorem rule_7cf88e5d32b3_22 (e : Evidence) :
    review check_7cf88e5d32b3_22 e = .matched ↔ backed check_7cf88e5d32b3_22 e :=
  matched_iff check_7cf88e5d32b3_22 e
example : tests check_7cf88e5d32b3_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第四条（节选）　任何单位和个人都应当遵守经依法批准公布的城乡规划，
同一记录办理事项核对
-/
def check_3b41a35a9a30_4 : Rule :=
  ⟨"任何单位和个人都应当", false, .actObserve, "经依法批准公布的城乡规划"⟩
theorem rule_3b41a35a9a30_4 (e : Evidence) :
    review check_3b41a35a9a30_4 e = .matched ↔ backed check_3b41a35a9a30_4 e :=
  matched_iff check_3b41a35a9a30_4 e
example : tests check_3b41a35a9a30_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第十九条（节选）　需要分期建设的，建设单位应当提供分期建设计划，
同一记录办理事项核对
-/
def check_3b41a35a9a30_19 : Rule :=
  ⟨"需要分期建设的，建设单位应当", false, .actSupply, "分期建设计划"⟩
theorem rule_3b41a35a9a30_19 (e : Evidence) :
    review check_3b41a35a9a30_19 e = .matched ↔ backed check_3b41a35a9a30_19 e :=
  matched_iff check_3b41a35a9a30_19 e
example : tests check_3b41a35a9a30_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十一条（节选）　编制涉及城市地下空间安排的详细规划，应当落实城市地下空间开发利用专项规划的有关要求。
同一记录办理事项核对
-/
def check_bb6f50f8b131_11 : Rule :=
  ⟨"编制涉及城市地下空间安排的详细规划，应当", false, .actImplement, "城市地下空间开发利用专项规划的有关要求"⟩
theorem rule_bb6f50f8b131_11 (e : Evidence) :
    review check_bb6f50f8b131_11 e = .matched ↔ backed check_bb6f50f8b131_11 e :=
  matched_iff check_bb6f50f8b131_11 e
example : tests check_bb6f50f8b131_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第十七条（节选）　工程施工现场应当设置围挡、警示标志和临时环境卫生设施。
同一记录办理事项核对
-/
def check_2f130a0cf90e_17 : Rule :=
  ⟨"工程施工现场应当", false, .actSetUp, "围挡、警示标志和临时环境卫生设施"⟩
theorem rule_2f130a0cf90e_17 (e : Evidence) :
    review check_2f130a0cf90e_17 e = .matched ↔ backed check_2f130a0cf90e_17 e :=
  matched_iff check_2f130a0cf90e_17 e
example : tests check_2f130a0cf90e_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第四十二条（节选）　市容和环境卫生主管部门应当建立健全城市环境卫生设施档案和管理制度。
同一记录办理事项核对
-/
def check_2f130a0cf90e_42 : Rule :=
  ⟨"市容和环境卫生主管部门应当", false, .actBuildAndImprove, "城市环境卫生设施档案和管理制度"⟩
theorem rule_2f130a0cf90e_42 (e : Evidence) :
    review check_2f130a0cf90e_42 e = .matched ↔ backed check_2f130a0cf90e_42 e :=
  matched_iff check_2f130a0cf90e_42 e
example : tests check_2f130a0cf90e_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十八条（节选）　市和区、县（市）人民政府应当健全居民委员会为主导，
同一记录办理事项核对
-/
def check_d4a0d6f40023_28 : Rule :=
  ⟨"市和区、县（市）人民政府应当", false, .actStrengthen, "居民委员会为主导"⟩
theorem rule_d4a0d6f40023_28 (e : Evidence) :
    review check_d4a0d6f40023_28 e = .matched ↔ backed check_d4a0d6f40023_28 e :=
  matched_iff check_d4a0d6f40023_28 e
example : tests check_d4a0d6f40023_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三十六条（节选）　街道办事处评议相关职能部门服务城市社区的事项，应当采取多种形式听取居民委员会的意见。
同一记录办理事项核对
-/
def check_d4a0d6f40023_36 : Rule :=
  ⟨"街道办事处评议相关职能部门服务城市社区的事项，应当", false, .actTake, "多种形式听取居民委员会的意见"⟩
theorem rule_d4a0d6f40023_36 (e : Evidence) :
    review check_d4a0d6f40023_36 e = .matched ↔ backed check_d4a0d6f40023_36 e :=
  matched_iff check_d4a0d6f40023_36 e
example : tests check_d4a0d6f40023_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第十四条（节选）　幼儿园应当遵循学龄前儿童身心发展规律，
同一记录办理事项核对
-/
def check_7cc8d1f1f843_14 : Rule :=
  ⟨"幼儿园应当", false, .actFollow, "学龄前儿童身心发展规律"⟩
theorem rule_7cc8d1f1f843_14 (e : Evidence) :
    review check_7cc8d1f1f843_14 e = .matched ↔ backed check_7cc8d1f1f843_14 e :=
  matched_iff check_7cc8d1f1f843_14 e
example : tests check_7cc8d1f1f843_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十二条（节选）　工会应当监督用人单位，
同一记录办理事项核对
-/
def check_fe5935cf430c_12 : Rule :=
  ⟨"工会应当", false, .actOversee, "用人单位"⟩
theorem rule_fe5935cf430c_12 (e : Evidence) :
    review check_fe5935cf430c_12 e = .matched ↔ backed check_fe5935cf430c_12 e :=
  matched_iff check_fe5935cf430c_12 e
example : tests check_fe5935cf430c_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第五条（节选）　开展志愿服务应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_f4a13763b3db_5 : Rule :=
  ⟨"开展志愿服务应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_f4a13763b3db_5 (e : Evidence) :
    review check_f4a13763b3db_5 e = .matched ↔ backed check_f4a13763b3db_5 e :=
  matched_iff check_f4a13763b3db_5 e
example : tests check_f4a13763b3db_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第五条（节选）　从事技术贸易和技术贸易服务，必须遵循自愿平等、有偿互利、诚实信用和协商一致的原则。
同一记录办理事项核对
-/
def check_9eb3f11d76c3_5 : Rule :=
  ⟨"从事技术贸易和技术贸易服务，必须", false, .actFollow, "自愿平等、有偿互利、诚实信用和协商一致的原则"⟩
theorem rule_9eb3f11d76c3_5 (e : Evidence) :
    review check_9eb3f11d76c3_5 e = .matched ↔ backed check_9eb3f11d76c3_5 e :=
  matched_iff check_9eb3f11d76c3_5 e
example : tests check_9eb3f11d76c3_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第十七条（节选）　报刊、广播、电视和网络等媒体应当开展吸烟有害健康和控制吸烟的公益宣传，
同一记录办理事项核对
-/
def check_2b3a1814a6e5_17 : Rule :=
  ⟨"报刊、广播、电视和网络等媒体应当", false, .actCarryOut, "吸烟有害健康和控制吸烟的公益宣传"⟩
theorem rule_2b3a1814a6e5_17 (e : Evidence) :
    review check_2b3a1814a6e5_17 e = .matched ↔ backed check_2b3a1814a6e5_17 e :=
  matched_iff check_2b3a1814a6e5_17 e
example : tests check_2b3a1814a6e5_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当完善科技、财政、投资、金融、人才、知识产权、政府采购等方面的政策措施，
同一记录办理事项核对
-/
def check_290cf068bc0e_33 : Rule :=
  ⟨"市和区、县（市）人民政府应当", false, .actImprove, "科技、财政、投资、金融、人才、知识产权、政府采购等方面的政策措施"⟩
theorem rule_290cf068bc0e_33 (e : Evidence) :
    review check_290cf068bc0e_33 e = .matched ↔ backed check_290cf068bc0e_33 e :=
  matched_iff check_290cf068bc0e_33 e
example : tests check_290cf068bc0e_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十九条（节选）　市和区、县（市）人民政府应当建立城市供热保障金，
同一记录办理事项核对
-/
def check_8bc4ec1029c8_39 : Rule :=
  ⟨"市和区、县（市）人民政府应当", false, .actBuild, "城市供热保障金"⟩
theorem rule_8bc4ec1029c8_39 (e : Evidence) :
    review check_8bc4ec1029c8_39 e = .matched ↔ backed check_8bc4ec1029c8_39 e :=
  matched_iff check_8bc4ec1029c8_39 e
example : tests check_8bc4ec1029c8_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第三十条（节选）　国家机关办公建筑和大型公共建筑的所有权人、使用权人或者其委托的物业服务企业应当建立建筑运行能耗统计档案，
同一记录办理事项核对
-/
def check_55810b30d087_30 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人、使用权人或者其委托的物业服务企业应当", false, .actBuild, "建筑运行能耗统计档案"⟩
theorem rule_55810b30d087_30 (e : Evidence) :
    review check_55810b30d087_30 e = .matched ↔ backed check_55810b30d087_30 e :=
  matched_iff check_55810b30d087_30 e
example : tests check_55810b30d087_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第九条（节选）　市和区、县（市）人民政府应当组织气象主管机构和有关部门，
同一记录办理事项核对
-/
def check_2fdd046dfc54_9 : Rule :=
  ⟨"市和区、县（市）人民政府应当", false, .actOrganize, "气象主管机构和有关部门"⟩
theorem rule_2fdd046dfc54_9 (e : Evidence) :
    review check_2fdd046dfc54_9 e = .matched ↔ backed check_2fdd046dfc54_9 e :=
  matched_iff check_2fdd046dfc54_9 e
example : tests check_2fdd046dfc54_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十条（节选）　生活垃圾分类管理责任人应当建立生活垃圾管理台账，
同一记录办理事项核对
-/
def check_06c0477e609c_20 : Rule :=
  ⟨"生活垃圾分类管理责任人应当", false, .actBuild, "生活垃圾管理台账"⟩
theorem rule_06c0477e609c_20 (e : Evidence) :
    review check_06c0477e609c_20 e = .matched ↔ backed check_06c0477e609c_20 e :=
  matched_iff check_06c0477e609c_20 e
example : tests check_06c0477e609c_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第七条（节选）　电梯生产、经营、使用、维护保养等单位应当履行电梯安全主体责任，
同一记录办理事项核对
-/
def check_14b30ad9922a_7 : Rule :=
  ⟨"电梯生产、经营、使用、维护保养等单位应当", false, .actFulfill, "电梯安全主体责任"⟩
theorem rule_14b30ad9922a_7 (e : Evidence) :
    review check_14b30ad9922a_7 e = .matched ↔ backed check_14b30ad9922a_7 e :=
  matched_iff check_14b30ad9922a_7 e
example : tests check_14b30ad9922a_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第十四条（节选）　各级科学技术协会应当开展经常性、群众性和社会性的科普活动；
同一记录办理事项核对
-/
def check_8911e70accc4_14 : Rule :=
  ⟨"各级科学技术协会应当", false, .actCarryOut, "经常性、群众性和社会性的科普活动"⟩
theorem rule_8911e70accc4_14 (e : Evidence) :
    review check_8911e70accc4_14 e = .matched ↔ backed check_8911e70accc4_14 e :=
  matched_iff check_8911e70accc4_14 e
example : tests check_8911e70accc4_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
