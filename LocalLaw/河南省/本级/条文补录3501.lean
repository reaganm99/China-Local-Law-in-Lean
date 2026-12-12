import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第十八条（节选）　以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，必须经本单位负责人批准。
必经手续要求
-/
def check_8fdd60fcc0de_18 : Rule := ⟨"以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，", .duty, "本单位负责人批准", .approval, ""⟩
theorem rule_8fdd60fcc0de_18 (e : Evidence) :
    review check_8fdd60fcc0de_18 e = .satisfied ↔ completed check_8fdd60fcc0de_18 e :=
  completed_iff check_8fdd60fcc0de_18 e
example : tests check_8fdd60fcc0de_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十六条（节选）　农民专业合作社未经依法批准，不得从事或者变相从事资金互助、信用互助等金融活动，
未办手续禁止分支
-/
def check_7d6005b5c16f_26 : Rule := ⟨"农民专业合作社", .prohibition, "依法批准", .approval, "从事或者变相从事资金互助、信用互助等金融活动"⟩
theorem rule_7d6005b5c16f_26 (e : Evidence) :
    review check_7d6005b5c16f_26 e = .satisfied ↔ completed check_7d6005b5c16f_26 e :=
  completed_iff check_7d6005b5c16f_26 e
example : tests check_7d6005b5c16f_26 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十四条（节选）　属重大调整的，报批前须经同级人民代表大会或者其常务委员会审查同意。
必经手续要求
-/
def check_053fc9e6f8cb_14 : Rule := ⟨"属重大调整的，报批前", .duty, "同级人民代表大会或者其常务委员会审查同意", .examinationConsent, ""⟩
theorem rule_053fc9e6f8cb_14 (e : Evidence) :
    review check_053fc9e6f8cb_14 e = .satisfied ↔ completed check_053fc9e6f8cb_14 e :=
  completed_iff check_053fc9e6f8cb_14 e
example : tests check_053fc9e6f8cb_14 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十五条（节选）　设区的市地方性法规的解释，应当经该市人民代表大会常务委员会审议通过，
必经手续要求
-/
def check_8f72b9c1c125_85 : Rule := ⟨"设区的市地方性法规的解释，", .duty, "该市人民代表大会常务委员会审议通过", .deliberation, ""⟩
theorem rule_8f72b9c1c125_85 (e : Evidence) :
    review check_8f72b9c1c125_85 e = .satisfied ↔ completed check_8f72b9c1c125_85 e :=
  completed_iff check_8f72b9c1c125_85 e
example : tests check_8f72b9c1c125_85 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十一条（节选）　划拨土地使用权和地上建筑物、其他附着物所有权转让、出租、抵押的，必须经县级以上人民政府土地管理部门和房产管理部门批准；
必经手续要求
-/
def check_169e13b00238_41 : Rule := ⟨"划拨土地使用权和地上建筑物、其他附着物所有权转让、出租、抵押的，", .duty, "县级以上人民政府土地管理部门和房产管理部门批准", .approval, ""⟩
theorem rule_169e13b00238_41 (e : Evidence) :
    review check_169e13b00238_41 e = .satisfied ↔ completed check_169e13b00238_41 e :=
  completed_iff check_169e13b00238_41 e
example : tests check_169e13b00238_41 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十七条（节选）　在宗教活动场所内改建或者新建建筑物，应当经所在地县级以上人民政府宗教事务部门批准，
必经手续要求
-/
def check_8ac7202f8442_27 : Rule := ⟨"在宗教活动场所内改建或者新建建筑物，", .duty, "所在地县级以上人民政府宗教事务部门批准", .approval, ""⟩
theorem rule_8ac7202f8442_27 (e : Evidence) :
    review check_8ac7202f8442_27 e = .satisfied ↔ completed check_8ac7202f8442_27 e :=
  completed_iff check_8ac7202f8442_27 e
example : tests check_8ac7202f8442_27 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十六条（节选）　如遇特殊情况需要提前或者推迟选举的，须经选举委员会批准。
必经手续要求
-/
def check_e172c3ca7463_46 : Rule := ⟨"如遇特殊情况需要提前或者推迟选举的，", .duty, "选举委员会批准", .approval, ""⟩
theorem rule_e172c3ca7463_46 (e : Evidence) :
    review check_e172c3ca7463_46 e = .satisfied ↔ completed check_e172c3ca7463_46 e :=
  completed_iff check_e172c3ca7463_46 e
example : tests check_e172c3ca7463_46 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十七条（节选）　超出批准范围的，应在发出招标文件之前，报初步设计及概算审核部门审核，经审核同意后，方可进行招标。
事前手续条件分支
-/
def check_25a91bd07b24_27 : Rule := ⟨"超出批准范围的，应在发出招标文件之前，报初步设计及概算审核部门审核，", .prerequisite, "审核同意", .reviewConsent, "进行招标"⟩
theorem rule_25a91bd07b24_27 (e : Evidence) :
    review check_25a91bd07b24_27 e = .satisfied ↔ completed check_25a91bd07b24_27 e :=
  completed_iff check_25a91bd07b24_27 e
example : tests check_25a91bd07b24_27 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第十一条（节选）　任教服务期满要求调离教育教学岗位的，经县级以上人民政府教育行政部门批准后方可离岗。
事前手续条件分支
-/
def check_4b1068a9293d_11 : Rule := ⟨"任教服务期满要求调离教育教学岗位的，", .prerequisite, "县级以上人民政府教育行政部门批准", .approval, "离岗"⟩
theorem rule_4b1068a9293d_11 (e : Evidence) :
    review check_4b1068a9293d_11 e = .satisfied ↔ completed check_4b1068a9293d_11 e :=
  completed_iff check_4b1068a9293d_11 e
example : tests check_4b1068a9293d_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十三条（节选）　经批准开办的广播电台、电视台应当按照国家有关建设规定和广播电视技术标准进行建设，工程竣工经建设行政部门和广播电视行政部门验收合格后，方可投入使用。
事前手续条件分支
-/
def check_ea0cb3dc4372_13 : Rule := ⟨"经批准开办的广播电台、电视台应当按照国家有关建设规定和广播电视技术标准进行建设，工程竣工", .prerequisite, "建设行政部门和广播电视行政部门验收合格", .acceptance, "投入使用"⟩
theorem rule_ea0cb3dc4372_13 (e : Evidence) :
    review check_ea0cb3dc4372_13 e = .satisfied ↔ completed check_ea0cb3dc4372_13 e :=
  completed_iff check_ea0cb3dc4372_13 e
example : tests check_ea0cb3dc4372_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十五条（节选）　进口境外卫星电视节目解码器、解压器以及其他境外卫星电视广播地面接收设施的，须经国务院广播电视行政部门审查同意。
必经手续要求
-/
def check_ea0cb3dc4372_25 : Rule := ⟨"进口境外卫星电视节目解码器、解压器以及其他境外卫星电视广播地面接收设施的，", .duty, "国务院广播电视行政部门审查同意", .examinationConsent, ""⟩
theorem rule_ea0cb3dc4372_25 (e : Evidence) :
    review check_ea0cb3dc4372_25 e = .satisfied ↔ completed check_ea0cb3dc4372_25 e :=
  completed_iff check_ea0cb3dc4372_25 e
example : tests check_ea0cb3dc4372_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十三条（节选）　设立广播电视节目制作经营机构，须经省广播电视行政部门批准。
必经手续要求
-/
def check_ea0cb3dc4372_33 : Rule := ⟨"设立广播电视节目制作经营机构，", .duty, "省广播电视行政部门批准", .approval, ""⟩
theorem rule_ea0cb3dc4372_33 (e : Evidence) :
    review check_ea0cb3dc4372_33 e = .satisfied ↔ completed check_ea0cb3dc4372_33 e :=
  completed_iff check_ea0cb3dc4372_33 e
example : tests check_ea0cb3dc4372_33 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
