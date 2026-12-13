import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十九条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_1987789056d3_19 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_1987789056d3_19 (e : Evidence) :
    review check_1987789056d3_19 e = branch check_1987789056d3_19 ↔ matched check_1987789056d3_19 e :=
  branch_iff check_1987789056d3_19 e
example : tests check_1987789056d3_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第十二条（节选）　除法律、行政法规另有规定外，经营许可事项不得作为市场主体登记的前置条件。
另有规定例外核对
-/
def check_fd3f4ddfd8a6_12 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，经营许可事项不得作为市场主体登记的前置条件", .law, [.administrative], false⟩
theorem rule_fd3f4ddfd8a6_12 (e : Evidence) :
    review check_fd3f4ddfd8a6_12 e = branch check_fd3f4ddfd8a6_12 ↔ matched check_fd3f4ddfd8a6_12 e :=
  branch_iff check_fd3f4ddfd8a6_12 e
example : tests check_fd3f4ddfd8a6_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第十四条（节选）　除法律、行政法规另有规定外，各级人民政府及有关部门不得要求市场主体在指定地区登记注册，不得对市场主体跨区域经营或者迁移设置障碍。
另有规定例外核对
-/
def check_fd3f4ddfd8a6_14 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，各级人民政府及有关部门不得要求市场主体在指定地区登记注册，不得对市场主体跨区域经营或者迁移设置障碍", .law, [.administrative], false⟩
theorem rule_fd3f4ddfd8a6_14 (e : Evidence) :
    review check_fd3f4ddfd8a6_14 e = branch check_fd3f4ddfd8a6_14 ↔ matched check_fd3f4ddfd8a6_14 e :=
  branch_iff check_fd3f4ddfd8a6_14 e
example : tests check_fd3f4ddfd8a6_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三十七条（节选）　除法律、行政法规另有规定外，各级人民政府及有关部门不得设定区域性、行业性或者部门间的中介服务机构执业限制，不得通过限额管理控制中介服务机构数量。
另有规定例外核对
-/
def check_fd3f4ddfd8a6_37 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，各级人民政府及有关部门不得设定区域性、行业性或者部门间的中介服务机构执业限制，不得通过限额管理控制中介服务机构数量", .law, [.administrative], false⟩
theorem rule_fd3f4ddfd8a6_37 (e : Evidence) :
    review check_fd3f4ddfd8a6_37 e = branch check_fd3f4ddfd8a6_37 ↔ matched check_fd3f4ddfd8a6_37 e :=
  branch_iff check_fd3f4ddfd8a6_37 e
example : tests check_fd3f4ddfd8a6_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第五十六条（节选）　除法律、行政法规另有规定外，有关部门向市场主体发放的电子证照与纸质证照具有同等法律效力。
另有规定例外核对
-/
def check_fd3f4ddfd8a6_56 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，有关部门向市场主体发放的电子证照与纸质证照具有同等法律效力", .law, [.administrative], false⟩
theorem rule_fd3f4ddfd8a6_56 (e : Evidence) :
    review check_fd3f4ddfd8a6_56 e = branch check_fd3f4ddfd8a6_56 ↔ matched check_fd3f4ddfd8a6_56 e :=
  branch_iff check_fd3f4ddfd8a6_56 e
example : tests check_fd3f4ddfd8a6_56 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十五条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_75335300d542_15 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_75335300d542_15 (e : Evidence) :
    review check_75335300d542_15 e = branch check_75335300d542_15 ↔ matched check_75335300d542_15 e :=
  branch_iff check_75335300d542_15 e
example : tests check_75335300d542_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第三十九条（节选）　除法律、行政法规另有规定的外，同级行政机关和上下级行政机关之间应当共享公共数据，公共数据共享权限按照国家和省有关规定执行。
另有规定例外核对
-/
def check_75335300d542_39 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "的外，同级行政机关和上下级行政机关之间应当共享公共数据，公共数据共享权限按照国家和省有关规定执行", .law, [.administrative], false⟩
theorem rule_75335300d542_39 (e : Evidence) :
    review check_75335300d542_39 e = branch check_75335300d542_39 ↔ matched check_75335300d542_39 e :=
  branch_iff check_75335300d542_39 e
example : tests check_75335300d542_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第十六条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_9254a041d75b_16 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_9254a041d75b_16 (e : Evidence) :
    review check_9254a041d75b_16 e = branch check_9254a041d75b_16 ↔ matched check_9254a041d75b_16 e :=
  branch_iff check_9254a041d75b_16 e
example : tests check_9254a041d75b_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第二十五条（节选）　法律、法规对专项规划、区域规划的发布另有规定的，从其规定。
另有规定援引核对
-/
def check_df5b44209454_25 : Rule :=
  ⟨"", "法律、法规对专项规划、区域规划的发布另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_df5b44209454_25 (e : Evidence) :
    review check_df5b44209454_25 e = branch check_df5b44209454_25 ↔ matched check_df5b44209454_25 e :=
  branch_iff check_df5b44209454_25 e
example : tests check_df5b44209454_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第三十二条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_e17812b3f9ad_32 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_e17812b3f9ad_32 (e : Evidence) :
    review check_e17812b3f9ad_32 e = branch check_e17812b3f9ad_32 ↔ matched check_e17812b3f9ad_32 e :=
  branch_iff check_e17812b3f9ad_32 e
example : tests check_e17812b3f9ad_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十四条（节选）　双方另有约定的，从其约定。
另有约定援引核对
-/
def check_964c4b0f9b44_14 : Rule :=
  ⟨"", "双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_964c4b0f9b44_14 (e : Evidence) :
    review check_964c4b0f9b44_14 e = branch check_964c4b0f9b44_14 ↔ matched check_964c4b0f9b44_14 e :=
  branch_iff check_964c4b0f9b44_14 e
example : tests check_964c4b0f9b44_14 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第三十条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_1c112990b7c6_30 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_1c112990b7c6_30 (e : Evidence) :
    review check_1c112990b7c6_30 e = branch check_1c112990b7c6_30 ↔ matched check_1c112990b7c6_30 e :=
  branch_iff check_1c112990b7c6_30 e
example : tests check_1c112990b7c6_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三十四条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制民营企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向民营企业收费或者变相收费。
另有规定例外核对
-/
def check_e1daa62f07b2_34 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制民营企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向民营企业收费或者变相收费", .law, [.regulation], false⟩
theorem rule_e1daa62f07b2_34 (e : Evidence) :
    review check_e1daa62f07b2_34 e = branch check_e1daa62f07b2_34 ↔ matched check_e1daa62f07b2_34 e :=
  branch_iff check_e1daa62f07b2_34 e
example : tests check_e1daa62f07b2_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第四十九条（节选）　本省行政区域内外商投资企业、农民专业合作社、村（股份）经济合作社和个体工商户发展促进工作，参照适用本条例，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_e1daa62f07b2_49 : Rule :=
  ⟨"本省行政区域内外商投资企业、农民专业合作社、村（股份）经济合作社和个体工商户发展促进工作，参照适用本条例，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_e1daa62f07b2_49 (e : Evidence) :
    review check_e1daa62f07b2_49 e = branch check_e1daa62f07b2_49 ↔ matched check_e1daa62f07b2_49 e :=
  branch_iff check_e1daa62f07b2_49 e
example : tests check_e1daa62f07b2_49 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第四十三条（节选）　国务院另有规定的，从其规定。
另有规定援引核对
-/
def check_9f30a973ea2c_43 : Rule :=
  ⟨"", "国务院另有规定", "的，从其规定", .stateCouncil, [], true⟩
theorem rule_9f30a973ea2c_43 (e : Evidence) :
    review check_9f30a973ea2c_43 e = branch check_9f30a973ea2c_43 ↔ matched check_9f30a973ea2c_43 e :=
  branch_iff check_9f30a973ea2c_43 e
example : tests check_9f30a973ea2c_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第二条（节选）　法律、法规对压力容器、压力管道等特种设备另有规定的，从其规定。
另有规定援引核对
-/
def check_f8c3d578aea2_2 : Rule :=
  ⟨"", "法律、法规对压力容器、压力管道等特种设备另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_f8c3d578aea2_2 (e : Evidence) :
    review check_f8c3d578aea2_2 e = branch check_f8c3d578aea2_2 ↔ matched check_f8c3d578aea2_2 e :=
  branch_iff check_f8c3d578aea2_2 e
example : tests check_f8c3d578aea2_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
