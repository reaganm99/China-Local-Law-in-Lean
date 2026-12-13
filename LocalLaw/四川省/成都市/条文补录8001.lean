import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第二十条（节选）　法律、行政法规对产品质量检验机构另有规定的，从其规定。
另有规定援引核对
-/
def check_6c9af649edd1_20 : Rule :=
  ⟨"", "法律、行政法规对产品质量检验机构另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_6c9af649edd1_20 (e : Evidence) :
    review check_6c9af649edd1_20 e = branch check_6c9af649edd1_20 ↔ matched check_6c9af649edd1_20 e :=
  branch_iff check_6c9af649edd1_20 e
example : tests check_6c9af649edd1_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第十四条（节选）　除法律、法规、规章另有规定外，市场主体迁移后其持有的有效许可证件不再重复办理。
另有规定例外核对
-/
def check_aafa900937ca_14 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，市场主体迁移后其持有的有效许可证件不再重复办理", .law, [.regulation, .rules], false⟩
theorem rule_aafa900937ca_14 (e : Evidence) :
    review check_aafa900937ca_14 e = branch check_aafa900937ca_14 ↔ matched check_aafa900937ca_14 e :=
  branch_iff check_aafa900937ca_14 e
example : tests check_aafa900937ca_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第十五条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_aafa900937ca_15 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_aafa900937ca_15 (e : Evidence) :
    review check_aafa900937ca_15 e = branch check_aafa900937ca_15 ↔ matched check_aafa900937ca_15 e :=
  branch_iff check_aafa900937ca_15 e
example : tests check_aafa900937ca_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十四条（节选）　除法律、法规另有规定外，不得强制或者变相强制市场主体接受中介服务。
另有规定例外核对
-/
def check_aafa900937ca_24 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，不得强制或者变相强制市场主体接受中介服务", .law, [.regulation], false⟩
theorem rule_aafa900937ca_24 (e : Evidence) :
    review check_aafa900937ca_24 e = branch check_aafa900937ca_24 ↔ matched check_aafa900937ca_24 e :=
  branch_iff check_aafa900937ca_24 e
example : tests check_aafa900937ca_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第四十三条（节选）　对已聘请建筑师、工程师等专业技术人员进行内部技术检查和内部质量管理的低风险建设项目，可以不再开展工程监理，但是法律、法规另有规定的除外。
另有规定例外核对
-/
def check_aafa900937ca_43 : Rule :=
  ⟨"对已聘请建筑师、工程师等专业技术人员进行内部技术检查和内部质量管理的低风险建设项目，可以不再开展工程监理，但是", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_aafa900937ca_43 (e : Evidence) :
    review check_aafa900937ca_43 e = branch check_aafa900937ca_43 ↔ matched check_aafa900937ca_43 e :=
  branch_iff check_aafa900937ca_43 e
example : tests check_aafa900937ca_43 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第四十七条（节选）　城乡规划主管部门应当将核发的选址意见书、建设用地规划许可证、建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证的许可内容在七个工作日内通过政府网站予以公布，法律法规另有规定的除外。
另有规定例外核对
-/
def check_e8fa2328d344_47 : Rule :=
  ⟨"城乡规划主管部门应当将核发的选址意见书、建设用地规划许可证、建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证的许可内容在七个工作日内通过政府网站予以公布，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e8fa2328d344_47 (e : Evidence) :
    review check_e8fa2328d344_47 e = branch check_e8fa2328d344_47 ↔ matched check_e8fa2328d344_47 e :=
  branch_iff check_e8fa2328d344_47 e
example : tests check_e8fa2328d344_47 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十九条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_02a158a1f9fd_19 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_02a158a1f9fd_19 (e : Evidence) :
    review check_02a158a1f9fd_19 e = branch check_02a158a1f9fd_19 ↔ matched check_02a158a1f9fd_19 e :=
  branch_iff check_02a158a1f9fd_19 e
example : tests check_02a158a1f9fd_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_02a158a1f9fd_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_02a158a1f9fd_42 (e : Evidence) :
    review check_02a158a1f9fd_42 e = branch check_02a158a1f9fd_42 ↔ matched check_02a158a1f9fd_42 e :=
  branch_iff check_02a158a1f9fd_42 e
example : tests check_02a158a1f9fd_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第十二条（节选）　除法律、行政法规另有规定外，可以通过共享获取的公共数据，不得重复收集、多头收集。
另有规定例外核对
-/
def check_d102e837a934_12 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，可以通过共享获取的公共数据，不得重复收集、多头收集", .law, [.administrative], false⟩
theorem rule_d102e837a934_12 (e : Evidence) :
    review check_d102e837a934_12 e = branch check_d102e837a934_12 ↔ matched check_d102e837a934_12 e :=
  branch_iff check_d102e837a934_12 e
example : tests check_d102e837a934_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第三十六条（节选）　除法律法规另有规定外，财政资金安排的竞争性科研项目的劳务费和绩效支出，经过技术合同认定登记的技术开发、技术咨询、技术服务等活动的奖酬支出，按照有关规定据实核增，计入当年单位绩效工资总额，不作为单位绩效工资总额基数。
另有规定例外核对
-/
def check_74e310a9e7a9_36 : Rule :=
  ⟨"除", "法律法规另有规定", "外，财政资金安排的竞争性科研项目的劳务费和绩效支出，经过技术合同认定登记的技术开发、技术咨询、技术服务等活动的奖酬支出，按照有关规定据实核增，计入当年单位绩效工资总额，不作为单位绩效工资总额基数", .law, [.regulation], false⟩
theorem rule_74e310a9e7a9_36 (e : Evidence) :
    review check_74e310a9e7a9_36 e = branch check_74e310a9e7a9_36 ↔ matched check_74e310a9e7a9_36 e :=
  branch_iff check_74e310a9e7a9_36 e
example : tests check_74e310a9e7a9_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
