import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十七条（节选）　片区应当建立长江经济带、粤港澳大湾区等重点地区驻点招商机制，
建立或设立事项
-/
def check_d2f6b02d9abf_37 : Rule := ⟨.establish, "片区", "长江经济带、粤港澳大湾区等重点地区驻点招商机制"⟩
theorem rule_d2f6b02d9abf_37 (e : Evidence) :
    review check_d2f6b02d9abf_37 e = .missing ↔ gap check_d2f6b02d9abf_37 e :=
  gap_iff check_d2f6b02d9abf_37 e
example : tests check_d2f6b02d9abf_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十二条（节选）　片区所在市人民政府应当设立自贸试验区人才发展专项资金，
建立或设立事项
-/
def check_d2f6b02d9abf_52 : Rule := ⟨.establish, "片区所在市人民政府", "自贸试验区人才发展专项资金"⟩
theorem rule_d2f6b02d9abf_52 (e : Evidence) :
    review check_d2f6b02d9abf_52 e = .missing ↔ gap check_d2f6b02d9abf_52 e :=
  gap_iff check_d2f6b02d9abf_52 e
example : tests check_d2f6b02d9abf_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十九条（节选）　郴州市和资兴市、汝城县、桂东县、宜章县人民政府应当制定优惠措施，
制定文件
-/
def check_1194d1dd4b28_19 : Rule := ⟨.formulate, "郴州市和资兴市、汝城县、桂东县、宜章县人民政府", "优惠措施"⟩
theorem rule_1194d1dd4b28_19 (e : Evidence) :
    review check_1194d1dd4b28_19 e = .missing ↔ gap check_1194d1dd4b28_19 e :=
  gap_iff check_1194d1dd4b28_19 e
example : tests check_1194d1dd4b28_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十七条（节选）　乡镇人民代表大会应当建立议事规则，
建立或设立事项
-/
def check_42ec4a660a56_17 : Rule := ⟨.establish, "乡镇人民代表大会", "议事规则"⟩
theorem rule_42ec4a660a56_17 (e : Evidence) :
    review check_42ec4a660a56_17 e = .missing ↔ gap check_42ec4a660a56_17 e :=
  gap_iff check_42ec4a660a56_17 e
example : tests check_42ec4a660a56_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文节选
第十一条（节选）　省、设区的市（自治州）人民政府教育行政部门应当将体育科目纳入初中、高中学业水平考试范围，
纳入或列入事项
-/
def check_62cbda9d1911_11 : Rule := ⟨.includeIn "初中、高中学业水平考试范围", "省、设区的市（自治州）人民政府教育行政部门", "体育科目"⟩
theorem rule_62cbda9d1911_11 (e : Evidence) :
    review check_62cbda9d1911_11 e = .missing ↔ gap check_62cbda9d1911_11 e :=
  gap_iff check_62cbda9d1911_11 e
example : tests check_62cbda9d1911_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第二十一条（节选）　游戏、影视、网络社交等产品和服务的提供者应当建立涉及未成年学生的内容审查和投诉机制；
建立或设立事项
-/
def check_f33475c3527e_21 : Rule := ⟨.establish, "游戏、影视、网络社交等产品和服务的提供者", "涉及未成年学生的内容审查和投诉机制"⟩
theorem rule_f33475c3527e_21 (e : Evidence) :
    review check_f33475c3527e_21 e = .missing ↔ gap check_f33475c3527e_21 e :=
  gap_iff check_f33475c3527e_21 e
example : tests check_f33475c3527e_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第四条（节选）　有条件的县级以上人民政府应当建立健全科技型中小企业信贷风险补偿机制，
建立与健全事项
-/
def check_1e4949aef3e2_4 : Rule := ⟨.both, "有条件的县级以上人民政府", "科技型中小企业信贷风险补偿机制"⟩
theorem rule_1e4949aef3e2_4 (e : Evidence) :
    review check_1e4949aef3e2_4 e = .missing ↔ gap check_1e4949aef3e2_4 e :=
  gap_iff check_1e4949aef3e2_4 e
example : tests check_1e4949aef3e2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第五条（节选）　有条件的县级以上人民政府应当建立科技型中小企业保险费补贴和风险补偿机制。
建立或设立事项
-/
def check_1e4949aef3e2_5 : Rule := ⟨.establish, "有条件的县级以上人民政府", "科技型中小企业保险费补贴和风险补偿机制"⟩
theorem rule_1e4949aef3e2_5 (e : Evidence) :
    review check_1e4949aef3e2_5 e = .missing ↔ gap check_1e4949aef3e2_5 e :=
  gap_iff check_1e4949aef3e2_5 e
example : tests check_1e4949aef3e2_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十二条（节选）　全民健身设施管理单位应当建立服务制度，
建立或设立事项
-/
def check_b53a8b4113ec_22 : Rule := ⟨.establish, "全民健身设施管理单位", "服务制度"⟩
theorem rule_b53a8b4113ec_22 (e : Evidence) :
    review check_b53a8b4113ec_22 e = .missing ↔ gap check_b53a8b4113ec_22 e :=
  gap_iff check_b53a8b4113ec_22 e
example : tests check_b53a8b4113ec_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第三条（节选）　县级以上人民政府应当将农业机械化事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_45a90e957fdf_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "县级以上人民政府", "农业机械化事业"⟩
theorem rule_45a90e957fdf_3 (e : Evidence) :
    review check_45a90e957fdf_3 e = .missing ↔ gap check_45a90e957fdf_3 e :=
  gap_iff check_45a90e957fdf_3 e
example : tests check_45a90e957fdf_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十六条（节选）　募捐人对募集的资金，应当设立专门账户，
建立或设立事项
-/
def check_34028403cd11_16 : Rule := ⟨.establish, "募捐人对募集的资金，", "专门账户"⟩
theorem rule_34028403cd11_16 (e : Evidence) :
    review check_34028403cd11_16 e = .missing ↔ gap check_34028403cd11_16 e :=
  gap_iff check_34028403cd11_16 e
example : tests check_34028403cd11_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三十四条（节选）　执法检查应当制定执法检查方案。
制定文件
-/
def check_937e2cef25da_34 : Rule := ⟨.formulate, "执法检查", "执法检查方案"⟩
theorem rule_937e2cef25da_34 (e : Evidence) :
    review check_937e2cef25da_34 e = .missing ↔ gap check_937e2cef25da_34 e :=
  gap_iff check_937e2cef25da_34 e
example : tests check_937e2cef25da_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十六条（节选）　专题询问应当制定专题询问方案。
制定文件
-/
def check_937e2cef25da_46 : Rule := ⟨.formulate, "专题询问", "专题询问方案"⟩
theorem rule_937e2cef25da_46 (e : Evidence) :
    review check_937e2cef25da_46 e = .missing ↔ gap check_937e2cef25da_46 e :=
  gap_iff check_937e2cef25da_46 e
example : tests check_937e2cef25da_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第八条（节选）　土地管理部门应当建立健全土地监督检查制度，
建立与健全事项
-/
def check_5139f0d95453_8 : Rule := ⟨.both, "土地管理部门", "土地监督检查制度"⟩
theorem rule_5139f0d95453_8 (e : Evidence) :
    review check_5139f0d95453_8 e = .missing ↔ gap check_5139f0d95453_8 e :=
  gap_iff check_5139f0d95453_8 e
example : tests check_5139f0d95453_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第八条（节选）　省人民政府地方金融监督管理部门应当建立风险评估机制，
建立或设立事项
-/
def check_3267d4dc36fb_8 : Rule := ⟨.establish, "省人民政府地方金融监督管理部门", "风险评估机制"⟩
theorem rule_3267d4dc36fb_8 (e : Evidence) :
    review check_3267d4dc36fb_8 e = .missing ↔ gap check_3267d4dc36fb_8 e :=
  gap_iff check_3267d4dc36fb_8 e
example : tests check_3267d4dc36fb_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十一条（节选）　开发利用地质遗迹资源，应当编制合理的开发利用方案，
编制文件
-/
def check_d18d4c4b1a83_21 : Rule := ⟨.compile, "开发利用地质遗迹资源，", "合理的开发利用方案"⟩
theorem rule_d18d4c4b1a83_21 (e : Evidence) :
    review check_d18d4c4b1a83_21 e = .missing ↔ gap check_d18d4c4b1a83_21 e :=
  gap_iff check_d18d4c4b1a83_21 e
example : tests check_d18d4c4b1a83_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十四条（节选）　设区的市、县（市、区）人民政府应当将经过城区的公路桥梁纳入城市道路桥梁管理范围。
纳入或列入事项
-/
def check_c80f74b9c063_24 : Rule := ⟨.includeIn "城市道路桥梁管理范围", "设区的市、县（市、区）人民政府", "经过城区的公路桥梁"⟩
theorem rule_c80f74b9c063_24 (e : Evidence) :
    review check_c80f74b9c063_24 e = .missing ↔ gap check_c80f74b9c063_24 e :=
  gap_iff check_c80f74b9c063_24 e
example : tests check_c80f74b9c063_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第四十条（节选）　设区的市、自治州、县（市、区）人民政府应当建立完善城市管理应急响应机制，
建立与健全事项
-/
def check_c80f74b9c063_40 : Rule := ⟨.both, "设区的市、自治州、县（市、区）人民政府", "城市管理应急响应机制"⟩
theorem rule_c80f74b9c063_40 (e : Evidence) :
    review check_c80f74b9c063_40 e = .missing ↔ gap check_c80f74b9c063_40 e :=
  gap_iff check_c80f74b9c063_40 e
example : tests check_c80f74b9c063_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第四十九条（节选）　设区的市、自治州、县（市、区）人民政府应当建立健全城市综合管理的监督检查制度、绩效考核制度和责任追究制度，
建立与健全事项
-/
def check_c80f74b9c063_49 : Rule := ⟨.both, "设区的市、自治州、县（市、区）人民政府", "城市综合管理的监督检查制度、绩效考核制度和责任追究制度"⟩
theorem rule_c80f74b9c063_49 (e : Evidence) :
    review check_c80f74b9c063_49 e = .missing ↔ gap check_c80f74b9c063_49 e :=
  gap_iff check_c80f74b9c063_49 e
example : tests check_c80f74b9c063_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第二十二条（节选）　对八周岁以下的学生、幼儿，应当建立上下学接送交接制度。
建立或设立事项
-/
def check_9d2f422ff47c_22 : Rule := ⟨.establish, "对八周岁以下的学生、幼儿，", "上下学接送交接制度"⟩
theorem rule_9d2f422ff47c_22 (e : Evidence) :
    review check_9d2f422ff47c_22 e = .missing ↔ gap check_9d2f422ff47c_22 e :=
  gap_iff check_9d2f422ff47c_22 e
example : tests check_9d2f422ff47c_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第八条（节选）　宗教团体应当建立健全规章制度，
建立与健全事项
-/
def check_39a4b2aab65b_8 : Rule := ⟨.both, "宗教团体", "规章制度"⟩
theorem rule_39a4b2aab65b_8 (e : Evidence) :
    review check_39a4b2aab65b_8 e = .missing ↔ gap check_39a4b2aab65b_8 e :=
  gap_iff check_39a4b2aab65b_8 e
example : tests check_39a4b2aab65b_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第十二条（节选）　宗教院校应当建立健全内部管理和运行机制，
建立与健全事项
-/
def check_39a4b2aab65b_12 : Rule := ⟨.both, "宗教院校", "内部管理和运行机制"⟩
theorem rule_39a4b2aab65b_12 (e : Evidence) :
    review check_39a4b2aab65b_12 e = .missing ↔ gap check_39a4b2aab65b_12 e :=
  gap_iff check_39a4b2aab65b_12 e
example : tests check_39a4b2aab65b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第十四条（节选）　省、设区的市级人民政府、有条件的县级人民政府应当健全政府性融资担保体系，
健全或完善事项
-/
def check_9df1f1e7481e_14 : Rule := ⟨.improve, "省、设区的市级人民政府、有条件的县级人民政府", "政府性融资担保体系"⟩
theorem rule_9df1f1e7481e_14 (e : Evidence) :
    review check_9df1f1e7481e_14 e = .missing ↔ gap check_9df1f1e7481e_14 e :=
  gap_iff check_9df1f1e7481e_14 e
example : tests check_9df1f1e7481e_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十四条（节选）　国有独资企业及国有控股企业应当制定促进科技成果转化的规章制度，
制定文件
-/
def check_47414119b925_24 : Rule := ⟨.formulate, "国有独资企业及国有控股企业", "促进科技成果转化的规章制度"⟩
theorem rule_47414119b925_24 (e : Evidence) :
    review check_47414119b925_24 e = .missing ↔ gap check_47414119b925_24 e :=
  gap_iff check_47414119b925_24 e
example : tests check_47414119b925_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第十五条（节选）　农民专业合作社应当建立健全农产品生产、销售等质量安全管理制度。
建立与健全事项
-/
def check_f303f6afd141_15 : Rule := ⟨.both, "农民专业合作社", "农产品生产、销售等质量安全管理制度"⟩
theorem rule_f303f6afd141_15 (e : Evidence) :
    review check_f303f6afd141_15 e = .missing ↔ gap check_f303f6afd141_15 e :=
  gap_iff check_f303f6afd141_15 e
example : tests check_f303f6afd141_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第八条（节选）　教育行政部门和政府教育督导机构应当将国家通用语言文字工作纳入评估、督导内容。
纳入或列入事项
-/
def check_113011d98c25_8 : Rule := ⟨.includeIn "评估、督导内容", "教育行政部门和政府教育督导机构", "国家通用语言文字工作"⟩
theorem rule_113011d98c25_8 (e : Evidence) :
    review check_113011d98c25_8 e = .missing ↔ gap check_113011d98c25_8 e :=
  gap_iff check_113011d98c25_8 e
example : tests check_113011d98c25_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十六条（节选）　新闻出版行政部门应当将国家通用语言文字的使用纳入出版物编校、质量考核和年度检查的内容，
纳入或列入事项
-/
def check_113011d98c25_16 : Rule := ⟨.includeIn "出版物编校、质量考核和年度检查的内容", "新闻出版行政部门", "国家通用语言文字的使用"⟩
theorem rule_113011d98c25_16 (e : Evidence) :
    review check_113011d98c25_16 e = .missing ↔ gap check_113011d98c25_16 e :=
  gap_iff check_113011d98c25_16 e
example : tests check_113011d98c25_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十五条（节选）　县级以上人民政府应当建立耕地占补平衡部门协调机制，
建立或设立事项
-/
def check_291b9d3cfd4d_15 : Rule := ⟨.establish, "县级以上人民政府", "耕地占补平衡部门协调机制"⟩
theorem rule_291b9d3cfd4d_15 (e : Evidence) :
    review check_291b9d3cfd4d_15 e = .missing ↔ gap check_291b9d3cfd4d_15 e :=
  gap_iff check_291b9d3cfd4d_15 e
example : tests check_291b9d3cfd4d_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第四条（节选）　城市、县城、镇、乡应当制定城市规划、县城规划、镇规划、乡规划。
制定文件
-/
def check_b1c5fb2e22f5_4 : Rule := ⟨.formulate, "城市、县城、镇、乡", "城市规划、县城规划、镇规划、乡规划"⟩
theorem rule_b1c5fb2e22f5_4 (e : Evidence) :
    review check_b1c5fb2e22f5_4 e = .missing ↔ gap check_b1c5fb2e22f5_4 e :=
  gap_iff check_b1c5fb2e22f5_4 e
example : tests check_b1c5fb2e22f5_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第五条（节选）　县级以上人民政府应当将城乡规划的编制和管理经费纳入本级财政预算；
纳入或列入事项
-/
def check_b1c5fb2e22f5_5 : Rule := ⟨.includeIn "本级财政预算", "县级以上人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_b1c5fb2e22f5_5 (e : Evidence) :
    review check_b1c5fb2e22f5_5 e = .missing ↔ gap check_b1c5fb2e22f5_5 e :=
  gap_iff check_b1c5fb2e22f5_5 e
example : tests check_b1c5fb2e22f5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十五条（节选）　县级以上地方各级人民政府与同级总工会、政府有关部门与相应的产业工会应当建立联席会议制度，
建立或设立事项
-/
def check_5b42be4ab311_25 : Rule := ⟨.establish, "县级以上地方各级人民政府与同级总工会、政府有关部门与相应的产业工会", "联席会议制度"⟩
theorem rule_5b42be4ab311_25 (e : Evidence) :
    review check_5b42be4ab311_25 e = .missing ↔ gap check_5b42be4ab311_25 e :=
  gap_iff check_5b42be4ab311_25 e
example : tests check_5b42be4ab311_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国慈善法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6c636190ff9
原文节选
第二条（节选）　省人民政府民政部门应当建立慈善综合指标评价体系和区域慈善指数发布制度，
建立或设立事项
-/
def check_6cf3778b243e_2 : Rule := ⟨.establish, "省人民政府民政部门", "慈善综合指标评价体系和区域慈善指数发布制度"⟩
theorem rule_6cf3778b243e_2 (e : Evidence) :
    review check_6cf3778b243e_2 e = .missing ↔ gap check_6cf3778b243e_2 e :=
  gap_iff check_6cf3778b243e_2 e
example : tests check_6cf3778b243e_2 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第七条（节选）　学校、幼儿园应当建立教师家访和家长会议制度，
建立或设立事项
-/
def check_b35fcc6b4aaa_7 : Rule := ⟨.establish, "学校、幼儿园", "教师家访和家长会议制度"⟩
theorem rule_b35fcc6b4aaa_7 (e : Evidence) :
    review check_b35fcc6b4aaa_7 e = .missing ↔ gap check_b35fcc6b4aaa_7 e :=
  gap_iff check_b35fcc6b4aaa_7 e
example : tests check_b35fcc6b4aaa_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第二十九条（节选）　学校、幼儿园应当建立预防、报告、处置性侵害、性骚扰工作机制，
建立或设立事项
-/
def check_b35fcc6b4aaa_29 : Rule := ⟨.establish, "学校、幼儿园", "预防、报告、处置性侵害、性骚扰工作机制"⟩
theorem rule_b35fcc6b4aaa_29 (e : Evidence) :
    review check_b35fcc6b4aaa_29 e = .missing ↔ gap check_b35fcc6b4aaa_29 e :=
  gap_iff check_b35fcc6b4aaa_29 e
example : tests check_b35fcc6b4aaa_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二条（节选）　县级以上人民政府应当将残疾人事业纳入国民经济和社会发展规划；
纳入或列入事项
-/
def check_8ff6bb81b949_2 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "残疾人事业"⟩
theorem rule_8ff6bb81b949_2 (e : Evidence) :
    review check_8ff6bb81b949_2 e = .missing ↔ gap check_8ff6bb81b949_2 e :=
  gap_iff check_8ff6bb81b949_2 e
example : tests check_8ff6bb81b949_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第三十八条（节选）　省人民政府有关部门、辖有自治县的市的人民政府应当制定实施本规定的具体措施。
制定文件
-/
def check_643b93908dd5_38 : Rule := ⟨.formulate, "省人民政府有关部门、辖有自治县的市的人民政府", "实施本规定的具体措施"⟩
theorem rule_643b93908dd5_38 (e : Evidence) :
    review check_643b93908dd5_38 e = .missing ↔ gap check_643b93908dd5_38 e :=
  gap_iff check_643b93908dd5_38 e
example : tests check_643b93908dd5_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第二十四条（节选）　各级气象主管机构应当建立气候资源开发利用决策咨询体系，
建立或设立事项
-/
def check_33a8cb61dc35_24 : Rule := ⟨.establish, "各级气象主管机构", "气候资源开发利用决策咨询体系"⟩
theorem rule_33a8cb61dc35_24 (e : Evidence) :
    review check_33a8cb61dc35_24 e = .missing ↔ gap check_33a8cb61dc35_24 e :=
  gap_iff check_33a8cb61dc35_24 e
example : tests check_33a8cb61dc35_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十二条（节选）　血站应当建立对有易感染经血液传播疾病危险行为的献血者献血后的报告制度和献血淘汰制度。
建立或设立事项
-/
def check_47a5c4ea0190_12 : Rule := ⟨.establish, "血站", "对有易感染经血液传播疾病危险行为的献血者献血后的报告制度和献血淘汰制度"⟩
theorem rule_47a5c4ea0190_12 (e : Evidence) :
    review check_47a5c4ea0190_12 e = .missing ↔ gap check_47a5c4ea0190_12 e :=
  gap_iff check_47a5c4ea0190_12 e
example : tests check_47a5c4ea0190_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三十三条（节选）　血站应当建立健全财务管理制度，
建立与健全事项
-/
def check_47a5c4ea0190_33 : Rule := ⟨.both, "血站", "财务管理制度"⟩
theorem rule_47a5c4ea0190_33 (e : Evidence) :
    review check_47a5c4ea0190_33 e = .missing ↔ gap check_47a5c4ea0190_33 e :=
  gap_iff check_47a5c4ea0190_33 e
example : tests check_47a5c4ea0190_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第二十四条（节选）　学校、幼儿园应当将火灾、中毒、传染性疾病、交通事故、洪水、地震、溺水、触电、烧伤等应急知识纳入教学内容，
纳入或列入事项
-/
def check_29affa43c86a_24 : Rule := ⟨.includeIn "教学内容", "学校、幼儿园", "火灾、中毒、传染性疾病、交通事故、洪水、地震、溺水、触电、烧伤等应急知识"⟩
theorem rule_29affa43c86a_24 (e : Evidence) :
    review check_29affa43c86a_24 e = .missing ↔ gap check_29affa43c86a_24 e :=
  gap_iff check_29affa43c86a_24 e
example : tests check_29affa43c86a_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第三条（节选）　县级以上人民政府应当将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划；
纳入或列入事项
-/
def check_026da5afed9f_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上人民政府", "非物质文化遗产保护、保存工作"⟩
theorem rule_026da5afed9f_3 (e : Evidence) :
    review check_026da5afed9f_3 e = .missing ↔ gap check_026da5afed9f_3 e :=
  gap_iff check_026da5afed9f_3 e
example : tests check_026da5afed9f_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十二条（节选）　县级以上人民政府有关部门、国有金融机构、国有企业事业组织、社会团体应当建立健全内部审计制度。
建立与健全事项
-/
def check_eea4adf1c38c_22 : Rule := ⟨.both, "县级以上人民政府有关部门、国有金融机构、国有企业事业组织、社会团体", "内部审计制度"⟩
theorem rule_eea4adf1c38c_22 (e : Evidence) :
    review check_eea4adf1c38c_22 e = .missing ↔ gap check_eea4adf1c38c_22 e :=
  gap_iff check_eea4adf1c38c_22 e
example : tests check_eea4adf1c38c_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第十九条（节选）　幼儿园、中小学等学校应当建立健全家庭教育指导工作制度，
建立与健全事项
-/
def check_1a7c0d9fe3ff_19 : Rule := ⟨.both, "幼儿园、中小学等学校", "家庭教育指导工作制度"⟩
theorem rule_1a7c0d9fe3ff_19 (e : Evidence) :
    review check_1a7c0d9fe3ff_19 e = .missing ↔ gap check_1a7c0d9fe3ff_19 e :=
  gap_iff check_1a7c0d9fe3ff_19 e
example : tests check_1a7c0d9fe3ff_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十一条（节选）　对崀山风景名胜区地貌资源应当制定保护措施，
制定文件
-/
def check_a7a7aa1d3ac1_11 : Rule := ⟨.formulate, "对崀山风景名胜区地貌资源", "保护措施"⟩
theorem rule_a7a7aa1d3ac1_11 (e : Evidence) :
    review check_a7a7aa1d3ac1_11 e = .missing ↔ gap check_a7a7aa1d3ac1_11 e :=
  gap_iff check_a7a7aa1d3ac1_11 e
example : tests check_a7a7aa1d3ac1_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第十二条（节选）　省人民政府工业和信息化、发展和改革等产业主管部门应当制定开发区产业指导目录，
制定文件
-/
def check_119c4f63454a_12 : Rule := ⟨.formulate, "省人民政府工业和信息化、发展和改革等产业主管部门", "开发区产业指导目录"⟩
theorem rule_119c4f63454a_12 (e : Evidence) :
    review check_119c4f63454a_12 e = .missing ↔ gap check_119c4f63454a_12 e :=
  gap_iff check_119c4f63454a_12 e
example : tests check_119c4f63454a_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第十九条（节选）　开发区所在地县级以上人民政府及其有关部门应当建立健全开发区项目帮办代办工作机制，
建立与健全事项
-/
def check_119c4f63454a_19 : Rule := ⟨.both, "开发区所在地县级以上人民政府及其有关部门", "开发区项目帮办代办工作机制"⟩
theorem rule_119c4f63454a_19 (e : Evidence) :
    review check_119c4f63454a_19 e = .missing ↔ gap check_119c4f63454a_19 e :=
  gap_iff check_119c4f63454a_19 e
example : tests check_119c4f63454a_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第二十一条（节选）　开发区应当建立健全国有闲置资产盘活机制，
建立与健全事项
-/
def check_119c4f63454a_21 : Rule := ⟨.both, "开发区", "国有闲置资产盘活机制"⟩
theorem rule_119c4f63454a_21 (e : Evidence) :
    review check_119c4f63454a_21 e = .missing ↔ gap check_119c4f63454a_21 e :=
  gap_iff check_119c4f63454a_21 e
example : tests check_119c4f63454a_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第九条（节选）　省、设区的市、自治州、革命老区县（市、区）人民政府发展和改革、扶贫、交通、水利、农业、林业、教育、卫生、科技、旅游、文物等行政主管部门应当将扶持革命老区贫困地区经济社会发展纳入本部门的工作计划，
纳入或列入事项
-/
def check_6e03cfe2ca23_9 : Rule := ⟨.includeIn "本部门的工作计划", "省、设区的市、自治州、革命老区县（市、区）人民政府发展和改革、扶贫、交通、水利、农业、林业、教育、卫生、科技、旅游、文物等行政主管部门", "扶持革命老区贫困地区经济社会发展"⟩
theorem rule_6e03cfe2ca23_9 (e : Evidence) :
    review check_6e03cfe2ca23_9 e = .missing ↔ gap check_6e03cfe2ca23_9 e :=
  gap_iff check_6e03cfe2ca23_9 e
example : tests check_6e03cfe2ca23_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十三条（节选）　散装水泥、预拌混凝土、预拌砂浆、水泥制品生产企业，应当建立健全产品质量控制体系，
建立与健全事项
-/
def check_b23c350477b5_13 : Rule := ⟨.both, "散装水泥、预拌混凝土、预拌砂浆、水泥制品生产企业，", "产品质量控制体系"⟩
theorem rule_b23c350477b5_13 (e : Evidence) :
    review check_b23c350477b5_13 e = .missing ↔ gap check_b23c350477b5_13 e :=
  gap_iff check_b23c350477b5_13 e
example : tests check_b23c350477b5_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第十条（节选）　本省应当完善统一的数据资源体系，
健全或完善事项
-/
def check_466adab482f1_10 : Rule := ⟨.improve, "本省", "统一的数据资源体系"⟩
theorem rule_466adab482f1_10 (e : Evidence) :
    review check_466adab482f1_10 e = .missing ↔ gap check_466adab482f1_10 e :=
  gap_iff check_466adab482f1_10 e
example : tests check_466adab482f1_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第四条（节选）　县级以上人民政府统一领导、协调本行政区域内林产品质量安全工作，应当将林产品质量安全管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_476285bee129_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上人民政府统一领导、协调本行政区域内林产品质量安全工作，", "林产品质量安全管理工作"⟩
theorem rule_476285bee129_4 (e : Evidence) :
    review check_476285bee129_4 e = .missing ↔ gap check_476285bee129_4 e :=
  gap_iff check_476285bee129_4 e
example : tests check_476285bee129_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第五条（节选）　机场所在地县级以上人民政府应当将机场总体规划纳入土地利用总体规划和城乡规划，
纳入或列入事项
-/
def check_98fe292538e0_5 : Rule := ⟨.includeIn "土地利用总体规划和城乡规划", "机场所在地县级以上人民政府", "机场总体规划"⟩
theorem rule_98fe292538e0_5 (e : Evidence) :
    review check_98fe292538e0_5 e = .missing ↔ gap check_98fe292538e0_5 e :=
  gap_iff check_98fe292538e0_5 e
example : tests check_98fe292538e0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第十条（节选）　干旱、高温、寒潮、低温、连阴雨、霜冻、冰雹、大风灾害易发区域县级人民政府、有关部门和单位应当建立健全农业安全气象监测预警系统，
建立与健全事项
-/
def check_079f02ecaa64_10 : Rule := ⟨.both, "干旱、高温、寒潮、低温、连阴雨、霜冻、冰雹、大风灾害易发区域县级人民政府、有关部门和单位", "农业安全气象监测预警系统"⟩
theorem rule_079f02ecaa64_10 (e : Evidence) :
    review check_079f02ecaa64_10 e = .missing ↔ gap check_079f02ecaa64_10 e :=
  gap_iff check_079f02ecaa64_10 e
example : tests check_079f02ecaa64_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第三十三条（节选）　河道采（运）砂生产经营业主是采（运）砂安全生产责任主体，应当建立健全安全生产责任制度，
建立与健全事项
-/
def check_21f949f58c39_33 : Rule := ⟨.both, "河道采（运）砂生产经营业主是采（运）砂安全生产责任主体，", "安全生产责任制度"⟩
theorem rule_21f949f58c39_33 (e : Evidence) :
    review check_21f949f58c39_33 e = .missing ↔ gap check_21f949f58c39_33 e :=
  gap_iff check_21f949f58c39_33 e
example : tests check_21f949f58c39_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第九条（节选）　湖区市、县（市、区）人民政府及其有关部门应当建立健全突发环境事件应急响应联动机制，
建立与健全事项
-/
def check_d5d34d1941fb_9 : Rule := ⟨.both, "湖区市、县（市、区）人民政府及其有关部门", "突发环境事件应急响应联动机制"⟩
theorem rule_d5d34d1941fb_9 (e : Evidence) :
    review check_d5d34d1941fb_9 e = .missing ↔ gap check_d5d34d1941fb_9 e :=
  gap_iff check_d5d34d1941fb_9 e
example : tests check_d5d34d1941fb_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第十条（节选）　省、湖区市、县（市、区）人民政府应当将洞庭湖保护所需经费列入本级财政预算，
纳入或列入事项
-/
def check_d5d34d1941fb_10 : Rule := ⟨.includeIn "本级财政预算", "省、湖区市、县（市、区）人民政府", "洞庭湖保护所需经费"⟩
theorem rule_d5d34d1941fb_10 (e : Evidence) :
    review check_d5d34d1941fb_10 e = .missing ↔ gap check_d5d34d1941fb_10 e :=
  gap_iff check_d5d34d1941fb_10 e
example : tests check_d5d34d1941fb_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第十四条（节选）　湖区市、县（市、区）人民政府应当建立健全对破坏洞庭湖生态环境行为的举报制度，
建立与健全事项
-/
def check_d5d34d1941fb_14 : Rule := ⟨.both, "湖区市、县（市、区）人民政府", "对破坏洞庭湖生态环境行为的举报制度"⟩
theorem rule_d5d34d1941fb_14 (e : Evidence) :
    review check_d5d34d1941fb_14 e = .missing ↔ gap check_d5d34d1941fb_14 e :=
  gap_iff check_d5d34d1941fb_14 e
example : tests check_d5d34d1941fb_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二十三条（节选）　湖区市、县（市、区）人民政府生态环境主管部门应当建立洞庭湖工业污染源信息库。
建立或设立事项
-/
def check_d5d34d1941fb_23 : Rule := ⟨.establish, "湖区市、县（市、区）人民政府生态环境主管部门", "洞庭湖工业污染源信息库"⟩
theorem rule_d5d34d1941fb_23 (e : Evidence) :
    review check_d5d34d1941fb_23 e = .missing ↔ gap check_d5d34d1941fb_23 e :=
  gap_iff check_d5d34d1941fb_23 e
example : tests check_d5d34d1941fb_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第四十四条（节选）　省人民政府应当建立湖区绿色发展评估机制；
建立或设立事项
-/
def check_d5d34d1941fb_44 : Rule := ⟨.establish, "省人民政府", "湖区绿色发展评估机制"⟩
theorem rule_d5d34d1941fb_44 (e : Evidence) :
    review check_d5d34d1941fb_44 e = .missing ↔ gap check_d5d34d1941fb_44 e :=
  gap_iff check_d5d34d1941fb_44 e
example : tests check_d5d34d1941fb_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十九条（节选）　湘江流域新建、改建、扩建建设项目，应当制定节水方案，
制定文件
-/
def check_e44140fc931c_19 : Rule := ⟨.formulate, "湘江流域新建、改建、扩建建设项目，", "节水方案"⟩
theorem rule_e44140fc931c_19 (e : Evidence) :
    review check_e44140fc931c_19 e = .missing ↔ gap check_e44140fc931c_19 e :=
  gap_iff check_e44140fc931c_19 e
example : tests check_e44140fc931c_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第三十条（节选）　湘江流域县级以上人民政府水利、环境保护、卫生、城镇供水管理等部门应当建立健全水资源、水环境、城镇供水监测网络，
建立与健全事项
-/
def check_e44140fc931c_30 : Rule := ⟨.both, "湘江流域县级以上人民政府水利、环境保护、卫生、城镇供水管理等部门", "水资源、水环境、城镇供水监测网络"⟩
theorem rule_e44140fc931c_30 (e : Evidence) :
    review check_e44140fc931c_30 e = .missing ↔ gap check_e44140fc931c_30 e :=
  gap_iff check_e44140fc931c_30 e
example : tests check_e44140fc931c_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第五十五条（节选）　湘江流域建设项目占用水域的，建设单位应当编制占用水域影响评价报告，
编制文件
-/
def check_e44140fc931c_55 : Rule := ⟨.compile, "湘江流域建设项目占用水域的，建设单位", "占用水域影响评价报告"⟩
theorem rule_e44140fc931c_55 (e : Evidence) :
    review check_e44140fc931c_55 e = .missing ↔ gap check_e44140fc931c_55 e :=
  gap_iff check_e44140fc931c_55 e
example : tests check_e44140fc931c_55 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三十一条（节选）　湘江、洞庭湖等重点流域、区域有关设区的市、自治州和县（市、区）人民政府应当建立环境信息共享机制，
建立或设立事项
-/
def check_42e9a6b7bb1e_31 : Rule := ⟨.establish, "湘江、洞庭湖等重点流域、区域有关设区的市、自治州和县（市、区）人民政府", "环境信息共享机制"⟩
theorem rule_42e9a6b7bb1e_31 (e : Evidence) :
    review check_42e9a6b7bb1e_31 e = .missing ↔ gap check_42e9a6b7bb1e_31 e :=
  gap_iff check_42e9a6b7bb1e_31 e
example : tests check_42e9a6b7bb1e_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第十四条（节选）　生猪屠宰场所应当建立生猪产品质量追溯制度，
建立或设立事项
-/
def check_05bbd60d7081_14 : Rule := ⟨.establish, "生猪屠宰场所", "生猪产品质量追溯制度"⟩
theorem rule_05bbd60d7081_14 (e : Evidence) :
    review check_05bbd60d7081_14 e = .missing ↔ gap check_05bbd60d7081_14 e :=
  gap_iff check_05bbd60d7081_14 e
example : tests check_05bbd60d7081_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第九条（节选）　公安机关应当建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，
建立与健全事项
-/
def check_5972eb4140d5_9 : Rule := ⟨.both, "公安机关", "治安案件调解、道路交通事故损害赔偿争议调解等工作机制"⟩
theorem rule_5972eb4140d5_9 (e : Evidence) :
    review check_5972eb4140d5_9 e = .missing ↔ gap check_5972eb4140d5_9 e :=
  gap_iff check_5972eb4140d5_9 e
example : tests check_5972eb4140d5_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十条（节选）　人民法院应当建立健全诉讼与非诉讼衔接的矛盾纠纷多元预防化解机制，
建立与健全事项
-/
def check_5972eb4140d5_10 : Rule := ⟨.both, "人民法院", "诉讼与非诉讼衔接的矛盾纠纷多元预防化解机制"⟩
theorem rule_5972eb4140d5_10 (e : Evidence) :
    review check_5972eb4140d5_10 e = .missing ↔ gap check_5972eb4140d5_10 e :=
  gap_iff check_5972eb4140d5_10 e
example : tests check_5972eb4140d5_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第二十九条（节选）　人民法院应当完善知识产权案件立案、审判、执行等机制，
健全或完善事项
-/
def check_e35dfb48d30c_29 : Rule := ⟨.improve, "人民法院", "知识产权案件立案、审判、执行等机制"⟩
theorem rule_e35dfb48d30c_29 (e : Evidence) :
    review check_e35dfb48d30c_29 e = .missing ↔ gap check_e35dfb48d30c_29 e :=
  gap_iff check_e35dfb48d30c_29 e
example : tests check_e35dfb48d30c_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第三十六条（节选）　省人民政府及其有关部门应当建立以创新价值、能力、贡献为导向的评价体系，
建立或设立事项
-/
def check_93489db5f353_36 : Rule := ⟨.establish, "省人民政府及其有关部门", "以创新价值、能力、贡献为导向的评价体系"⟩
theorem rule_93489db5f353_36 (e : Evidence) :
    review check_93489db5f353_36 e = .missing ↔ gap check_93489db5f353_36 e :=
  gap_iff check_93489db5f353_36 e
example : tests check_93489db5f353_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第三十四条（节选）　干部教育培训机构应当将红色主题教育纳入教学必修课程，
纳入或列入事项
-/
def check_01b09441d620_34 : Rule := ⟨.includeIn "教学必修课程", "干部教育培训机构", "红色主题教育"⟩
theorem rule_01b09441d620_34 (e : Evidence) :
    review check_01b09441d620_34 e = .missing ↔ gap check_01b09441d620_34 e :=
  gap_iff check_01b09441d620_34 e
example : tests check_01b09441d620_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第九条（节选）　县级以上人民政府自然资源主管部门应当将绿色建筑发展规划中空间布局方面的内容纳入国土空间规划，
纳入或列入事项
-/
def check_373c4c22b665_9 : Rule := ⟨.includeIn "国土空间规划", "县级以上人民政府自然资源主管部门", "绿色建筑发展规划中空间布局方面的内容"⟩
theorem rule_373c4c22b665_9 (e : Evidence) :
    review check_373c4c22b665_9 e = .missing ↔ gap check_373c4c22b665_9 e :=
  gap_iff check_373c4c22b665_9 e
example : tests check_373c4c22b665_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第三十六条（节选）　省人民政府发展改革、工业和信息化、教育、人力资源社会保障、国有资产监督管理等部门应当建立健全产教融合型企业认证制度，
建立与健全事项
-/
def check_387dd6040a52_36 : Rule := ⟨.both, "省人民政府发展改革、工业和信息化、教育、人力资源社会保障、国有资产监督管理等部门", "产教融合型企业认证制度"⟩
theorem rule_387dd6040a52_36 (e : Evidence) :
    review check_387dd6040a52_36 e = .missing ↔ gap check_387dd6040a52_36 e :=
  gap_iff check_387dd6040a52_36 e
example : tests check_387dd6040a52_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二十一条（节选）　血防区的农业、水利、林业等工程项目，应当将有关血防工程及设施所需经费纳入项目预算，
纳入或列入事项
-/
def check_1d70a33be870_21 : Rule := ⟨.includeIn "项目预算", "血防区的农业、水利、林业等工程项目，", "有关血防工程及设施所需经费"⟩
theorem rule_1d70a33be870_21 (e : Evidence) :
    review check_1d70a33be870_21 e = .missing ↔ gap check_1d70a33be870_21 e :=
  gap_iff check_1d70a33be870_21 e
example : tests check_1d70a33be870_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三条（节选）　各级人民政府应当将邮政事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_02f218506635_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "各级人民政府", "邮政事业"⟩
theorem rule_02f218506635_3 (e : Evidence) :
    review check_02f218506635_3 e = .missing ↔ gap check_02f218506635_3 e :=
  gap_iff check_02f218506635_3 e
example : tests check_02f218506635_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第四十一条（节选）　邮政管理部门应当建立健全监督检查制度，
建立与健全事项
-/
def check_02f218506635_41 : Rule := ⟨.both, "邮政管理部门", "监督检查制度"⟩
theorem rule_02f218506635_41 (e : Evidence) :
    review check_02f218506635_41 e = .missing ↔ gap check_02f218506635_41 e :=
  gap_iff check_02f218506635_41 e
example : tests check_02f218506635_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第五条（节选）　长沙市、株洲市、湘潭市（以下简称长株潭三市）人民政府对本市自创区建设承担主体责任，应当建立工作责任制度，
建立或设立事项
-/
def check_92f6502760a3_5 : Rule := ⟨.establish, "长沙市、株洲市、湘潭市（以下简称长株潭三市）人民政府对本市自创区建设承担主体责任，", "工作责任制度"⟩
theorem rule_92f6502760a3_5 (e : Evidence) :
    review check_92f6502760a3_5 e = .missing ↔ gap check_92f6502760a3_5 e :=
  gap_iff check_92f6502760a3_5 e
example : tests check_92f6502760a3_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十五条（节选）　长株潭三市人民政府应当设立自创区建设专项资金，
建立或设立事项
-/
def check_92f6502760a3_25 : Rule := ⟨.establish, "长株潭三市人民政府", "自创区建设专项资金"⟩
theorem rule_92f6502760a3_25 (e : Evidence) :
    review check_92f6502760a3_25 e = .missing ↔ gap check_92f6502760a3_25 e :=
  gap_iff check_92f6502760a3_25 e
example : tests check_92f6502760a3_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第二十条（节选）　涉及绿心的各级人民政府应当建立政府主导、多元投入机制，
建立或设立事项
-/
def check_a82c2c0dc2e1_20 : Rule := ⟨.establish, "涉及绿心的各级人民政府", "政府主导、多元投入机制"⟩
theorem rule_a82c2c0dc2e1_20 (e : Evidence) :
    review check_a82c2c0dc2e1_20 e = .missing ↔ gap check_a82c2c0dc2e1_20 e :=
  gap_iff check_a82c2c0dc2e1_20 e
example : tests check_a82c2c0dc2e1_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第五条（节选）　中小学校应当将防雷知识纳入科普教育内容。
纳入或列入事项
-/
def check_b42ffe59787e_5 : Rule := ⟨.includeIn "科普教育内容", "中小学校", "防雷知识"⟩
theorem rule_b42ffe59787e_5 (e : Evidence) :
    review check_b42ffe59787e_5 e = .missing ↔ gap check_b42ffe59787e_5 e :=
  gap_iff check_b42ffe59787e_5 e
example : tests check_b42ffe59787e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第十八条（节选）　县级以上气象主管机构应当制定农村防雷设施建设规划，
制定文件
-/
def check_b42ffe59787e_18 : Rule := ⟨.formulate, "县级以上气象主管机构", "农村防雷设施建设规划"⟩
theorem rule_b42ffe59787e_18 (e : Evidence) :
    review check_b42ffe59787e_18 e = .missing ↔ gap check_b42ffe59787e_18 e :=
  gap_iff check_b42ffe59787e_18 e
example : tests check_b42ffe59787e_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十二条（节选）　接受捐赠的政府应当建立公示机制，
建立或设立事项
-/
def check_a3755dbfc8d0_12 : Rule := ⟨.establish, "接受捐赠的政府", "公示机制"⟩
theorem rule_a3755dbfc8d0_12 (e : Evidence) :
    review check_a3755dbfc8d0_12 e = .missing ↔ gap check_a3755dbfc8d0_12 e :=
  gap_iff check_a3755dbfc8d0_12 e
example : tests check_a3755dbfc8d0_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第四条（节选）　省、湘潭市、韶山市人民政府应当将韶山风景名胜区保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0810c7e216df_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、湘潭市、韶山市人民政府", "韶山风景名胜区保护工作"⟩
theorem rule_0810c7e216df_4 (e : Evidence) :
    review check_0810c7e216df_4 e = .missing ↔ gap check_0810c7e216df_4 e :=
  gap_iff check_0810c7e216df_4 e
example : tests check_0810c7e216df_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第三十一条（节选）　集中交易市场（含早市、夜市）的开办者、食品柜台的出租者、展销会的举办者、景区经营管理者等应当建立小作坊、小餐饮和食品摊贩的管理制度和档案；
建立或设立事项
-/
def check_8f5076f2d086_31 : Rule := ⟨.establish, "集中交易市场（含早市、夜市）的开办者、食品柜台的出租者、展销会的举办者、景区经营管理者等", "小作坊、小餐饮和食品摊贩的管理制度和档案"⟩
theorem rule_8f5076f2d086_31 (e : Evidence) :
    review check_8f5076f2d086_31 e = .missing ↔ gap check_8f5076f2d086_31 e :=
  gap_iff check_8f5076f2d086_31 e
example : tests check_8f5076f2d086_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第二十六条（节选）　县级以上人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_f37370784f9c_26 : Rule := ⟨.both, "县级以上人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_f37370784f9c_26 (e : Evidence) :
    review check_f37370784f9c_26 e = .missing ↔ gap check_f37370784f9c_26 e :=
  gap_iff check_f37370784f9c_26 e
example : tests check_f37370784f9c_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二十条（节选）　省人民政府应当设立高新技术创业风险投资扶持资金并制定管理办法。
建立或设立事项
-/
def check_416b856e0530_20 : Rule := ⟨.establish, "省人民政府", "高新技术创业风险投资扶持资金并制定管理办法"⟩
theorem rule_416b856e0530_20 (e : Evidence) :
    review check_416b856e0530_20 e = .missing ↔ gap check_416b856e0530_20 e :=
  gap_iff check_416b856e0530_20 e
example : tests check_416b856e0530_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第七条（节选）　省人民政府交通运输主管部门、公安机关交通管理部门和应急管理、卫生健康、消防救援、气象等部门，以及设区的市、自治州人民政府和高速公路经营者应当建立健全高速公路联勤联动工作机制，
建立与健全事项
-/
def check_d85874de50f2_7 : Rule := ⟨.both, "省人民政府交通运输主管部门、公安机关交通管理部门和应急管理、卫生健康、消防救援、气象等部门，以及设区的市、自治州人民政府和高速公路经营者", "高速公路联勤联动工作机制"⟩
theorem rule_d85874de50f2_7 (e : Evidence) :
    review check_d85874de50f2_7 e = .missing ↔ gap check_d85874de50f2_7 e :=
  gap_iff check_d85874de50f2_7 e
example : tests check_d85874de50f2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
