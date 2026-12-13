import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第二十九条（节选）　县级以上人民政府人力资源社会保障部门可以依托人力资源服务机构、培训机构等社会组织开展人力资源服务行业从业人员培训，人力资源服务机构、培训机构等社会组织可以按照规定申领培训补贴。
按明文援引核对办理
-/
def check_e3d8dc5376ba_29 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障部门可以依托人力资源服务机构、培训机构等社会组织开展人力资源服务行业从业人员培训，人力资源服务机构、培训机构等社会组织可以", "按照", "规定", "申领培训补贴", .direct⟩
theorem rule_e3d8dc5376ba_29 (e : Evidence) :
    review check_e3d8dc5376ba_29 e = success check_e3d8dc5376ba_29.mode ↔
    e.scope check_e3d8dc5376ba_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e3d8dc5376ba_29.authority = .yes ∧ e.version check_e3d8dc5376ba_29.authority = .yes ∧
    route check_e3d8dc5376ba_29 e = .yes ∧ e.performed check_e3d8dc5376ba_29.act = .yes ∧
    e.conformity check_e3d8dc5376ba_29.authority check_e3d8dc5376ba_29.act = .yes :=
  success_iff check_e3d8dc5376ba_29 e
example : tests check_e3d8dc5376ba_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第四十三条（节选）　加强科技成果转化激励，按照有关规定实施科研成果转化金融扶持和税收优惠，对科技成果转化有重要贡献的人员或者团队给予奖励报酬。
按明文援引核对办理
-/
def check_50c38a60dc92_43 : Rule :=
  ⟨"加强科技成果转化激励，", "按照", "有关规定", "实施科研成果转化金融扶持和税收优惠，对科技成果转化有重要贡献的人员或者团队给予奖励报酬", .direct⟩
theorem rule_50c38a60dc92_43 (e : Evidence) :
    review check_50c38a60dc92_43 e = success check_50c38a60dc92_43.mode ↔
    e.scope check_50c38a60dc92_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_50c38a60dc92_43.authority = .yes ∧ e.version check_50c38a60dc92_43.authority = .yes ∧
    route check_50c38a60dc92_43 e = .yes ∧ e.performed check_50c38a60dc92_43.act = .yes ∧
    e.conformity check_50c38a60dc92_43.authority check_50c38a60dc92_43.act = .yes :=
  success_iff check_50c38a60dc92_43 e
example : tests check_50c38a60dc92_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十七条（节选）　经主席团决定列入会议议程的议案，按照本规则的第二十八条、第二十九条、第三十条、第三十一条、第三十三条的规定处理。
按明文援引核对办理
-/
def check_d63fdf5fb53d_27 : Rule :=
  ⟨"经主席团决定列入会议议程的议案，", "按照", "本规则的第二十八条、第二十九条、第三十条、第三十一条、第三十三条的规定", "处理", .direct⟩
theorem rule_d63fdf5fb53d_27 (e : Evidence) :
    review check_d63fdf5fb53d_27 e = success check_d63fdf5fb53d_27.mode ↔
    e.scope check_d63fdf5fb53d_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d63fdf5fb53d_27.authority = .yes ∧ e.version check_d63fdf5fb53d_27.authority = .yes ∧
    route check_d63fdf5fb53d_27 e = .yes ∧ e.performed check_d63fdf5fb53d_27.act = .yes ∧
    e.conformity check_d63fdf5fb53d_27.authority check_d63fdf5fb53d_27.act = .yes :=
  success_iff check_d63fdf5fb53d_27 e
example : tests check_d63fdf5fb53d_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十二条（节选）　全省国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_d63fdf5fb53d_42 : Rule :=
  ⟨"全省国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_d63fdf5fb53d_42 (e : Evidence) :
    review check_d63fdf5fb53d_42 e = success check_d63fdf5fb53d_42.mode ↔
    e.scope check_d63fdf5fb53d_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d63fdf5fb53d_42.authority = .yes ∧ e.version check_d63fdf5fb53d_42.authority = .yes ∧
    route check_d63fdf5fb53d_42 e = .yes ∧ e.performed check_d63fdf5fb53d_42.act = .yes ∧
    e.conformity check_d63fdf5fb53d_42.authority check_d63fdf5fb53d_42.act = .yes :=
  success_iff check_d63fdf5fb53d_42 e
example : tests check_d63fdf5fb53d_42 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十二条（节选）　政府设立的研究开发机构、高等院校将科技成果转让、许可或者作价投资的，按照有关规定由单位自主决定是否进行资产评估。
按明文援引核对办理
-/
def check_4624ad00a18e_22 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校将科技成果转让、许可或者作价投资的，", "按照", "有关规定", "由单位自主决定是否进行资产评估", .direct⟩
theorem rule_4624ad00a18e_22 (e : Evidence) :
    review check_4624ad00a18e_22 e = success check_4624ad00a18e_22.mode ↔
    e.scope check_4624ad00a18e_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4624ad00a18e_22.authority = .yes ∧ e.version check_4624ad00a18e_22.authority = .yes ∧
    route check_4624ad00a18e_22 e = .yes ∧ e.performed check_4624ad00a18e_22.act = .yes ∧
    e.conformity check_4624ad00a18e_22.authority check_4624ad00a18e_22.act = .yes :=
  success_iff check_4624ad00a18e_22 e
example : tests check_4624ad00a18e_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第九条（节选）　编制公路规划应当经过专家论证，按照国家和省有关规定征求有关部门的意见，并向社会公众征求意见。
按明文援引核对办理
-/
def check_7a7bb120f123_9 : Rule :=
  ⟨"编制公路规划应当经过专家论证，", "按照", "国家和省有关规定", "征求有关部门的意见，并向社会公众征求意见", .direct⟩
theorem rule_7a7bb120f123_9 (e : Evidence) :
    review check_7a7bb120f123_9 e = success check_7a7bb120f123_9.mode ↔
    e.scope check_7a7bb120f123_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7a7bb120f123_9.authority = .yes ∧ e.version check_7a7bb120f123_9.authority = .yes ∧
    route check_7a7bb120f123_9 e = .yes ∧ e.performed check_7a7bb120f123_9.act = .yes ∧
    e.conformity check_7a7bb120f123_9.authority check_7a7bb120f123_9.act = .yes :=
  success_iff check_7a7bb120f123_9 e
example : tests check_7a7bb120f123_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十五条（节选）　非经营性公路养护由公路管理机构自行组织养护，也可以委托他人代为养护，其中大中修和改建工程养护应当按照交通运输主管部门有关规定进行招标。
按明文援引核对办理
-/
def check_7a7bb120f123_25 : Rule :=
  ⟨"非经营性公路养护由公路管理机构自行组织养护，也可以委托他人代为养护，其中大中修和改建工程养护应当", "按照", "交通运输主管部门有关规定", "进行招标", .direct⟩
theorem rule_7a7bb120f123_25 (e : Evidence) :
    review check_7a7bb120f123_25 e = success check_7a7bb120f123_25.mode ↔
    e.scope check_7a7bb120f123_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7a7bb120f123_25.authority = .yes ∧ e.version check_7a7bb120f123_25.authority = .yes ∧
    route check_7a7bb120f123_25 e = .yes ∧ e.performed check_7a7bb120f123_25.act = .yes ∧
    e.conformity check_7a7bb120f123_25.authority check_7a7bb120f123_25.act = .yes :=
  success_iff check_7a7bb120f123_25 e
example : tests check_7a7bb120f123_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第二十七条（节选）　申请办理种子生产经营许可证的，按照有关法律、法规和国家有关规定执行。
按明文援引核对办理
-/
def check_77ac511e913e_27 : Rule :=
  ⟨"申请办理种子生产经营许可证的，", "按照", "有关法律、法规和国家有关规定", "执行", .direct⟩
theorem rule_77ac511e913e_27 (e : Evidence) :
    review check_77ac511e913e_27 e = success check_77ac511e913e_27.mode ↔
    e.scope check_77ac511e913e_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_77ac511e913e_27.authority = .yes ∧ e.version check_77ac511e913e_27.authority = .yes ∧
    route check_77ac511e913e_27 e = .yes ∧ e.performed check_77ac511e913e_27.act = .yes ∧
    e.conformity check_77ac511e913e_27.authority check_77ac511e913e_27.act = .yes :=
  success_iff check_77ac511e913e_27 e
example : tests check_77ac511e913e_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第七条（节选）　发包方和承包方分别按照本条例的有关规定确定。
按明文援引核对办理
-/
def check_4d9ebb1a4ac5_7 : Rule :=
  ⟨"发包方和承包方分别", "按照", "本条例的有关规定", "确定", .direct⟩
theorem rule_4d9ebb1a4ac5_7 (e : Evidence) :
    review check_4d9ebb1a4ac5_7 e = success check_4d9ebb1a4ac5_7.mode ↔
    e.scope check_4d9ebb1a4ac5_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d9ebb1a4ac5_7.authority = .yes ∧ e.version check_4d9ebb1a4ac5_7.authority = .yes ∧
    route check_4d9ebb1a4ac5_7 e = .yes ∧ e.performed check_4d9ebb1a4ac5_7.act = .yes ∧
    e.conformity check_4d9ebb1a4ac5_7.authority check_4d9ebb1a4ac5_7.act = .yes :=
  success_iff check_4d9ebb1a4ac5_7 e
example : tests check_4d9ebb1a4ac5_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十条（节选）　集体经济组织因土地全部被征用等原因而解散，其成员转入其他非集体经济组织时，原有的集体经济组织的资产，按照《中华人民共和国土地管理法》等有关规定处理。
按明文援引核对办理
-/
def check_4837add5bd72_30 : Rule :=
  ⟨"集体经济组织因土地全部被征用等原因而解散，其成员转入其他非集体经济组织时，原有的集体经济组织的资产，", "按照", "《中华人民共和国土地管理法》等有关规定", "处理", .direct⟩
theorem rule_4837add5bd72_30 (e : Evidence) :
    review check_4837add5bd72_30 e = success check_4837add5bd72_30.mode ↔
    e.scope check_4837add5bd72_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4837add5bd72_30.authority = .yes ∧ e.version check_4837add5bd72_30.authority = .yes ∧
    route check_4837add5bd72_30 e = .yes ∧ e.performed check_4837add5bd72_30.act = .yes ∧
    e.conformity check_4837add5bd72_30.authority check_4837add5bd72_30.act = .yes :=
  success_iff check_4837add5bd72_30 e
example : tests check_4837add5bd72_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十八条（节选）　成片开发方案经依法批准后，方可按照法律、行政法规和本条例规定申请征收土地。
按明文援引核对办理
-/
def check_818527fe48c0_28 : Rule :=
  ⟨"成片开发方案经依法批准后，方可", "按照", "法律、行政法规和本条例规定", "申请征收土地", .direct⟩
theorem rule_818527fe48c0_28 (e : Evidence) :
    review check_818527fe48c0_28 e = success check_818527fe48c0_28.mode ↔
    e.scope check_818527fe48c0_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_818527fe48c0_28.authority = .yes ∧ e.version check_818527fe48c0_28.authority = .yes ∧
    route check_818527fe48c0_28 e = .yes ∧ e.performed check_818527fe48c0_28.act = .yes ∧
    e.conformity check_818527fe48c0_28.authority check_818527fe48c0_28.act = .yes :=
  success_iff check_818527fe48c0_28 e
example : tests check_818527fe48c0_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第三十条（节选）　热生产企业、热经营企业、用户对热量表的计量结果发生争议时，依照有关规定由质量技术监督部门裁定。
按明文援引核对办理
-/
def check_1e8b5130c80e_30 : Rule :=
  ⟨"热生产企业、热经营企业、用户对热量表的计量结果发生争议时，", "依照", "有关规定", "由质量技术监督部门裁定", .direct⟩
theorem rule_1e8b5130c80e_30 (e : Evidence) :
    review check_1e8b5130c80e_30 e = success check_1e8b5130c80e_30.mode ↔
    e.scope check_1e8b5130c80e_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1e8b5130c80e_30.authority = .yes ∧ e.version check_1e8b5130c80e_30.authority = .yes ∧
    route check_1e8b5130c80e_30 e = .yes ∧ e.performed check_1e8b5130c80e_30.act = .yes ∧
    e.conformity check_1e8b5130c80e_30.authority check_1e8b5130c80e_30.act = .yes :=
  success_iff check_1e8b5130c80e_30 e
example : tests check_1e8b5130c80e_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十条（节选）　公共数据存在错误、遗漏等情形的，或者存在侵犯个人信息、商业秘密等情形的，被采集人可以向数据采集、产生单位或者通过省公共数据平台提出异议，数据采集、产生单位或省公共数据平台应当按照规定进行更正、补充或者删除。
按明文援引核对办理
-/
def check_d64efb7df639_30 : Rule :=
  ⟨"公共数据存在错误、遗漏等情形的，或者存在侵犯个人信息、商业秘密等情形的，被采集人可以向数据采集、产生单位或者通过省公共数据平台提出异议，数据采集、产生单位或省公共数据平台应当", "按照", "规定", "进行更正、补充或者删除", .direct⟩
theorem rule_d64efb7df639_30 (e : Evidence) :
    review check_d64efb7df639_30 e = success check_d64efb7df639_30.mode ↔
    e.scope check_d64efb7df639_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d64efb7df639_30.authority = .yes ∧ e.version check_d64efb7df639_30.authority = .yes ∧
    route check_d64efb7df639_30 e = .yes ∧ e.performed check_d64efb7df639_30.act = .yes ∧
    e.conformity check_d64efb7df639_30.authority check_d64efb7df639_30.act = .yes :=
  success_iff check_d64efb7df639_30 e
example : tests check_d64efb7df639_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第十五条（节选）　学前教育机构缴纳水、电、燃气等公用事业费用，按照本省中小学缴纳公用事业费用的有关规定执行。
按明文援引核对办理
-/
def check_fa9cb7ce2361_15 : Rule :=
  ⟨"学前教育机构缴纳水、电、燃气等公用事业费用，", "按照", "本省中小学缴纳公用事业费用的有关规定", "执行", .direct⟩
theorem rule_fa9cb7ce2361_15 (e : Evidence) :
    review check_fa9cb7ce2361_15 e = success check_fa9cb7ce2361_15.mode ↔
    e.scope check_fa9cb7ce2361_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fa9cb7ce2361_15.authority = .yes ∧ e.version check_fa9cb7ce2361_15.authority = .yes ∧
    route check_fa9cb7ce2361_15 e = .yes ∧ e.performed check_fa9cb7ce2361_15.act = .yes ∧
    e.conformity check_fa9cb7ce2361_15.authority check_fa9cb7ce2361_15.act = .yes :=
  success_iff check_fa9cb7ce2361_15 e
example : tests check_fa9cb7ce2361_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十六条（节选）　在本级人民代表大会闭会期间，县级以上地方各级人民代表大会代表向本级人民代表大会常务委员会提出对各方面工作的建议、批评和意见，乡、镇人民代表大会代表向本级人民代表大会提出对各方面工作的建议、批评和意见，按照本办法第十九条规定办理。
按明文援引核对办理
-/
def check_1ff4c66268bc_36 : Rule :=
  ⟨"在本级人民代表大会闭会期间，县级以上地方各级人民代表大会代表向本级人民代表大会常务委员会提出对各方面工作的建议、批评和意见，乡、镇人民代表大会代表向本级人民代表大会提出对各方面工作的建议、批评和意见，", "按照", "本办法第十九条规定", "办理", .direct⟩
theorem rule_1ff4c66268bc_36 (e : Evidence) :
    review check_1ff4c66268bc_36 e = success check_1ff4c66268bc_36.mode ↔
    e.scope check_1ff4c66268bc_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1ff4c66268bc_36.authority = .yes ∧ e.version check_1ff4c66268bc_36.authority = .yes ∧
    route check_1ff4c66268bc_36 e = .yes ∧ e.performed check_1ff4c66268bc_36.act = .yes ∧
    e.conformity check_1ff4c66268bc_36.authority check_1ff4c66268bc_36.act = .yes :=
  success_iff check_1ff4c66268bc_36 e
example : tests check_1ff4c66268bc_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十六条（节选）　在新区建设和旧区改造中，要把居民委员会的办公用房纳入建设规划，并按照居住区公共设施配套建设的有关规定进行建设。
按明文援引核对办理
-/
def check_7c539404dc9a_26 : Rule :=
  ⟨"在新区建设和旧区改造中，要把居民委员会的办公用房纳入建设规划，并", "按照", "居住区公共设施配套建设的有关规定", "进行建设", .direct⟩
theorem rule_7c539404dc9a_26 (e : Evidence) :
    review check_7c539404dc9a_26 e = success check_7c539404dc9a_26.mode ↔
    e.scope check_7c539404dc9a_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7c539404dc9a_26.authority = .yes ∧ e.version check_7c539404dc9a_26.authority = .yes ∧
    route check_7c539404dc9a_26 e = .yes ∧ e.performed check_7c539404dc9a_26.act = .yes ∧
    e.conformity check_7c539404dc9a_26.authority check_7c539404dc9a_26.act = .yes :=
  success_iff check_7c539404dc9a_26 e
example : tests check_7c539404dc9a_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第二十一条（节选）　非国有水工程可以参照本条前款规定，由县级人民政府确定管理和保护范围。
按参照援引核对办理
-/
def check_417957edae3a_21 : Rule :=
  ⟨"非国有水工程可以", "参照", "本条前款规定", "由县级人民政府确定管理和保护范围", .analogous⟩
theorem rule_417957edae3a_21 (e : Evidence) :
    review check_417957edae3a_21 e = success check_417957edae3a_21.mode ↔
    e.scope check_417957edae3a_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_417957edae3a_21.authority = .yes ∧ e.version check_417957edae3a_21.authority = .yes ∧
    route check_417957edae3a_21 e = .yes ∧ e.performed check_417957edae3a_21.act = .yes ∧
    e.conformity check_417957edae3a_21.authority check_417957edae3a_21.act = .yes :=
  success_iff check_417957edae3a_21 e
example : tests check_417957edae3a_21 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十三条（节选）　村民选举委员会对提出竞职申请的村民参照本办法第二十条规定进行资格审查，审查合格的村民名单在正式选举日的三日前张榜公布。
按参照援引核对办理
-/
def check_7844bf58a150_23 : Rule :=
  ⟨"村民选举委员会对提出竞职申请的村民", "参照", "本办法第二十条规定", "进行资格审查，审查合格的村民名单在正式选举日的三日前张榜公布", .analogous⟩
theorem rule_7844bf58a150_23 (e : Evidence) :
    review check_7844bf58a150_23 e = success check_7844bf58a150_23.mode ↔
    e.scope check_7844bf58a150_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7844bf58a150_23.authority = .yes ∧ e.version check_7844bf58a150_23.authority = .yes ∧
    route check_7844bf58a150_23 e = .yes ∧ e.performed check_7844bf58a150_23.act = .yes ∧
    e.conformity check_7844bf58a150_23.authority check_7844bf58a150_23.act = .yes :=
  success_iff check_7844bf58a150_23 e
example : tests check_7844bf58a150_23 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第十八条（节选）　各单位必须按照国家有关规定为女职工哺乳提供条件。
按明文援引核对办理
-/
def check_ef929c25537b_18 : Rule :=
  ⟨"各单位必须", "按照", "国家有关规定", "为女职工哺乳提供条件", .direct⟩
theorem rule_ef929c25537b_18 (e : Evidence) :
    review check_ef929c25537b_18 e = success check_ef929c25537b_18.mode ↔
    e.scope check_ef929c25537b_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ef929c25537b_18.authority = .yes ∧ e.version check_ef929c25537b_18.authority = .yes ∧
    route check_ef929c25537b_18 e = .yes ∧ e.performed check_ef929c25537b_18.act = .yes ∧
    e.conformity check_ef929c25537b_18.authority check_ef929c25537b_18.act = .yes :=
  success_iff check_ef929c25537b_18 e
example : tests check_ef929c25537b_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第五十五条（节选）　清真用畜禽的屠宰管理，依照本条例和《吉林省清真食品管理条例》等相关法律、法规规定执行。
按明文援引核对办理
-/
def check_4345d502c9a6_55 : Rule :=
  ⟨"清真用畜禽的屠宰管理，", "依照", "本条例和《吉林省清真食品管理条例》等相关法律、法规规定", "执行", .direct⟩
theorem rule_4345d502c9a6_55 (e : Evidence) :
    review check_4345d502c9a6_55 e = success check_4345d502c9a6_55.mode ↔
    e.scope check_4345d502c9a6_55.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4345d502c9a6_55.authority = .yes ∧ e.version check_4345d502c9a6_55.authority = .yes ∧
    route check_4345d502c9a6_55 e = .yes ∧ e.performed check_4345d502c9a6_55.act = .yes ∧
    e.conformity check_4345d502c9a6_55.authority check_4345d502c9a6_55.act = .yes :=
  success_iff check_4345d502c9a6_55 e
example : tests check_4345d502c9a6_55 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第五十条（节选）　粮食进出口的管理，依照有关法律、行政法规的规定执行。
按明文援引核对办理
-/
def check_48e77c1b2f4f_50 : Rule :=
  ⟨"粮食进出口的管理，", "依照", "有关法律、行政法规的规定", "执行", .direct⟩
theorem rule_48e77c1b2f4f_50 (e : Evidence) :
    review check_48e77c1b2f4f_50 e = success check_48e77c1b2f4f_50.mode ↔
    e.scope check_48e77c1b2f4f_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_48e77c1b2f4f_50.authority = .yes ∧ e.version check_48e77c1b2f4f_50.authority = .yes ∧
    route check_48e77c1b2f4f_50 e = .yes ∧ e.performed check_48e77c1b2f4f_50.act = .yes ∧
    e.conformity check_48e77c1b2f4f_50.authority check_48e77c1b2f4f_50.act = .yes :=
  success_iff check_48e77c1b2f4f_50 e
example : tests check_48e77c1b2f4f_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第二十条（节选）　在校企合作中取得的教育教学成果，可以视同相应的技术或者科研成果，按照规定予以奖励。
按明文援引核对办理
-/
def check_0cf2fb8e93ea_20 : Rule :=
  ⟨"在校企合作中取得的教育教学成果，可以视同相应的技术或者科研成果，", "按照", "规定", "予以奖励", .direct⟩
theorem rule_0cf2fb8e93ea_20 (e : Evidence) :
    review check_0cf2fb8e93ea_20 e = success check_0cf2fb8e93ea_20.mode ↔
    e.scope check_0cf2fb8e93ea_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0cf2fb8e93ea_20.authority = .yes ∧ e.version check_0cf2fb8e93ea_20.authority = .yes ∧
    route check_0cf2fb8e93ea_20 e = .yes ∧ e.performed check_0cf2fb8e93ea_20.act = .yes ∧
    e.conformity check_0cf2fb8e93ea_20.authority check_0cf2fb8e93ea_20.act = .yes :=
  success_iff check_0cf2fb8e93ea_20 e
example : tests check_0cf2fb8e93ea_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第三十五条（节选）　规范性文件的具体审查工作，按照规范性文件备案审查的有关规定办理。
按明文援引核对办理
-/
def check_f7e7571aa064_35 : Rule :=
  ⟨"规范性文件的具体审查工作，", "按照", "规范性文件备案审查的有关规定", "办理", .direct⟩
theorem rule_f7e7571aa064_35 (e : Evidence) :
    review check_f7e7571aa064_35 e = success check_f7e7571aa064_35.mode ↔
    e.scope check_f7e7571aa064_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f7e7571aa064_35.authority = .yes ∧ e.version check_f7e7571aa064_35.authority = .yes ∧
    route check_f7e7571aa064_35 e = .yes ∧ e.performed check_f7e7571aa064_35.act = .yes ∧
    e.conformity check_f7e7571aa064_35.authority check_f7e7571aa064_35.act = .yes :=
  success_iff check_f7e7571aa064_35 e
example : tests check_f7e7571aa064_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第三十四条（节选）　对设立在本行政区域内实行垂直管理的行政执法部门的行政执法监督，依照法律、法规和有关规定执行。
按明文援引核对办理
-/
def check_bf93147cfd79_34 : Rule :=
  ⟨"对设立在本行政区域内实行垂直管理的行政执法部门的行政执法监督，", "依照", "法律、法规和有关规定", "执行", .direct⟩
theorem rule_bf93147cfd79_34 (e : Evidence) :
    review check_bf93147cfd79_34 e = success check_bf93147cfd79_34.mode ↔
    e.scope check_bf93147cfd79_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bf93147cfd79_34.authority = .yes ∧ e.version check_bf93147cfd79_34.authority = .yes ∧
    route check_bf93147cfd79_34 e = .yes ∧ e.performed check_bf93147cfd79_34.act = .yes ∧
    e.conformity check_bf93147cfd79_34.authority check_bf93147cfd79_34.act = .yes :=
  success_iff check_bf93147cfd79_34 e
example : tests check_bf93147cfd79_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十六条（节选）　地震安全性评价报告除按照规定由国务院地震工作主管部门审定的以外，由省地震工作主管部门负责审定，并确定抗震设防要求。
按明文援引核对办理
-/
def check_2d817a16367d_26 : Rule :=
  ⟨"地震安全性评价报告除", "按照", "规定", "由国务院地震工作主管部门审定的以外，由省地震工作主管部门负责审定，并确定抗震设防要求", .direct⟩
theorem rule_2d817a16367d_26 (e : Evidence) :
    review check_2d817a16367d_26 e = success check_2d817a16367d_26.mode ↔
    e.scope check_2d817a16367d_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2d817a16367d_26.authority = .yes ∧ e.version check_2d817a16367d_26.authority = .yes ∧
    route check_2d817a16367d_26 e = .yes ∧ e.performed check_2d817a16367d_26.act = .yes ∧
    e.conformity check_2d817a16367d_26.authority check_2d817a16367d_26.act = .yes :=
  success_iff check_2d817a16367d_26 e
example : tests check_2d817a16367d_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第八条（节选）　珲春边境经济合作区管理机构依照有关规定行使职权。
按明文援引核对办理
-/
def check_5f28983519d0_8 : Rule :=
  ⟨"珲春边境经济合作区管理机构", "依照", "有关规定", "行使职权", .direct⟩
theorem rule_5f28983519d0_8 (e : Evidence) :
    review check_5f28983519d0_8 e = success check_5f28983519d0_8.mode ↔
    e.scope check_5f28983519d0_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5f28983519d0_8.authority = .yes ∧ e.version check_5f28983519d0_8.authority = .yes ∧
    route check_5f28983519d0_8 e = .yes ∧ e.performed check_5f28983519d0_8.act = .yes ∧
    e.conformity check_5f28983519d0_8.authority check_5f28983519d0_8.act = .yes :=
  success_iff check_5f28983519d0_8 e
example : tests check_5f28983519d0_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
