import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十四条（节选）　供热单位未在供热期间公开便民服务电话或者安排工作人员二十四小时值班的，由供热主管部门责令限期改正；
责令限期改正事项核对
-/
def check_99fc5d1f9424_54 : Rule :=
  ⟨"供热单位未在供热期间公开便民服务电话或者安排工作人员二十四小时值班的", "供热主管部门", "改正", .deadline⟩
theorem rule_99fc5d1f9424_54 (e : Evidence) :
    review check_99fc5d1f9424_54 e = .matched ↔ confirmed check_99fc5d1f9424_54 e :=
  matched_iff check_99fc5d1f9424_54 e
example : tests check_99fc5d1f9424_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十六条（节选）　违反本条例第七条，擅自在公路上设卡、收费的，由交通运输主管部门责令停止违法行为，
责令停止事项核对
-/
def check_1db3dfbe6d54_36 : Rule :=
  ⟨"违反本条例第七条，擅自在公路上设卡、收费的", "交通运输主管部门", "停止违法行为", .unspecified⟩
theorem rule_1db3dfbe6d54_36 (e : Evidence) :
    review check_1db3dfbe6d54_36 e = .matched ↔ confirmed check_1db3dfbe6d54_36 e :=
  matched_iff check_1db3dfbe6d54_36 e
example : tests check_1db3dfbe6d54_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十八条（节选）　违反本条例第十二条、第二十四条规定，造成公路路面损坏、污染或者影响公路畅通的，或者违反本条例第二十条规定，将公路作为试车场地的，由交通运输综合执法机构责令停止违法行为，
责令停止事项核对
-/
def check_1db3dfbe6d54_38 : Rule :=
  ⟨"违反本条例第十二条、第二十四条规定，造成公路路面损坏、污染或者影响公路畅通的，或者违反本条例第二十条规定，将公路作为试车场地的", "交通运输综合执法机构", "停止违法行为", .unspecified⟩
theorem rule_1db3dfbe6d54_38 (e : Evidence) :
    review check_1db3dfbe6d54_38 e = .matched ↔ confirmed check_1db3dfbe6d54_38 e :=
  matched_iff check_1db3dfbe6d54_38 e
example : tests check_1db3dfbe6d54_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十六条（节选）　经营者违反本条例第十二条、第十三条规定的，由监督检查部门责令限期改正，
责令限期改正事项核对
-/
def check_3d6bc906a97c_36 : Rule :=
  ⟨"经营者违反本条例第十二条、第十三条规定的", "监督检查部门", "改正", .deadline⟩
theorem rule_3d6bc906a97c_36 (e : Evidence) :
    review check_3d6bc906a97c_36 e = .matched ↔ confirmed check_3d6bc906a97c_36 e :=
  matched_iff check_3d6bc906a97c_36 e
example : tests check_3d6bc906a97c_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十九条（节选）　产生生活垃圾的单位或者个人，未在指定的地点分类投放生活垃圾的，由县级以上人民政府环境卫生主管部门责令改正；
责令改正事项核对
-/
def check_81eb94a0b204_59 : Rule :=
  ⟨"产生生活垃圾的单位或者个人，未在指定的地点分类投放生活垃圾的", "县级以上人民政府环境卫生主管部门", "改正", .unspecified⟩
theorem rule_81eb94a0b204_59 (e : Evidence) :
    review check_81eb94a0b204_59 e = .matched ↔ confirmed check_81eb94a0b204_59 e :=
  matched_iff check_81eb94a0b204_59 e
example : tests check_81eb94a0b204_59 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第七十条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府自然资源主管部门责令停止建设；
责令停止事项核对
-/
def check_2621b1950e60_70 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "县级以上人民政府自然资源主管部门", "停止建设", .unspecified⟩
theorem rule_2621b1950e60_70 (e : Evidence) :
    review check_2621b1950e60_70 e = .matched ↔ confirmed check_2621b1950e60_70 e :=
  matched_iff check_2621b1950e60_70 e
example : tests check_2621b1950e60_70 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十八条（节选）　地下管线工程建设单位未进行放线开工建设的，由城乡规划主管部门责令限期改正，
责令限期改正事项核对
-/
def check_fbf0b50c0bdb_38 : Rule :=
  ⟨"地下管线工程建设单位未进行放线开工建设的", "城乡规划主管部门", "改正", .deadline⟩
theorem rule_fbf0b50c0bdb_38 (e : Evidence) :
    review check_fbf0b50c0bdb_38 e = .matched ↔ confirmed check_fbf0b50c0bdb_38 e :=
  matched_iff check_fbf0b50c0bdb_38 e
example : tests check_fbf0b50c0bdb_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十五条（节选）　对不符合施工条件的建筑工程颁发施工许可证的，或对不合格的建筑工程出具质量合格文件或按合格工程验收的，由上级机关责令改正，
责令改正事项核对
-/
def check_270a545e5fe5_65 : Rule :=
  ⟨"对不符合施工条件的建筑工程颁发施工许可证的，或对不合格的建筑工程出具质量合格文件或按合格工程验收的", "上级机关", "改正", .unspecified⟩
theorem rule_270a545e5fe5_65 (e : Evidence) :
    review check_270a545e5fe5_65 e = .matched ↔ confirmed check_270a545e5fe5_65 e :=
  matched_iff check_270a545e5fe5_65 e
example : tests check_270a545e5fe5_65 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第三十条（节选）　违反本条例第二十五条规定，从事大气环境影响评价的单位进行工程项目大气环境评价时，使用的气象资料不符合国家气象技术标准的，由县级以上气象主管机构责令改正，
责令改正事项核对
-/
def check_4f0ce48c8e81_30 : Rule :=
  ⟨"违反本条例第二十五条规定，从事大气环境影响评价的单位进行工程项目大气环境评价时，使用的气象资料不符合国家气象技术标准的", "县级以上气象主管机构", "改正", .unspecified⟩
theorem rule_4f0ce48c8e81_30 (e : Evidence) :
    review check_4f0ce48c8e81_30 e = .matched ↔ confirmed check_4f0ce48c8e81_30 e :=
  matched_iff check_4f0ce48c8e81_30 e
example : tests check_4f0ce48c8e81_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十三条（节选）　违反本条例规定，未经业主大会同意，物业服务企业擅自改变物业服务用房的用途的，由设区的市、县（市、区）房地产行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_165598f092ac_53 : Rule :=
  ⟨"违反本条例规定，未经业主大会同意，物业服务企业擅自改变物业服务用房的用途的", "设区的市、县（市、区）房地产行政主管部门", "改正", .deadline⟩
theorem rule_165598f092ac_53 (e : Evidence) :
    review check_165598f092ac_53 e = .matched ↔ confirmed check_165598f092ac_53 e :=
  matched_iff check_165598f092ac_53 e
example : tests check_165598f092ac_53 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十三条（节选）　违反本规定，电动自行车销售者未公示电动自行车车辆属性信息的，由市场监督管理部门责令改正，
责令改正事项核对
-/
def check_780393bb079a_23 : Rule :=
  ⟨"违反本规定，电动自行车销售者未公示电动自行车车辆属性信息的", "市场监督管理部门", "改正", .unspecified⟩
theorem rule_780393bb079a_23 (e : Evidence) :
    review check_780393bb079a_23 e = .matched ↔ confirmed check_780393bb079a_23 e :=
  matched_iff check_780393bb079a_23 e
example : tests check_780393bb079a_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十三条（节选）　违反本条例规定，被审计单位拒绝、拖延、谎报、瞒报与审计事项有关的资料，或者拒绝、阻碍检查的，由审计机关责令改正，
责令改正事项核对
-/
def check_4cfc2a16b61d_23 : Rule :=
  ⟨"违反本条例规定，被审计单位拒绝、拖延、谎报、瞒报与审计事项有关的资料，或者拒绝、阻碍检查的", "审计机关", "改正", .unspecified⟩
theorem rule_4cfc2a16b61d_23 (e : Evidence) :
    review check_4cfc2a16b61d_23 e = .matched ↔ confirmed check_4cfc2a16b61d_23 e :=
  matched_iff check_4cfc2a16b61d_23 e
example : tests check_4cfc2a16b61d_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二十二条（节选）　违反本条例第九条第一项规定，在禁牧区域内放牧的，由县级以上人民政府农牧、林业主管部门或者乡（镇）人民政府责令改正，
责令改正事项核对
-/
def check_bc0cb4762cbd_22 : Rule :=
  ⟨"违反本条例第九条第一项规定，在禁牧区域内放牧的", "县级以上人民政府农牧、林业主管部门或者乡（镇）人民政府", "改正", .unspecified⟩
theorem rule_bc0cb4762cbd_22 (e : Evidence) :
    review check_bc0cb4762cbd_22 e = .matched ↔ confirmed check_bc0cb4762cbd_22 e :=
  matched_iff check_bc0cb4762cbd_22 e
example : tests check_bc0cb4762cbd_22 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十八条（节选）　违反本条例规定，在长城保护范围内修建坟墓、种植危害长城安全的植物或者依托长城建造建（构）筑物的，由县级人民政府文物主管部门责令改正，
责令改正事项核对
-/
def check_0653c7d0b8f3_38 : Rule :=
  ⟨"违反本条例规定，在长城保护范围内修建坟墓、种植危害长城安全的植物或者依托长城建造建（构）筑物的", "县级人民政府文物主管部门", "改正", .unspecified⟩
theorem rule_0653c7d0b8f3_38 (e : Evidence) :
    review check_0653c7d0b8f3_38 e = .matched ↔ confirmed check_0653c7d0b8f3_38 e :=
  matched_iff check_0653c7d0b8f3_38 e
example : tests check_0653c7d0b8f3_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十七条（节选）　违反本条例第二十八条规定，侵占、挪用、挤占预防接种工作经费的，由县级以上人民政府责令改正，
责令改正事项核对
-/
def check_e7c441122edf_47 : Rule :=
  ⟨"违反本条例第二十八条规定，侵占、挪用、挤占预防接种工作经费的", "县级以上人民政府", "改正", .unspecified⟩
theorem rule_e7c441122edf_47 (e : Evidence) :
    review check_e7c441122edf_47 e = .matched ↔ confirmed check_e7c441122edf_47 e :=
  matched_iff check_e7c441122edf_47 e
example : tests check_e7c441122edf_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
