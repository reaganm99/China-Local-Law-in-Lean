import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十八条（节选）　华侨、香港及澳门特别行政区居民、台湾同胞及其企业或其他经济组织在开发区投资兴办的企业，参照本条例有关外商投资企业的规定执行。
按参照援引核对办理
-/
def check_aaf19dfc6b17_28 : Rule :=
  ⟨"华侨、香港及澳门特别行政区居民、台湾同胞及其企业或其他经济组织在开发区投资兴办的企业，", "参照", "本条例有关外商投资企业的规定", "执行", .analogous⟩
theorem rule_aaf19dfc6b17_28 (e : Evidence) :
    review check_aaf19dfc6b17_28 e = success check_aaf19dfc6b17_28.mode ↔
    e.scope check_aaf19dfc6b17_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aaf19dfc6b17_28.authority = .yes ∧ e.version check_aaf19dfc6b17_28.authority = .yes ∧
    route check_aaf19dfc6b17_28 e = .yes ∧ e.performed check_aaf19dfc6b17_28.act = .yes ∧
    e.conformity check_aaf19dfc6b17_28.authority check_aaf19dfc6b17_28.act = .yes :=
  success_iff check_aaf19dfc6b17_28 e
example : tests check_aaf19dfc6b17_28 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十七条（节选）　业主大会决定在物业服务合同期限内解聘物业服务企业的，依照《中华人民共和国民法典》的有关规定执行。
按明文援引核对办理
-/
def check_b4d71d310d83_57 : Rule :=
  ⟨"业主大会决定在物业服务合同期限内解聘物业服务企业的，", "依照", "《中华人民共和国民法典》的有关规定", "执行", .direct⟩
theorem rule_b4d71d310d83_57 (e : Evidence) :
    review check_b4d71d310d83_57 e = success check_b4d71d310d83_57.mode ↔
    e.scope check_b4d71d310d83_57.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b4d71d310d83_57.authority = .yes ∧ e.version check_b4d71d310d83_57.authority = .yes ∧
    route check_b4d71d310d83_57 e = .yes ∧ e.performed check_b4d71d310d83_57.act = .yes ∧
    e.conformity check_b4d71d310d83_57.authority check_b4d71d310d83_57.act = .yes :=
  success_iff check_b4d71d310d83_57 e
example : tests check_b4d71d310d83_57 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十四条（节选）　国家和省历史文化名城、街区、名镇、名村保护规划的编制、审议、审批或者修改以及保护范围内的保护措施依照国家和省相关法律法规规定执行。
按明文援引核对办理
-/
def check_584f3ba643b1_14 : Rule :=
  ⟨"国家和省历史文化名城、街区、名镇、名村保护规划的编制、审议、审批或者修改以及保护范围内的保护措施", "依照", "国家和省相关法律法规规定", "执行", .direct⟩
theorem rule_584f3ba643b1_14 (e : Evidence) :
    review check_584f3ba643b1_14 e = success check_584f3ba643b1_14.mode ↔
    e.scope check_584f3ba643b1_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_584f3ba643b1_14.authority = .yes ∧ e.version check_584f3ba643b1_14.authority = .yes ∧
    route check_584f3ba643b1_14 e = .yes ∧ e.performed check_584f3ba643b1_14.act = .yes ∧
    e.conformity check_584f3ba643b1_14.authority check_584f3ba643b1_14.act = .yes :=
  success_iff check_584f3ba643b1_14 e
example : tests check_584f3ba643b1_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第六十一条（节选）　历史风貌区、历史街巷、历史地段的保护参照历史文化街区保护的相关规定执行。
按参照援引核对办理
-/
def check_584f3ba643b1_61 : Rule :=
  ⟨"历史风貌区、历史街巷、历史地段的保护", "参照", "历史文化街区保护的相关规定", "执行", .analogous⟩
theorem rule_584f3ba643b1_61 (e : Evidence) :
    review check_584f3ba643b1_61 e = success check_584f3ba643b1_61.mode ↔
    e.scope check_584f3ba643b1_61.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_584f3ba643b1_61.authority = .yes ∧ e.version check_584f3ba643b1_61.authority = .yes ∧
    route check_584f3ba643b1_61 e = .yes ∧ e.performed check_584f3ba643b1_61.act = .yes ∧
    e.conformity check_584f3ba643b1_61.authority check_584f3ba643b1_61.act = .yes :=
  success_iff check_584f3ba643b1_61 e
example : tests check_584f3ba643b1_61 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第十四条（节选）　有建筑幕墙的房屋，房屋使用安全责任人应当依照规定对建筑幕墙进行安全维护、检修、鉴定。
按明文援引核对办理
-/
def check_2106932b6914_14 : Rule :=
  ⟨"有建筑幕墙的房屋，房屋使用安全责任人应当", "依照", "规定", "对建筑幕墙进行安全维护、检修、鉴定", .direct⟩
theorem rule_2106932b6914_14 (e : Evidence) :
    review check_2106932b6914_14 e = success check_2106932b6914_14.mode ↔
    e.scope check_2106932b6914_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2106932b6914_14.authority = .yes ∧ e.version check_2106932b6914_14.authority = .yes ∧
    route check_2106932b6914_14 e = .yes ∧ e.performed check_2106932b6914_14.act = .yes ∧
    e.conformity check_2106932b6914_14.authority check_2106932b6914_14.act = .yes :=
  success_iff check_2106932b6914_14 e
example : tests check_2106932b6914_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第二十五条（节选）　房屋装修工程开工前应当申领建筑工程施工许可证的，依照《中华人民共和国建筑法》等有关法律、法规的规定办理。
按明文援引核对办理
-/
def check_2106932b6914_25 : Rule :=
  ⟨"房屋装修工程开工前应当申领建筑工程施工许可证的，", "依照", "《中华人民共和国建筑法》等有关法律、法规的规定", "办理", .direct⟩
theorem rule_2106932b6914_25 (e : Evidence) :
    review check_2106932b6914_25 e = success check_2106932b6914_25.mode ↔
    e.scope check_2106932b6914_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2106932b6914_25.authority = .yes ∧ e.version check_2106932b6914_25.authority = .yes ∧
    route check_2106932b6914_25 e = .yes ∧ e.performed check_2106932b6914_25.act = .yes ∧
    e.conformity check_2106932b6914_25.authority check_2106932b6914_25.act = .yes :=
  success_iff check_2106932b6914_25 e
example : tests check_2106932b6914_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三十三条（节选）　低效工业用地涉及的工业项目配套行政办公、生活服务设施的建筑面积占地上建筑总面积比例，按照国家、省有关规定执行。
按明文援引核对办理
-/
def check_f29068d5e79f_33 : Rule :=
  ⟨"低效工业用地涉及的工业项目配套行政办公、生活服务设施的建筑面积占地上建筑总面积比例，", "按照", "国家、省有关规定", "执行", .direct⟩
theorem rule_f29068d5e79f_33 (e : Evidence) :
    review check_f29068d5e79f_33 e = success check_f29068d5e79f_33.mode ↔
    e.scope check_f29068d5e79f_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f29068d5e79f_33.authority = .yes ∧ e.version check_f29068d5e79f_33.authority = .yes ∧
    route check_f29068d5e79f_33 e = .yes ∧ e.performed check_f29068d5e79f_33.act = .yes ∧
    e.conformity check_f29068d5e79f_33.authority check_f29068d5e79f_33.act = .yes :=
  success_iff check_f29068d5e79f_33 e
example : tests check_f29068d5e79f_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十一条（节选）　纳入年度实施计划的城市更新项目，以及更新项目涉及多宗地块合并、更新后交易等情形的，依照法律法规和相关规定享受有关税费优惠和资金补助政策。
按明文援引核对办理
-/
def check_f29068d5e79f_41 : Rule :=
  ⟨"纳入年度实施计划的城市更新项目，以及更新项目涉及多宗地块合并、更新后交易等情形的，", "依照", "法律法规和相关规定", "享受有关税费优惠和资金补助政策", .direct⟩
theorem rule_f29068d5e79f_41 (e : Evidence) :
    review check_f29068d5e79f_41 e = success check_f29068d5e79f_41.mode ↔
    e.scope check_f29068d5e79f_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f29068d5e79f_41.authority = .yes ∧ e.version check_f29068d5e79f_41.authority = .yes ∧
    route check_f29068d5e79f_41 e = .yes ∧ e.performed check_f29068d5e79f_41.act = .yes ∧
    e.conformity check_f29068d5e79f_41.authority check_f29068d5e79f_41.act = .yes :=
  success_iff check_f29068d5e79f_41 e
example : tests check_f29068d5e79f_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十五条（节选）　城市绿地需要办理建设用地使用权、林木及绿化设施所有权等权属和其他法定事项登记的，依照《中华人民共和国物权法》等有关法律法规的规定办理。
按明文援引核对办理
-/
def check_ff74d3ef57ae_25 : Rule :=
  ⟨"城市绿地需要办理建设用地使用权、林木及绿化设施所有权等权属和其他法定事项登记的，", "依照", "《中华人民共和国物权法》等有关法律法规的规定", "办理", .direct⟩
theorem rule_ff74d3ef57ae_25 (e : Evidence) :
    review check_ff74d3ef57ae_25 e = success check_ff74d3ef57ae_25.mode ↔
    e.scope check_ff74d3ef57ae_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff74d3ef57ae_25.authority = .yes ∧ e.version check_ff74d3ef57ae_25.authority = .yes ∧
    route check_ff74d3ef57ae_25 e = .yes ∧ e.performed check_ff74d3ef57ae_25.act = .yes ∧
    e.conformity check_ff74d3ef57ae_25.authority check_ff74d3ef57ae_25.act = .yes :=
  success_iff check_ff74d3ef57ae_25 e
example : tests check_ff74d3ef57ae_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十七条（节选）　因工程建设需要占用城市桥涵的，依照本条例第二十四条的规定办理审批手续。
按明文援引核对办理
-/
def check_d9814042bbfa_37 : Rule :=
  ⟨"因工程建设需要占用城市桥涵的，", "依照", "本条例第二十四条的规定", "办理审批手续", .direct⟩
theorem rule_d9814042bbfa_37 (e : Evidence) :
    review check_d9814042bbfa_37 e = success check_d9814042bbfa_37.mode ↔
    e.scope check_d9814042bbfa_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d9814042bbfa_37.authority = .yes ∧ e.version check_d9814042bbfa_37.authority = .yes ∧
    route check_d9814042bbfa_37 e = .yes ∧ e.performed check_d9814042bbfa_37.act = .yes ∧
    e.conformity check_d9814042bbfa_37.authority check_d9814042bbfa_37.act = .yes :=
  success_iff check_d9814042bbfa_37 e
example : tests check_d9814042bbfa_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第八条（节选）　单位主管档案工作的机构依照有关规定负责集中统一管理本单位的档案，指导文书部门和业务部门的文件材料的收集、立卷和归档，并对所属单位的档案工作实行监督和指导。
按明文援引核对办理
-/
def check_3cae32e0732e_8 : Rule :=
  ⟨"单位主管档案工作的机构", "依照", "有关规定", "负责集中统一管理本单位的档案，指导文书部门和业务部门的文件材料的收集、立卷和归档，并对所属单位的档案工作实行监督和指导", .direct⟩
theorem rule_3cae32e0732e_8 (e : Evidence) :
    review check_3cae32e0732e_8 e = success check_3cae32e0732e_8.mode ↔
    e.scope check_3cae32e0732e_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3cae32e0732e_8.authority = .yes ∧ e.version check_3cae32e0732e_8.authority = .yes ∧
    route check_3cae32e0732e_8 e = .yes ∧ e.performed check_3cae32e0732e_8.act = .yes ∧
    e.conformity check_3cae32e0732e_8.authority check_3cae32e0732e_8.act = .yes :=
  success_iff check_3cae32e0732e_8 e
example : tests check_3cae32e0732e_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第九条（节选）　举办者以国有资产出资的，应当按照国有资产管理的有关规定办理。
按明文援引核对办理
-/
def check_3ee3c60b51c1_9 : Rule :=
  ⟨"举办者以国有资产出资的，应当", "按照", "国有资产管理的有关规定", "办理", .direct⟩
theorem rule_3ee3c60b51c1_9 (e : Evidence) :
    review check_3ee3c60b51c1_9 e = success check_3ee3c60b51c1_9.mode ↔
    e.scope check_3ee3c60b51c1_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3ee3c60b51c1_9.authority = .yes ∧ e.version check_3ee3c60b51c1_9.authority = .yes ∧
    route check_3ee3c60b51c1_9 e = .yes ∧ e.performed check_3ee3c60b51c1_9.act = .yes ∧
    e.conformity check_3ee3c60b51c1_9.authority check_3ee3c60b51c1_9.act = .yes :=
  success_iff check_3ee3c60b51c1_9 e
example : tests check_3ee3c60b51c1_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十三条（节选）　民办学校出资人要求取得合理回报的，在扣除办学成本、预留发展基金、风险保证金以及按国家有关规定提取其他必需的费用后，可以从办学结余中取得合理回报，具体办法根据国务院有关规定执行。
按明文援引核对办理
-/
def check_3ee3c60b51c1_33 : Rule :=
  ⟨"民办学校出资人要求取得合理回报的，在扣除办学成本、预留发展基金、风险保证金以及按国家有关规定提取其他必需的费用后，可以从办学结余中取得合理回报，具体办法", "根据", "国务院有关规定", "执行", .direct⟩
theorem rule_3ee3c60b51c1_33 (e : Evidence) :
    review check_3ee3c60b51c1_33 e = success check_3ee3c60b51c1_33.mode ↔
    e.scope check_3ee3c60b51c1_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3ee3c60b51c1_33.authority = .yes ∧ e.version check_3ee3c60b51c1_33.authority = .yes ∧
    route check_3ee3c60b51c1_33 e = .yes ∧ e.performed check_3ee3c60b51c1_33.act = .yes ∧
    e.conformity check_3ee3c60b51c1_33.authority check_3ee3c60b51c1_33.act = .yes :=
  success_iff check_3ee3c60b51c1_33 e
example : tests check_3ee3c60b51c1_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第十六条（节选）　严重失信主体的认定标准，应当按照法律、行政法规或者国家有关规定执行，并在信用宁波网站公开。
按明文援引核对办理
-/
def check_ad1ef6f1b9bd_16 : Rule :=
  ⟨"严重失信主体的认定标准，应当", "按照", "法律、行政法规或者国家有关规定", "执行，并在信用宁波网站公开", .direct⟩
theorem rule_ad1ef6f1b9bd_16 (e : Evidence) :
    review check_ad1ef6f1b9bd_16 e = success check_ad1ef6f1b9bd_16.mode ↔
    e.scope check_ad1ef6f1b9bd_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ad1ef6f1b9bd_16.authority = .yes ∧ e.version check_ad1ef6f1b9bd_16.authority = .yes ∧
    route check_ad1ef6f1b9bd_16 e = .yes ∧ e.performed check_ad1ef6f1b9bd_16.act = .yes ∧
    e.conformity check_ad1ef6f1b9bd_16.authority check_ad1ef6f1b9bd_16.act = .yes :=
  success_iff check_ad1ef6f1b9bd_16 e
example : tests check_ad1ef6f1b9bd_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第九条（节选）　新区管委会行使相当于县级统计报送权限，按照统计调查制度的规定及时向慈溪市人民政府报送其组织实施统计调查取得的有关资料。
按明文援引核对办理
-/
def check_434b2668630b_9 : Rule :=
  ⟨"新区管委会行使相当于县级统计报送权限，", "按照", "统计调查制度的规定", "及时向慈溪市人民政府报送其组织实施统计调查取得的有关资料", .direct⟩
theorem rule_434b2668630b_9 (e : Evidence) :
    review check_434b2668630b_9 e = success check_434b2668630b_9.mode ↔
    e.scope check_434b2668630b_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_434b2668630b_9.authority = .yes ∧ e.version check_434b2668630b_9.authority = .yes ∧
    route check_434b2668630b_9 e = .yes ∧ e.performed check_434b2668630b_9.act = .yes ∧
    e.conformity check_434b2668630b_9.authority check_434b2668630b_9.act = .yes :=
  success_iff check_434b2668630b_9 e
example : tests check_434b2668630b_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
