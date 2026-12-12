import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十一条（节选）　公路建设项目的立项和工程可行性研究，根据项目性质、投资规模和有关规定，由地方各级人民政府发展改革部门依职权批准。
明示承办与办理环节
-/
def check_2767d51d3de0_11 : Rule :=
  ⟨"公路建设项目的立项和工程可行性研究，根据项目性质、投资规模和有关规定，", false, .department, "地方各级人民政府发展改革部门", .approval, "依职权批准"⟩
theorem rule_2767d51d3de0_11 (e : Evidence) :
    review check_2767d51d3de0_11 e = .matched ↔ confirmed check_2767d51d3de0_11 e :=
  matched_iff check_2767d51d3de0_11 e
example : tests check_2767d51d3de0_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第二十六条（节选）　依法应当实行家庭承包的耕地、林地、草地以外的其他农村土地，可以由本农村集体经济组织直接组织经营，
可选承办与办理环节
-/
def check_80fe59cdfa5f_26 : Rule :=
  ⟨"依法应当实行家庭承包的耕地、林地、草地以外的其他农村土地，可以", true, .organization, "本农村集体经济组织", .operation, "直接组织经营"⟩
theorem rule_80fe59cdfa5f_26 (e : Evidence) :
    review check_80fe59cdfa5f_26 e = .matched ↔ confirmed check_80fe59cdfa5f_26 e :=
  matched_iff check_80fe59cdfa5f_26 e
example : tests check_80fe59cdfa5f_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十三条（节选）　质询案由常务委员会有关工作机构负责接收，
明示承办与办理环节
-/
def check_c8f68368cb0a_73 : Rule :=
  ⟨"质询案", false, .agency, "常务委员会有关工作机构", .operation, "负责接收"⟩
theorem rule_c8f68368cb0a_73 (e : Evidence) :
    review check_c8f68368cb0a_73 e = .matched ↔ confirmed check_c8f68368cb0a_73 e :=
  matched_iff check_c8f68368cb0a_73 e
example : tests check_c8f68368cb0a_73 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四十三条（节选）　用人单位工会委员会的专职工作人员的工资、奖励、补贴，由所在单位支付。
明示承办与办理环节
-/
def check_77dc3832dd4d_43 : Rule :=
  ⟨"用人单位工会委员会的专职工作人员的工资、奖励、补贴，", false, .unit, "所在单位", .response, "支付"⟩
theorem rule_77dc3832dd4d_43 (e : Evidence) :
    review check_77dc3832dd4d_43 e = .matched ↔ confirmed check_77dc3832dd4d_43 e :=
  matched_iff check_77dc3832dd4d_43 e
example : tests check_77dc3832dd4d_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十八条（节选）　由政府批准兴建的微利房的销售、租赁应对教师实行优先优惠。
明示承办与办理环节
-/
def check_76e25cb8a3bc_28 : Rule :=
  ⟨"", false, .government, "政府", .approval, "批准兴建的微利房的销售、租赁应对教师实行优先优惠"⟩
theorem rule_76e25cb8a3bc_28 (e : Evidence) :
    review check_76e25cb8a3bc_28 e = .matched ↔ confirmed check_76e25cb8a3bc_28 e :=
  matched_iff check_76e25cb8a3bc_28 e
example : tests check_76e25cb8a3bc_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十一条（节选）　在四川省行政区域内进行考古发掘工作，必须由考古发掘单位提出书面申请，
明示承办与办理环节
-/
def check_3c5f79f45f1b_21 : Rule :=
  ⟨"在四川省行政区域内进行考古发掘工作，必须", false, .unit, "考古发掘单位", .drafting, "提出书面申请"⟩
theorem rule_3c5f79f45f1b_21 (e : Evidence) :
    review check_3c5f79f45f1b_21 e = .matched ↔ confirmed check_3c5f79f45f1b_21 e :=
  matched_iff check_3c5f79f45f1b_21 e
example : tests check_3c5f79f45f1b_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十条（节选）　因实施城市规划或重点工程建设，经批准迁移气象台站或气象设施的，迁建费用由建设单位承担。
明示承办与办理环节
-/
def check_d23a15aa40df_10 : Rule :=
  ⟨"因实施城市规划或重点工程建设，经批准迁移气象台站或气象设施的，迁建费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_d23a15aa40df_10 (e : Evidence) :
    review check_d23a15aa40df_10 e = .matched ↔ confirmed check_d23a15aa40df_10 e :=
  matched_iff check_d23a15aa40df_10 e
example : tests check_d23a15aa40df_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十八条（节选）　在批准迁移的气象台站和气象设施投入使用前擅自拆迁建设影响气象工作的，由有关气象主管机构责令改正，
明示承办与办理环节
-/
def check_d23a15aa40df_28 : Rule :=
  ⟨"在批准迁移的气象台站和气象设施投入使用前擅自拆迁建设影响气象工作的，", false, .agency, "有关气象主管机构", .order, "责令改正"⟩
theorem rule_d23a15aa40df_28 (e : Evidence) :
    review check_d23a15aa40df_28 e = .matched ↔ confirmed check_d23a15aa40df_28 e :=
  matched_iff check_d23a15aa40df_28 e
example : tests check_d23a15aa40df_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十四条（节选）　水土流失危害事实的鉴定，应当由具有水土保持监测资质的机构承担。
明示承办与办理环节
-/
def check_6442fbee8fb4_34 : Rule :=
  ⟨"水土流失危害事实的鉴定，应当", false, .agency, "具有水土保持监测资质的机构", .operation, "承担"⟩
theorem rule_6442fbee8fb4_34 (e : Evidence) :
    review check_6442fbee8fb4_34 e = .matched ↔ confirmed check_6442fbee8fb4_34 e :=
  matched_iff check_6442fbee8fb4_34 e
example : tests check_6442fbee8fb4_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第九条（节选）　省管的其他江河、湖泊流域水资源综合规划，由省水行政主管部门组织有关市、州水行政主管部门和有关部门编制，
明示承办与办理环节
-/
def check_86573cdf3649_9 : Rule :=
  ⟨"省管的其他江河、湖泊流域水资源综合规划，", false, .department, "省水行政主管部门", .operation, "组织有关市、州水行政主管部门和有关部门编制"⟩
theorem rule_86573cdf3649_9 (e : Evidence) :
    review check_86573cdf3649_9 e = .matched ↔ confirmed check_86573cdf3649_9 e :=
  matched_iff check_86573cdf3649_9 e
example : tests check_86573cdf3649_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第三十九条（节选）　违反本实施办法第二十五条第二款和第二十七条第二款规定未办理备案的，由县级人民政府野生动物保护主管部门责令限期改正；
明示承办与办理环节
-/
def check_03e2e02345c9_39 : Rule :=
  ⟨"违反本实施办法第二十五条第二款和第二十七条第二款规定未办理备案的，", false, .department, "县级人民政府野生动物保护主管部门", .order, "责令限期改正"⟩
theorem rule_03e2e02345c9_39 (e : Evidence) :
    review check_03e2e02345c9_39 e = .matched ↔ confirmed check_03e2e02345c9_39 e :=
  matched_iff check_03e2e02345c9_39 e
example : tests check_03e2e02345c9_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第十七条（节选）　铁路、公路、河流、水渠两侧以及城镇、村庄、厂矿、水库周围的沙化土地，由县级以上地方人民政府划定责任区域，
明示承办与办理环节
-/
def check_5b0557a60770_17 : Rule :=
  ⟨"铁路、公路、河流、水渠两侧以及城镇、村庄、厂矿、水库周围的沙化土地，", false, .government, "县级以上地方人民政府", .decision, "划定责任区域"⟩
theorem rule_5b0557a60770_17 (e : Evidence) :
    review check_5b0557a60770_17 e = .matched ↔ confirmed check_5b0557a60770_17 e :=
  matched_iff check_5b0557a60770_17 e
example : tests check_5b0557a60770_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十六条（节选）　企业、事业单位违反本条例第八条规定的，由县级以上地方人民政府人事行政部门责令限期改正；
明示承办与办理环节
-/
def check_0330694142d5_16 : Rule :=
  ⟨"企业、事业单位违反本条例第八条规定的，", false, .department, "县级以上地方人民政府人事行政部门", .order, "责令限期改正"⟩
theorem rule_0330694142d5_16 (e : Evidence) :
    review check_0330694142d5_16 e = .matched ↔ confirmed check_0330694142d5_16 e :=
  matched_iff check_0330694142d5_16 e
example : tests check_0330694142d5_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十条（节选）　世界遗产申报由所在地市（州）人民政府提出申请。
明示承办与办理环节
-/
def check_bd567fc22f64_10 : Rule :=
  ⟨"世界遗产申报", false, .government, "所在地市（州）人民政府", .drafting, "提出申请"⟩
theorem rule_bd567fc22f64_10 (e : Evidence) :
    review check_bd567fc22f64_10 e = .matched ↔ confirmed check_bd567fc22f64_10 e :=
  matched_iff check_bd567fc22f64_10 e
example : tests check_bd567fc22f64_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十一条（节选）　申报列入《世界遗产预备名录》的项目，由所在地市（州）人民政府组织完成世界遗产价值调查，
明示承办与办理环节
-/
def check_bd567fc22f64_11 : Rule :=
  ⟨"申报列入《世界遗产预备名录》的项目，", false, .government, "所在地市（州）人民政府", .operation, "组织完成世界遗产价值调查"⟩
theorem rule_bd567fc22f64_11 (e : Evidence) :
    review check_bd567fc22f64_11 e = .matched ↔ confirmed check_bd567fc22f64_11 e :=
  matched_iff check_bd567fc22f64_11 e
example : tests check_bd567fc22f64_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十三条（节选）　省人民代表大会通过的地方性法规，由主席团发布公告予以公布。
明示承办与办理环节
-/
def check_1760ab9b4aa8_33 : Rule :=
  ⟨"省人民代表大会通过的地方性法规，", false, .presidium, "主席团", .publication, "发布公告予以公布"⟩
theorem rule_1760ab9b4aa8_33 (e : Evidence) :
    review check_1760ab9b4aa8_33 e = .matched ↔ confirmed check_1760ab9b4aa8_33 e :=
  matched_iff check_1760ab9b4aa8_33 e
example : tests check_1760ab9b4aa8_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_9e9f764b8b56_4 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_9e9f764b8b56_4 (e : Evidence) :
    review check_9e9f764b8b56_4 e = .matched ↔ confirmed check_9e9f764b8b56_4 e :=
  matched_iff check_9e9f764b8b56_4 e
example : tests check_9e9f764b8b56_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十七条（节选）　选举结果，由会议主持人当场宣布，
明示承办与办理环节
-/
def check_9e9f764b8b56_47 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_9e9f764b8b56_47 (e : Evidence) :
    review check_9e9f764b8b56_47 e = .matched ↔ confirmed check_9e9f764b8b56_47 e :=
  matched_iff check_9e9f764b8b56_47 e
example : tests check_9e9f764b8b56_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十八条（节选）　省人民代表大会会议举行选举的具体办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_9e9f764b8b56_48 : Rule :=
  ⟨"省人民代表大会会议举行选举的具体办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_9e9f764b8b56_48 (e : Evidence) :
    review check_9e9f764b8b56_48 e = .matched ↔ confirmed check_9e9f764b8b56_48 e :=
  matched_iff check_9e9f764b8b56_48 e
example : tests check_9e9f764b8b56_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十一条（节选）　省人民代表大会常务委员会组成人员和专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_9e9f764b8b56_51 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员和专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_9e9f764b8b56_51 (e : Evidence) :
    review check_9e9f764b8b56_51 e = .matched ↔ confirmed check_9e9f764b8b56_51 e :=
  matched_iff check_9e9f764b8b56_51 e
example : tests check_9e9f764b8b56_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十八条（节选）　质询案以书面答复的，受质询机关负责人应当签署，由主席团决定印发会议或者提质询案的代表团、代表。
明示承办与办理环节
-/
def check_9e9f764b8b56_58 : Rule :=
  ⟨"质询案以书面答复的，受质询机关负责人应当签署，", false, .presidium, "主席团", .decision, "决定印发会议或者提质询案的代表团、代表"⟩
theorem rule_9e9f764b8b56_58 (e : Evidence) :
    review check_9e9f764b8b56_58 e = .matched ↔ confirmed check_9e9f764b8b56_58 e :=
  matched_iff check_9e9f764b8b56_58 e
example : tests check_9e9f764b8b56_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十五条（节选）　违反本条例规定，挪用、克扣、截留各级财政用于支持企业技术创新专项经费的，由财政部门责令限期归还，
明示承办与办理环节
-/
def check_6672fb9fa0a5_25 : Rule :=
  ⟨"违反本条例规定，挪用、克扣、截留各级财政用于支持企业技术创新专项经费的，", false, .department, "财政部门", .order, "责令限期归还"⟩
theorem rule_6672fb9fa0a5_25 (e : Evidence) :
    review check_6672fb9fa0a5_25 e = .matched ↔ confirmed check_6672fb9fa0a5_25 e :=
  matched_iff check_6672fb9fa0a5_25 e
example : tests check_6672fb9fa0a5_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十四条（节选）　所有权人不明或者权属不清的，由乡（镇）人民政府负责传统建筑的维护修缮和保护。
明示承办与办理环节
-/
def check_2faf9ab3acd2_24 : Rule :=
  ⟨"所有权人不明或者权属不清的，", false, .government, "乡（镇）人民政府", .operation, "负责传统建筑的维护修缮和保护"⟩
theorem rule_2faf9ab3acd2_24 (e : Evidence) :
    review check_2faf9ab3acd2_24 e = .matched ↔ confirmed check_2faf9ab3acd2_24 e :=
  matched_iff check_2faf9ab3acd2_24 e
example : tests check_2faf9ab3acd2_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第七十二条（节选）　违反本条例规定，利用本省财政资金设立的科技项目的承担者未按照规定提交科技报告、将科技成果和相关知识产权实时信息汇交到科技成果信息系统的，由主管部门责令改正；
明示承办与办理环节
-/
def check_f0cd6d75015f_72 : Rule :=
  ⟨"违反本条例规定，利用本省财政资金设立的科技项目的承担者未按照规定提交科技报告、将科技成果和相关知识产权实时信息汇交到科技成果信息系统的，", false, .department, "主管部门", .order, "责令改正"⟩
theorem rule_f0cd6d75015f_72 (e : Evidence) :
    review check_f0cd6d75015f_72 e = .matched ↔ confirmed check_f0cd6d75015f_72 e :=
  matched_iff check_f0cd6d75015f_72 e
example : tests check_f0cd6d75015f_72 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二十二条（节选）　违反本条例第十四条、第十五条规定的，由有关行政管理部门依法处理。
明示承办与办理环节
-/
def check_1c5f20a953df_22 : Rule :=
  ⟨"违反本条例第十四条、第十五条规定的，", false, .department, "有关行政管理部门", .response, "依法处理"⟩
theorem rule_1c5f20a953df_22 (e : Evidence) :
    review check_1c5f20a953df_22 e = .matched ↔ confirmed check_1c5f20a953df_22 e :=
  matched_iff check_1c5f20a953df_22 e
example : tests check_1c5f20a953df_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二十九条（节选）　本条例具体应用中的问题，由省人民政府民政部门负责解释。
明示承办与办理环节
-/
def check_1c5f20a953df_29 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "省人民政府民政部门", .response, "负责解释"⟩
theorem rule_1c5f20a953df_29 (e : Evidence) :
    review check_1c5f20a953df_29 e = .matched ↔ confirmed check_1c5f20a953df_29 e :=
  matched_iff check_1c5f20a953df_29 e
example : tests check_1c5f20a953df_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第二十七条（节选）　本条例应用中的具体问题，由省卫生行政部门负责解释。
明示承办与办理环节
-/
def check_ca6aba71fa52_27 : Rule :=
  ⟨"本条例应用中的具体问题，", false, .department, "省卫生行政部门", .response, "负责解释"⟩
theorem rule_ca6aba71fa52_27 (e : Evidence) :
    review check_ca6aba71fa52_27 e = .matched ↔ confirmed check_ca6aba71fa52_27 e :=
  matched_iff check_ca6aba71fa52_27 e
example : tests check_ca6aba71fa52_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十四条（节选）　农村公路社会化监理应当由具备相应资质的监理单位实施。
明示承办与办理环节
-/
def check_a98e25c936a4_24 : Rule :=
  ⟨"农村公路社会化监理应当", false, .unit, "具备相应资质的监理单位", .operation, "实施"⟩
theorem rule_a98e25c936a4_24 (e : Evidence) :
    review check_a98e25c936a4_24 e = .matched ↔ confirmed check_a98e25c936a4_24 e :=
  matched_iff check_a98e25c936a4_24 e
example : tests check_a98e25c936a4_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五十九条（节选）　违反本条例第四十一条规定，弄虚作假、骗取农村扶贫开发项目和资金的，由县级以上地方人民政府取消其扶贫开发项目；
明示承办与办理环节
-/
def check_e3cbfb10407a_59 : Rule :=
  ⟨"违反本条例第四十一条规定，弄虚作假、骗取农村扶贫开发项目和资金的，", false, .government, "县级以上地方人民政府", .response, "取消其扶贫开发项目"⟩
theorem rule_e3cbfb10407a_59 (e : Evidence) :
    review check_e3cbfb10407a_59 e = .matched ↔ confirmed check_e3cbfb10407a_59 e :=
  matched_iff check_e3cbfb10407a_59 e
example : tests check_e3cbfb10407a_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第三十一条（节选）　保护区域的具体范围由县级人民政府决定。
明示承办与办理环节
-/
def check_b6471b7a2ca4_31 : Rule :=
  ⟨"保护区域的具体范围", false, .government, "县级人民政府", .decision, "决定"⟩
theorem rule_b6471b7a2ca4_31 (e : Evidence) :
    review check_b6471b7a2ca4_31 e = .matched ↔ confirmed check_b6471b7a2ca4_31 e :=
  matched_iff check_b6471b7a2ca4_31 e
example : tests check_b6471b7a2ca4_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第四十五条（节选）　本条例具体应用中的问题，由四川省农业机械管理局负责解释。
明示承办与办理环节
-/
def check_b6471b7a2ca4_45 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .office, "四川省农业机械管理局", .response, "负责解释"⟩
theorem rule_b6471b7a2ca4_45 (e : Evidence) :
    review check_b6471b7a2ca4_45 e = .matched ↔ confirmed check_b6471b7a2ca4_45 e :=
  matched_iff check_b6471b7a2ca4_45 e
example : tests check_b6471b7a2ca4_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第二条（节选）　本条例所称嘉陵江流域，是指四川省行政区域内嘉陵江干流、支流和湖泊形成的集水区域，具体范围由省人民政府水行政主管部门划定并向社会公布。
明示承办与办理环节
-/
def check_2776517efd7d_2 : Rule :=
  ⟨"本条例所称嘉陵江流域，是指四川省行政区域内嘉陵江干流、支流和湖泊形成的集水区域，具体范围", false, .department, "省人民政府水行政主管部门", .decision, "划定并向社会公布"⟩
theorem rule_2776517efd7d_2 (e : Evidence) :
    review check_2776517efd7d_2 e = .matched ↔ confirmed check_2776517efd7d_2 e :=
  matched_iff check_2776517efd7d_2 e
example : tests check_2776517efd7d_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第九条（节选）　确需征收房屋的，由房屋征收部门提出拟征收房屋范围，
明示承办与办理环节
-/
def check_22082081f069_9 : Rule :=
  ⟨"确需征收房屋的，", false, .department, "房屋征收部门", .drafting, "提出拟征收房屋范围"⟩
theorem rule_22082081f069_9 (e : Evidence) :
    review check_22082081f069_9 e = .matched ↔ confirmed check_22082081f069_9 e :=
  matched_iff check_22082081f069_9 e
example : tests check_22082081f069_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第二十三条（节选）　被征收房屋的价值，应当由具有相应资质的房地产价格评估机构评估确定。
明示承办与办理环节
-/
def check_22082081f069_23 : Rule :=
  ⟨"被征收房屋的价值，应当", false, .agency, "具有相应资质的房地产价格评估机构", .supervision, "评估确定"⟩
theorem rule_22082081f069_23 (e : Evidence) :
    review check_22082081f069_23 e = .matched ↔ confirmed check_22082081f069_23 e :=
  matched_iff check_22082081f069_23 e
example : tests check_22082081f069_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第十四条（节选）　采矿权人应当缴纳矿山地质环境保证金，具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_875e9e82cd67_14 : Rule :=
  ⟨"采矿权人应当缴纳矿山地质环境保证金，具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_875e9e82cd67_14 (e : Evidence) :
    review check_875e9e82cd67_14 e = .matched ↔ confirmed check_875e9e82cd67_14 e :=
  matched_iff check_875e9e82cd67_14 e
example : tests check_875e9e82cd67_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第四十三条（节选）　本条例规定的罚没款由处罚机关负责收缴，
明示承办与办理环节
-/
def check_69c6da57150c_43 : Rule :=
  ⟨"本条例规定的罚没款", false, .body, "处罚机关", .operation, "负责收缴"⟩
theorem rule_69c6da57150c_43 (e : Evidence) :
    review check_69c6da57150c_43 e = .matched ↔ confirmed check_69c6da57150c_43 e :=
  matched_iff check_69c6da57150c_43 e
example : tests check_69c6da57150c_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十三条（节选）　执法部门集中行使行政处罚权的具体职责范围，由市县人民政府提出申请，
明示承办与办理环节
-/
def check_4e3d0b87b23a_13 : Rule :=
  ⟨"执法部门集中行使行政处罚权的具体职责范围，", false, .government, "市县人民政府", .drafting, "提出申请"⟩
theorem rule_4e3d0b87b23a_13 (e : Evidence) :
    review check_4e3d0b87b23a_13 e = .matched ↔ confirmed check_4e3d0b87b23a_13 e :=
  matched_iff check_4e3d0b87b23a_13 e
example : tests check_4e3d0b87b23a_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十三条（节选）　一般设计变更由综合监理单位审核，
明示承办与办理环节
-/
def check_eec87d4dc73c_33 : Rule :=
  ⟨"一般设计变更", false, .unit, "综合监理单位", .approval, "审核"⟩
theorem rule_eec87d4dc73c_33 (e : Evidence) :
    review check_eec87d4dc73c_33 e = .matched ↔ confirmed check_eec87d4dc73c_33 e :=
  matched_iff check_eec87d4dc73c_33 e
example : tests check_eec87d4dc73c_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第六十五条（节选）　大熊猫国家公园四川片区范围有调整的，由省人民政府及时向社会公布。
明示承办与办理环节
-/
def check_a918762fe453_65 : Rule :=
  ⟨"大熊猫国家公园四川片区范围有调整的，", false, .government, "省人民政府", .publication, "及时向社会公布"⟩
theorem rule_a918762fe453_65 (e : Evidence) :
    review check_a918762fe453_65 e = .matched ↔ confirmed check_a918762fe453_65 e :=
  matched_iff check_a918762fe453_65 e
example : tests check_a918762fe453_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第八条（节选）　设立广播电台、电视台、有线广播电视台，由县（市）以上人民政府广播电视行政部门提出申清，
明示承办与办理环节
-/
def check_e334d9eded5e_8 : Rule :=
  ⟨"设立广播电台、电视台、有线广播电视台，", false, .department, "县（市）以上人民政府广播电视行政部门", .drafting, "提出申清"⟩
theorem rule_e334d9eded5e_8 (e : Evidence) :
    review check_e334d9eded5e_8 e = .matched ↔ confirmed check_e334d9eded5e_8 e :=
  matched_iff check_e334d9eded5e_8 e
example : tests check_e334d9eded5e_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十五条（节选）　广播电视传输覆盖网的工程设计、施工、安装，应按国家有关规定程序办理，并由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_e334d9eded5e_15 : Rule :=
  ⟨"广播电视传输覆盖网的工程设计、施工、安装，应按国家有关规定程序办理，并", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_e334d9eded5e_15 (e : Evidence) :
    review check_e334d9eded5e_15 e = .matched ↔ confirmed check_e334d9eded5e_15 e :=
  matched_iff check_e334d9eded5e_15 e
example : tests check_e334d9eded5e_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十二条（节选）　有线广播电视台（站）开办视听点播业务，由县级人民政府广播电视行政部门提出申请，
明示承办与办理环节
-/
def check_e334d9eded5e_22 : Rule :=
  ⟨"有线广播电视台（站）开办视听点播业务，", false, .department, "县级人民政府广播电视行政部门", .drafting, "提出申请"⟩
theorem rule_e334d9eded5e_22 (e : Evidence) :
    review check_e334d9eded5e_22 e = .matched ↔ confirmed check_e334d9eded5e_22 e :=
  matched_iff check_e334d9eded5e_22 e
example : tests check_e334d9eded5e_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十四条（节选）　建设单位应当向建筑业企业提供与施工现场相关的地下管线资料，建筑业企业应当采取措施加以保护，所需费用由建设单位负责。
明示承办与办理环节
-/
def check_c7d575a98049_44 : Rule :=
  ⟨"建设单位应当向建筑业企业提供与施工现场相关的地下管线资料，建筑业企业应当采取措施加以保护，所需费用", false, .unit, "建设单位", .operation, "负责"⟩
theorem rule_c7d575a98049_44 (e : Evidence) :
    review check_c7d575a98049_44 e = .matched ↔ confirmed check_c7d575a98049_44 e :=
  matched_iff check_c7d575a98049_44 e
example : tests check_c7d575a98049_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第十八条（节选）　违反本条例第八条、第九条规定的，由有关部门依法处理。
明示承办与办理环节
-/
def check_fa9f1e9728de_18 : Rule :=
  ⟨"违反本条例第八条、第九条规定的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_fa9f1e9728de_18 (e : Evidence) :
    review check_fa9f1e9728de_18 e = .matched ↔ confirmed check_fa9f1e9728de_18 e :=
  matched_iff check_fa9f1e9728de_18 e
example : tests check_fa9f1e9728de_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第十九条（节选）　技术交易中介服务机构违反本条例第十四条规定的，由主管登记的行政机关依法处理。
明示承办与办理环节
-/
def check_fa9f1e9728de_19 : Rule :=
  ⟨"技术交易中介服务机构违反本条例第十四条规定的，", false, .body, "主管登记的行政机关", .response, "依法处理"⟩
theorem rule_fa9f1e9728de_19 (e : Evidence) :
    review check_fa9f1e9728de_19 e = .matched ↔ confirmed check_fa9f1e9728de_19 e :=
  matched_iff check_fa9f1e9728de_19 e
example : tests check_fa9f1e9728de_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十六条（节选）　对适宜协同发展或者联动合作的区域，应当由上级人民政府组织编制或者由相关地方人民政府协商编制统一的旅游发展规划或者专项规划，
明示承办与办理环节
-/
def check_c49cfdfca5ba_16 : Rule :=
  ⟨"对适宜协同发展或者联动合作的区域，应当", false, .government, "上级人民政府", .operation, "组织编制或者由相关地方人民政府协商编制统一的旅游发展规划或者专项规划"⟩
theorem rule_c49cfdfca5ba_16 (e : Evidence) :
    review check_c49cfdfca5ba_16 e = .matched ↔ confirmed check_c49cfdfca5ba_16 e :=
  matched_iff check_c49cfdfca5ba_16 e
example : tests check_c49cfdfca5ba_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十一条（节选）　村镇供水工程的设计、施工、监理等，应当由具备相应法定资质的单位承担。
明示承办与办理环节
-/
def check_1bf635de57c3_11 : Rule :=
  ⟨"村镇供水工程的设计、施工、监理等，应当", false, .unit, "具备相应法定资质的单位", .operation, "承担"⟩
theorem rule_1bf635de57c3_11 (e : Evidence) :
    review check_1bf635de57c3_11 e = .matched ↔ confirmed check_1bf635de57c3_11 e :=
  matched_iff check_1bf635de57c3_11 e
example : tests check_1bf635de57c3_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第四十二条（节选）　在村镇规划区内，未按村镇规划审批程序批准而取得建设用地批准文件占用土地的，批准文件无效，占用的土地由乡级以上人民政府责令退回。
明示承办与办理环节
-/
def check_2ae89507143a_42 : Rule :=
  ⟨"在村镇规划区内，未按村镇规划审批程序批准而取得建设用地批准文件占用土地的，批准文件无效，占用的土地", false, .government, "乡级以上人民政府", .order, "责令退回"⟩
theorem rule_2ae89507143a_42 (e : Evidence) :
    review check_2ae89507143a_42 e = .matched ↔ confirmed check_2ae89507143a_42 e :=
  matched_iff check_2ae89507143a_42 e
example : tests check_2ae89507143a_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十四条（节选）　主要林木品种通过省级审定的，由省人民政府林业草原主管部门公告，
明示承办与办理环节
-/
def check_87c33af3c91a_14 : Rule :=
  ⟨"主要林木品种通过省级审定的，", false, .department, "省人民政府林业草原主管部门", .publication, "公告"⟩
theorem rule_87c33af3c91a_14 (e : Evidence) :
    review check_87c33af3c91a_14 e = .matched ↔ confirmed check_87c33af3c91a_14 e :=
  matched_iff check_87c33af3c91a_14 e
example : tests check_87c33af3c91a_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十七条（节选）　林木良种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经原品种审定委员会审核确认后，撤销审定、认定，由原公告部门发布公告，
明示承办与办理环节
-/
def check_87c33af3c91a_17 : Rule :=
  ⟨"林木良种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经原品种审定委员会审核确认后，撤销审定、认定，", false, .department, "原公告部门", .publication, "发布公告"⟩
theorem rule_87c33af3c91a_17 (e : Evidence) :
    review check_87c33af3c91a_17 e = .matched ↔ confirmed check_87c33af3c91a_17 e :=
  matched_iff check_87c33af3c91a_17 e
example : tests check_87c33af3c91a_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三十三条（节选）　殡仪馆、火葬场、殡葬服务站、社会公共墓地违反本条例规定乱设项目、乱收费用的，由物价部门依法处理。
明示承办与办理环节
-/
def check_9ebfc8ee6000_33 : Rule :=
  ⟨"殡仪馆、火葬场、殡葬服务站、社会公共墓地违反本条例规定乱设项目、乱收费用的，", false, .department, "物价部门", .response, "依法处理"⟩
theorem rule_9ebfc8ee6000_33 (e : Evidence) :
    review check_9ebfc8ee6000_33 e = .matched ↔ confirmed check_9ebfc8ee6000_33 e :=
  matched_iff check_9ebfc8ee6000_33 e
example : tests check_9ebfc8ee6000_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三十条（节选）　确需利用坝顶、堤顶、水闸工作桥兼作公路的，应当有相应的安全维护措施，由公路建设单位提出申请，
明示承办与办理环节
-/
def check_1ef748246169_30 : Rule :=
  ⟨"确需利用坝顶、堤顶、水闸工作桥兼作公路的，应当有相应的安全维护措施，", false, .unit, "公路建设单位", .drafting, "提出申请"⟩
theorem rule_1ef748246169_30 (e : Evidence) :
    review check_1ef748246169_30 e = .matched ↔ confirmed check_1ef748246169_30 e :=
  matched_iff check_1ef748246169_30 e
example : tests check_1ef748246169_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五十二条（节选）　因工程建设确需迁移、改装或者拆除地下燃气管线等设施的，建设单位应当会同施工单位与燃气经营企业共同制定方案，报县（市、区）人民政府燃气管理部门批准，方案由燃气经营企业组织实施，
明示承办与办理环节
-/
def check_ce5c5d4d2554_52 : Rule :=
  ⟨"因工程建设确需迁移、改装或者拆除地下燃气管线等设施的，建设单位应当会同施工单位与燃气经营企业共同制定方案，报县（市、区）人民政府燃气管理部门批准，方案", false, .organization, "燃气经营企业组织", .operation, "实施"⟩
theorem rule_ce5c5d4d2554_52 (e : Evidence) :
    review check_ce5c5d4d2554_52 e = .matched ↔ confirmed check_ce5c5d4d2554_52 e :=
  matched_iff check_ce5c5d4d2554_52 e
example : tests check_ce5c5d4d2554_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十六条（节选）　物业保修期内，因建设工程质量问题发生的维修等费用，由建设单位承担，
明示承办与办理环节
-/
def check_c3961b007c34_86 : Rule :=
  ⟨"物业保修期内，因建设工程质量问题发生的维修等费用，", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_c3961b007c34_86 (e : Evidence) :
    review check_c3961b007c34_86 e = .matched ↔ confirmed check_c3961b007c34_86 e :=
  matched_iff check_c3961b007c34_86 e
example : tests check_c3961b007c34_86 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第五十条（节选）　违反本条例第十五条规定，在架空电力线路保护区内实施危及电力设施安全行为的，由电力管理部门责令停止作业、恢复原状。
明示承办与办理环节
-/
def check_3d0f2a230e2c_50 : Rule :=
  ⟨"违反本条例第十五条规定，在架空电力线路保护区内实施危及电力设施安全行为的，", false, .department, "电力管理部门", .order, "责令停止作业、恢复原状"⟩
theorem rule_3d0f2a230e2c_50 (e : Evidence) :
    review check_3d0f2a230e2c_50 e = .matched ↔ confirmed check_3d0f2a230e2c_50 e :=
  matched_iff check_3d0f2a230e2c_50 e
example : tests check_3d0f2a230e2c_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第五十四条（节选）　本条例的实施办法，由省人民政府制定。
明示承办与办理环节
-/
def check_0896c3aaf8a9_54 : Rule :=
  ⟨"本条例的实施办法，", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_0896c3aaf8a9_54 (e : Evidence) :
    review check_0896c3aaf8a9_54 e = .matched ↔ confirmed check_0896c3aaf8a9_54 e :=
  matched_iff check_0896c3aaf8a9_54 e
example : tests check_0896c3aaf8a9_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十五条（节选）　用于绿化的自留山、责任山，未按规定期限绿化的，由绿化委员会责令限期绿化；
明示承办与办理环节
-/
def check_1da57659e7a6_15 : Rule :=
  ⟨"用于绿化的自留山、责任山，未按规定期限绿化的，", false, .committee, "绿化委员会", .order, "责令限期绿化"⟩
theorem rule_1da57659e7a6_15 (e : Evidence) :
    review check_1da57659e7a6_15 e = .matched ↔ confirmed check_1da57659e7a6_15 e :=
  matched_iff check_1da57659e7a6_15 e
example : tests check_1da57659e7a6_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十三条（节选）　违反本条例第十八条的规定，无故不履行植树义务，经批评教育仍不改正的，由主管部门责令限期加倍补栽；
明示承办与办理环节
-/
def check_1da57659e7a6_43 : Rule :=
  ⟨"违反本条例第十八条的规定，无故不履行植树义务，经批评教育仍不改正的，", false, .department, "主管部门", .order, "责令限期加倍补栽"⟩
theorem rule_1da57659e7a6_43 (e : Evidence) :
    review check_1da57659e7a6_43 e = .matched ↔ confirmed check_1da57659e7a6_43 e :=
  matched_iff check_1da57659e7a6_43 e
example : tests check_1da57659e7a6_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十五条（节选）　违反本条例第二十六条的规定，无证经营、加工木竹材和收购无证木竹材的，由林业主管部门责令停止违法活动，
明示承办与办理环节
-/
def check_1da57659e7a6_45 : Rule :=
  ⟨"违反本条例第二十六条的规定，无证经营、加工木竹材和收购无证木竹材的，", false, .department, "林业主管部门", .order, "责令停止违法活动"⟩
theorem rule_1da57659e7a6_45 (e : Evidence) :
    review check_1da57659e7a6_45 e = .matched ↔ confirmed check_1da57659e7a6_45 e :=
  matched_iff check_1da57659e7a6_45 e
example : tests check_1da57659e7a6_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十九条（节选）　经批准毁坏植被但不及时恢复、也不交纳植被恢复费的，由有关部门责令限期交纳；
明示承办与办理环节
-/
def check_1da57659e7a6_49 : Rule :=
  ⟨"经批准毁坏植被但不及时恢复、也不交纳植被恢复费的，", false, .department, "有关部门", .order, "责令限期交纳"⟩
theorem rule_1da57659e7a6_49 (e : Evidence) :
    review check_1da57659e7a6_49 e = .matched ↔ confirmed check_1da57659e7a6_49 e :=
  matched_iff check_1da57659e7a6_49 e
example : tests check_1da57659e7a6_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第五十条（节选）　违反本条例第三十九条的规定，不按规定交纳育林费的，由林业主管部门责令限期交纳；
明示承办与办理环节
-/
def check_1da57659e7a6_50 : Rule :=
  ⟨"违反本条例第三十九条的规定，不按规定交纳育林费的，", false, .department, "林业主管部门", .order, "责令限期交纳"⟩
theorem rule_1da57659e7a6_50 (e : Evidence) :
    review check_1da57659e7a6_50 e = .matched ↔ confirmed check_1da57659e7a6_50 e :=
  matched_iff check_1da57659e7a6_50 e
example : tests check_1da57659e7a6_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十四条（节选）　企业事业单位义务消防队所需经费，由本单位解决。
明示承办与办理环节
-/
def check_98b3c83a6de2_14 : Rule :=
  ⟨"企业事业单位义务消防队所需经费，", false, .unit, "本单位", .response, "解决"⟩
theorem rule_98b3c83a6de2_14 (e : Evidence) :
    review check_98b3c83a6de2_14 e = .matched ↔ confirmed check_98b3c83a6de2_14 e :=
  matched_iff check_98b3c83a6de2_14 e
example : tests check_98b3c83a6de2_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十一条（节选）　自然保护区经批准后，其范围和界线由当地人民政府予以公告。
明示承办与办理环节
-/
def check_b90efb018fd0_11 : Rule :=
  ⟨"自然保护区经批准后，其范围和界线", false, .government, "当地人民政府", .publication, "予以公告"⟩
theorem rule_b90efb018fd0_11 (e : Evidence) :
    review check_b90efb018fd0_11 e = .matched ↔ confirmed check_b90efb018fd0_11 e :=
  matched_iff check_b90efb018fd0_11 e
example : tests check_b90efb018fd0_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第六条（节选）　全省蚕品种资源的搜集、整理、保存、鉴定和研究，由省蚕种机构组织有条件的省级科研、教学和生产单位具体实施。
明示承办与办理环节
-/
def check_d25c6b33b03c_6 : Rule :=
  ⟨"全省蚕品种资源的搜集、整理、保存、鉴定和研究，", false, .agency, "省蚕种机构", .operation, "组织有条件的省级科研、教学和生产单位具体实施"⟩
theorem rule_d25c6b33b03c_6 (e : Evidence) :
    review check_d25c6b33b03c_6 e = .matched ↔ confirmed check_d25c6b33b03c_6 e :=
  matched_iff check_d25c6b33b03c_6 e
example : tests check_d25c6b33b03c_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第三十八条（节选）　本条例规定的行政处罚，由县级以上农业行政主管部门决定，
明示承办与办理环节
-/
def check_d25c6b33b03c_38 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "县级以上农业行政主管部门", .decision, "决定"⟩
theorem rule_d25c6b33b03c_38 (e : Evidence) :
    review check_d25c6b33b03c_38 e = .matched ↔ confirmed check_d25c6b33b03c_38 e :=
  matched_iff check_d25c6b33b03c_38 e
example : tests check_d25c6b33b03c_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第四十七条（节选）　在省人民政府水行政主管部门直接管理的工程范围内发生的违反本条例规定的行为，由省人民政府水行政主管部门实施行政处罚。
明示承办与办理环节
-/
def check_5cd03b01ac95_47 : Rule :=
  ⟨"在省人民政府水行政主管部门直接管理的工程范围内发生的违反本条例规定的行为，", false, .department, "省人民政府水行政主管部门", .operation, "实施行政处罚"⟩
theorem rule_5cd03b01ac95_47 (e : Evidence) :
    review check_5cd03b01ac95_47 e = .matched ↔ confirmed check_5cd03b01ac95_47 e :=
  matched_iff check_5cd03b01ac95_47 e
example : tests check_5cd03b01ac95_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第四条（节选）　本省行政区域内铁路安全监督管理工作依法由国务院铁路行业监督管理部门设立的铁路监督管理机构负责。
明示承办与办理环节
-/
def check_48c372b2187b_4 : Rule :=
  ⟨"本省行政区域内铁路安全监督管理工作依法", false, .agency, "国务院铁路行业监督管理部门设立的铁路监督管理机构", .operation, "负责"⟩
theorem rule_48c372b2187b_4 (e : Evidence) :
    review check_48c372b2187b_4 e = .matched ↔ confirmed check_48c372b2187b_4 e :=
  matched_iff check_48c372b2187b_4 e
example : tests check_48c372b2187b_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十一条（节选）　小型水源涵养保护的项目，由乡（镇）人民政府报经县级有关主管部门会同国土管理部门批准。
明示承办与办理环节
-/
def check_7a3dcbde77b3_21 : Rule :=
  ⟨"小型水源涵养保护的项目，", false, .government, "乡（镇）人民政府", .submission, "报经县级有关主管部门会同国土管理部门批准"⟩
theorem rule_7a3dcbde77b3_21 (e : Evidence) :
    review check_7a3dcbde77b3_21 e = .matched ↔ confirmed check_7a3dcbde77b3_21 e :=
  matched_iff check_7a3dcbde77b3_21 e
example : tests check_7a3dcbde77b3_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三十五条（节选）　本条例实施细则由省人民政府制定。
明示承办与办理环节
-/
def check_7a3dcbde77b3_35 : Rule :=
  ⟨"本条例实施细则", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_7a3dcbde77b3_35 (e : Evidence) :
    review check_7a3dcbde77b3_35 e = .matched ↔ confirmed check_7a3dcbde77b3_35 e :=
  matched_iff check_7a3dcbde77b3_35 e
example : tests check_7a3dcbde77b3_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十四条（节选）　省、市（州、地）、县（市、区）安排配套资金的比例，由省人民政府具体规定。
明示承办与办理环节
-/
def check_e5ac3e7d973e_24 : Rule :=
  ⟨"省、市（州、地）、县（市、区）安排配套资金的比例，", false, .government, "省人民政府", .decision, "具体规定"⟩
theorem rule_e5ac3e7d973e_24 (e : Evidence) :
    review check_e5ac3e7d973e_24 e = .matched ↔ confirmed check_e5ac3e7d973e_24 e :=
  matched_iff check_e5ac3e7d973e_24 e
example : tests check_e5ac3e7d973e_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十五条（节选）　本条例规定的行政处罚，由县级以上人民政府林业行政主管部门依法决定。
明示承办与办理环节
-/
def check_e5ac3e7d973e_45 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "县级以上人民政府林业行政主管部门", .decision, "依法决定"⟩
theorem rule_e5ac3e7d973e_45 (e : Evidence) :
    review check_e5ac3e7d973e_45 e = .matched ↔ confirmed check_e5ac3e7d973e_45 e :=
  matched_iff check_e5ac3e7d973e_45 e
example : tests check_e5ac3e7d973e_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第六十二条（节选）　地震灾区有重大科学价值的地震遗址、遗迹，由当地人民政府组织负责防震减灾工作主管部门或者机构等有关部门提出意见，
明示承办与办理环节
-/
def check_e6dde9287e30_62 : Rule :=
  ⟨"地震灾区有重大科学价值的地震遗址、遗迹，", false, .government, "当地人民政府", .operation, "组织负责防震减灾工作主管部门或者机构等有关部门提出意见"⟩
theorem rule_e6dde9287e30_62 (e : Evidence) :
    review check_e6dde9287e30_62 e = .matched ↔ confirmed check_e6dde9287e30_62 e :=
  matched_iff check_e6dde9287e30_62 e
example : tests check_e6dde9287e30_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第二十六条（节选）　其他集体合同由其注册登记的同级劳动保障部门审查，
明示承办与办理环节
-/
def check_88b13df21348_26 : Rule :=
  ⟨"其他集体合同", false, .department, "其注册登记的同级劳动保障部门", .approval, "审查"⟩
theorem rule_88b13df21348_26 (e : Evidence) :
    review check_88b13df21348_26 e = .matched ↔ confirmed check_88b13df21348_26 e :=
  matched_iff check_88b13df21348_26 e
example : tests check_88b13df21348_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十条（节选）　风景名胜区内的具体经营项目种类、标准、条件、期限和范围等经营方案，由风景名胜区管理机构拟定，
明示承办与办理环节
-/
def check_176ca4b79cef_40 : Rule :=
  ⟨"风景名胜区内的具体经营项目种类、标准、条件、期限和范围等经营方案，", false, .agency, "风景名胜区管理机构", .drafting, "拟定"⟩
theorem rule_176ca4b79cef_40 (e : Evidence) :
    review check_176ca4b79cef_40 e = .matched ↔ confirmed check_176ca4b79cef_40 e :=
  matched_iff check_176ca4b79cef_40 e
example : tests check_176ca4b79cef_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第五十三条（节选）　违反本条例第二十八条规定，持调换或者伪造的高速公路通行卡，故意损坏、屏蔽通行卡或者干扰收费设施等方式偷逃高速公路车辆通行费的，由高速公路管理机构责令当事人改正并补缴车辆通行费，
明示承办与办理环节
-/
def check_e5669cdbddaf_53 : Rule :=
  ⟨"违反本条例第二十八条规定，持调换或者伪造的高速公路通行卡，故意损坏、屏蔽通行卡或者干扰收费设施等方式偷逃高速公路车辆通行费的，", false, .agency, "高速公路管理机构", .order, "责令当事人改正并补缴车辆通行费"⟩
theorem rule_e5669cdbddaf_53 (e : Evidence) :
    review check_e5669cdbddaf_53 e = .matched ↔ confirmed check_e5669cdbddaf_53 e :=
  matched_iff check_e5669cdbddaf_53 e
example : tests check_e5669cdbddaf_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
