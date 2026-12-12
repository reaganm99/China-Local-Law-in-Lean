import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二十四条（节选）　文物保护责任书应当载明保护管理责任人的保护管理义务和依法获得政府及其文物行政部门、开发区管理委员会的指导、帮助、资助等权利。
登记备案要求
-/
def check_01dfc3440344_24 : Rule := ⟨"文物保护责任书", none, "", none, .register, "载明", "保护管理责任人的保护管理义务和依法获得政府及其文物行政部门、开发区管理委员会的指导、帮助、资助等权利"⟩
theorem rule_01dfc3440344_24 (e : Evidence) :
    review check_01dfc3440344_24 e = .missing ↔ gap check_01dfc3440344_24 e :=
  gap_iff check_01dfc3440344_24 e
example : tests check_01dfc3440344_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十五条（节选）　重大伤亡伤害事故的处理结果，教育行政部门应当向本级人民政府和上一级教育行政部门报告。
报告报送要求
-/
def check_143a44566586_25 : Rule := ⟨"重大伤亡伤害事故的处理结果，教育行政部门", none, "向本级人民政府和上一级教育行政部门", none, .report, "报告", ""⟩
theorem rule_143a44566586_25 (e : Evidence) :
    review check_143a44566586_25 e = .missing ↔ gap check_143a44566586_25 e :=
  gap_iff check_143a44566586_25 e
example : tests check_143a44566586_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十八条（节选）　对单位处30000元以上罚款，对个人处5000元以上罚款的，应当告知当事人有要求举行听证的权利。
通知告知要求
-/
def check_aa3fb0c3dd9d_48 : Rule := ⟨"对单位处30000元以上罚款，对个人处5000元以上罚款的，", none, "", none, .notify, "告知", "当事人有要求举行听证的权利"⟩
theorem rule_aa3fb0c3dd9d_48 (e : Evidence) :
    review check_aa3fb0c3dd9d_48 e = .missing ↔ gap check_aa3fb0c3dd9d_48 e :=
  gap_iff check_aa3fb0c3dd9d_48 e
example : tests check_aa3fb0c3dd9d_48 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十四条（节选）　划定的具体保护范围，应当向社会公布。
公示公开要求
-/
def check_429505fb179b_14 : Rule := ⟨"划定的具体保护范围，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_429505fb179b_14 (e : Evidence) :
    review check_429505fb179b_14 e = .missing ↔ gap check_429505fb179b_14 e :=
  gap_iff check_429505fb179b_14 e
example : tests check_429505fb179b_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第六十三条（节选）　对个人作出一千元以上罚款，对单位作出一万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
通知告知要求
-/
def check_429505fb179b_63 : Rule := ⟨"对个人作出一千元以上罚款，对单位作出一万元以上罚款处罚决定前，", none, "", none, .notify, "告知", "当事人有要求举行听证的权利"⟩
theorem rule_429505fb179b_63 (e : Evidence) :
    review check_429505fb179b_63 e = .missing ↔ gap check_429505fb179b_63 e :=
  gap_iff check_429505fb179b_63 e
example : tests check_429505fb179b_63 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第三十七条（节选）　养老机构应当将收费项目和标准等内容在收费场所显著位置进行公示，
公示公开要求
-/
def check_9d9c457ca49c_37 : Rule := ⟨"养老机构", none, "将收费项目和标准等内容在收费场所显著位置", some "进行", .publish, "公示", ""⟩
theorem rule_9d9c457ca49c_37 (e : Evidence) :
    review check_9d9c457ca49c_37 e = .missing ↔ gap check_9d9c457ca49c_37 e :=
  gap_iff check_9d9c457ca49c_37 e
example : tests check_9d9c457ca49c_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十条（节选）　调查评价成果是编制地下水保护与利用、污染防治等规划以及管理地下水的重要依据，应当依法向社会公布。
公示公开要求
-/
def check_c565a1d273ee_10 : Rule := ⟨"调查评价成果是编制地下水保护与利用、污染防治等规划以及管理地下水的重要依据，", some "依法", "向社会", none, .publish, "公布", ""⟩
theorem rule_c565a1d273ee_10 (e : Evidence) :
    review check_c565a1d273ee_10 e = .missing ↔ gap check_c565a1d273ee_10 e :=
  gap_iff check_c565a1d273ee_10 e
example : tests check_c565a1d273ee_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_3c64ec771c33_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_3c64ec771c33_41 (e : Evidence) :
    review check_3c64ec771c33_41 e = .missing ↔ gap check_3c64ec771c33_41 e :=
  gap_iff check_3c64ec771c33_41 e
example : tests check_3c64ec771c33_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第十八条（节选）　建设工程、文物古迹保护工程还应当报送声像档案。
报告报送要求
-/
def check_9c186aef0df5_18 : Rule := ⟨"建设工程、文物古迹保护工程还", none, "", none, .report, "报送", "声像档案"⟩
theorem rule_9c186aef0df5_18 (e : Evidence) :
    review check_9c186aef0df5_18 e = .missing ↔ gap check_9c186aef0df5_18 e :=
  gap_iff check_9c186aef0df5_18 e
example : tests check_9c186aef0df5_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四十九条（节选）　建设单位应当在竣工验收后六个月内将竣工有关资料报送规划行政管理部门备案。
登记备案要求
-/
def check_c9ea1e6622f2_49 : Rule := ⟨"建设单位", none, "在竣工验收后六个月内将竣工有关资料报送规划行政管理部门", none, .register, "备案", ""⟩
theorem rule_c9ea1e6622f2_49 (e : Evidence) :
    review check_c9ea1e6622f2_49 e = .missing ↔ gap check_c9ea1e6622f2_49 e :=
  gap_iff check_c9ea1e6622f2_49 e
example : tests check_c9ea1e6622f2_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五十六条（节选）　市、区、县人民政府应当向同级人民代表大会常务委员会报告规划的实施情况，
报告报送要求
-/
def check_c9ea1e6622f2_56 : Rule := ⟨"市、区、县人民政府", none, "向同级人民代表大会常务委员会", none, .report, "报告", "规划的实施情况"⟩
theorem rule_c9ea1e6622f2_56 (e : Evidence) :
    review check_c9ea1e6622f2_56 e = .missing ↔ gap check_c9ea1e6622f2_56 e :=
  gap_iff check_c9ea1e6622f2_56 e
example : tests check_c9ea1e6622f2_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第三十三条（节选）　经批准移植的树木，应当公布移植地点，
公示公开要求
-/
def check_b6800c02fabb_33 : Rule := ⟨"经批准移植的树木，", none, "", none, .publish, "公布", "移植地点"⟩
theorem rule_b6800c02fabb_33 (e : Evidence) :
    review check_b6800c02fabb_33 e = .missing ↔ gap check_b6800c02fabb_33 e :=
  gap_iff check_b6800c02fabb_33 e
example : tests check_b6800c02fabb_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十七条（节选）　新建、改建、扩建的市政工程设施，以及与市政工程设施连接的道路、排水、照明设施工程竣工后，建设单位应当将竣工资料报送市政工程设施管理部门和城乡建设档案管理机构存档。
登记备案要求
-/
def check_138cc67b1861_17 : Rule := ⟨"新建、改建、扩建的市政工程设施，以及与市政工程设施连接的道路、排水、照明设施工程竣工后，建设单位", none, "将竣工资料报送市政工程设施管理部门和城乡建设档案管理机构", none, .register, "存档", ""⟩
theorem rule_138cc67b1861_17 (e : Evidence) :
    review check_138cc67b1861_17 e = .missing ↔ gap check_138cc67b1861_17 e :=
  gap_iff check_138cc67b1861_17 e
example : tests check_138cc67b1861_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十六条（节选）　检查结果应当向社会公布。
公示公开要求
-/
def check_f4013dba9c85_46 : Rule := ⟨"检查结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_f4013dba9c85_46 (e : Evidence) :
    review check_f4013dba9c85_46 e = .missing ↔ gap check_f4013dba9c85_46 e :=
  gap_iff check_f4013dba9c85_46 e
example : tests check_f4013dba9c85_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十六条（节选）　户外广告设施空置超过二十日的，设置权人应当发布公益广告。
公示公开要求
-/
def check_99a294d7202d_36 : Rule := ⟨"户外广告设施空置超过二十日的，设置权人", none, "", none, .publish, "发布", "公益广告"⟩
theorem rule_99a294d7202d_36 (e : Evidence) :
    review check_99a294d7202d_36 e = .missing ↔ gap check_99a294d7202d_36 e :=
  gap_iff check_99a294d7202d_36 e
example : tests check_99a294d7202d_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六十条（节选）　景区应当公布主管部门核定的最大承载量，
公示公开要求
-/
def check_14146639e4df_60 : Rule := ⟨"景区", none, "", none, .publish, "公布", "主管部门核定的最大承载量"⟩
theorem rule_14146639e4df_60 (e : Evidence) :
    review check_14146639e4df_60 e = .missing ↔ gap check_14146639e4df_60 e :=
  gap_iff check_14146639e4df_60 e
example : tests check_14146639e4df_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第四十七条（节选）　进行不动产登记时，不动产中含有湿地的，应当注明湿地的类型、面积、界限及其他依法需要标明的内容。
登记备案要求
-/
def check_216763adea20_47 : Rule := ⟨"进行不动产登记时，不动产中含有湿地的，", none, "", none, .register, "注明", "湿地的类型、面积、界限及其他依法需要标明的内容"⟩
theorem rule_216763adea20_47 (e : Evidence) :
    review check_216763adea20_47 e = .missing ↔ gap check_216763adea20_47 e :=
  gap_iff check_216763adea20_47 e
example : tests check_216763adea20_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第三十七条（节选）　首次业主大会会议召开后，业主大会筹备组应当将筹备经费的使用情况在物业管理区域内显著位置公布，
公示公开要求
-/
def check_299bd6a0a564_37 : Rule := ⟨"首次业主大会会议召开后，业主大会筹备组", none, "将筹备经费的使用情况在物业管理区域内显著位置", none, .publish, "公布", ""⟩
theorem rule_299bd6a0a564_37 (e : Evidence) :
    review check_299bd6a0a564_37 e = .missing ↔ gap check_299bd6a0a564_37 e :=
  gap_iff check_299bd6a0a564_37 e
example : tests check_299bd6a0a564_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
