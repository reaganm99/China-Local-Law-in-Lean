import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第五条（节选）　市、区人民政府应当将中小学、幼儿园规划和建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2b08650ee011_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "中小学、幼儿园规划和建设"⟩
theorem rule_2b08650ee011_5 (e : Evidence) :
    review check_2b08650ee011_5 e = .missing ↔ gap check_2b08650ee011_5 e :=
  gap_iff check_2b08650ee011_5 e
example : tests check_2b08650ee011_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第十四条（节选）　国有及国有控股企业股东会（股东大会）应当建立健全企业经营业绩考核与管理者岗位履职评价制度，
建立与健全事项
-/
def check_7eb19cb50f17_14 : Rule := ⟨.both, "国有及国有控股企业股东会（股东大会）", "企业经营业绩考核与管理者岗位履职评价制度"⟩
theorem rule_7eb19cb50f17_14 (e : Evidence) :
    review check_7eb19cb50f17_14 e = .missing ↔ gap check_7eb19cb50f17_14 e :=
  gap_iff check_7eb19cb50f17_14 e
example : tests check_7eb19cb50f17_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第十八条（节选）　市、区人民政府应当建立国有资本经营预算制度，
建立或设立事项
-/
def check_7eb19cb50f17_18 : Rule := ⟨.establish, "市、区人民政府", "国有资本经营预算制度"⟩
theorem rule_7eb19cb50f17_18 (e : Evidence) :
    review check_7eb19cb50f17_18 e = .missing ↔ gap check_7eb19cb50f17_18 e :=
  gap_iff check_7eb19cb50f17_18 e
example : tests check_7eb19cb50f17_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四十条（节选）　管理中心和受委托银行应当建立住房公积金信息化管理运作系统，
建立或设立事项
-/
def check_3bb4f3e4859a_40 : Rule := ⟨.establish, "管理中心和受委托银行", "住房公积金信息化管理运作系统"⟩
theorem rule_3bb4f3e4859a_40 (e : Evidence) :
    review check_3bb4f3e4859a_40 e = .missing ↔ gap check_3bb4f3e4859a_40 e :=
  gap_iff check_3bb4f3e4859a_40 e
example : tests check_3bb4f3e4859a_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十四条（节选）　新建、改建、扩建建设项目需要取用水的，应当制定节水方案，
制定文件
-/
def check_489c86034bc0_14 : Rule := ⟨.formulate, "新建、改建、扩建建设项目需要取用水的，", "节水方案"⟩
theorem rule_489c86034bc0_14 (e : Evidence) :
    review check_489c86034bc0_14 e = .missing ↔ gap check_489c86034bc0_14 e :=
  gap_iff check_489c86034bc0_14 e
example : tests check_489c86034bc0_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当将中医药事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_afaf7c9fd468_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府和江北新区管理机构", "中医药事业"⟩
theorem rule_afaf7c9fd468_4 (e : Evidence) :
    review check_afaf7c9fd468_4 e = .missing ↔ gap check_afaf7c9fd468_4 e :=
  gap_iff check_afaf7c9fd468_4 e
example : tests check_afaf7c9fd468_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第十七条（节选）　中医医疗机构应当将中医药信息化建设纳入医院建设规划，
纳入或列入事项
-/
def check_afaf7c9fd468_17 : Rule := ⟨.includeIn "医院建设规划", "中医医疗机构", "中医药信息化建设"⟩
theorem rule_afaf7c9fd468_17 (e : Evidence) :
    review check_afaf7c9fd468_17 e = .missing ↔ gap check_afaf7c9fd468_17 e :=
  gap_iff check_afaf7c9fd468_17 e
example : tests check_afaf7c9fd468_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十五条（节选）　市、区人民政府和江北新区管理机构应当将中医药传承创新发展所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_afaf7c9fd468_35 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府和江北新区管理机构", "中医药传承创新发展所需经费"⟩
theorem rule_afaf7c9fd468_35 (e : Evidence) :
    review check_afaf7c9fd468_35 e = .missing ↔ gap check_afaf7c9fd468_35 e :=
  gap_iff check_afaf7c9fd468_35 e
example : tests check_afaf7c9fd468_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第四十五条（节选）　市场监督管理、农业农村、中医药等主管部门，应当建立跨部门综合监管机制，
建立或设立事项
-/
def check_afaf7c9fd468_45 : Rule := ⟨.establish, "市场监督管理、农业农村、中医药等主管部门，", "跨部门综合监管机制"⟩
theorem rule_afaf7c9fd468_45 (e : Evidence) :
    review check_afaf7c9fd468_45 e = .missing ↔ gap check_afaf7c9fd468_45 e :=
  gap_iff check_afaf7c9fd468_45 e
example : tests check_afaf7c9fd468_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四条（节选）　市、区人民政府应当编制科技发展规划，
编制文件
-/
def check_69fd8b4c0f87_4 : Rule := ⟨.compile, "市、区人民政府", "科技发展规划"⟩
theorem rule_69fd8b4c0f87_4 (e : Evidence) :
    review check_69fd8b4c0f87_4 e = .missing ↔ gap check_69fd8b4c0f87_4 e :=
  gap_iff check_69fd8b4c0f87_4 e
example : tests check_69fd8b4c0f87_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十七条（节选）　市、区人民政府应当制定技术转移人才的引进、培养规划和政策，
制定文件
-/
def check_69fd8b4c0f87_27 : Rule := ⟨.formulate, "市、区人民政府", "技术转移人才的引进、培养规划和政策"⟩
theorem rule_69fd8b4c0f87_27 (e : Evidence) :
    review check_69fd8b4c0f87_27 e = .missing ↔ gap check_69fd8b4c0f87_27 e :=
  gap_iff check_69fd8b4c0f87_27 e
example : tests check_69fd8b4c0f87_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十八条（节选）　有关行政部门应当完善科技人员考核评价和专业技术职务评聘制度，
健全或完善事项
-/
def check_69fd8b4c0f87_28 : Rule := ⟨.improve, "有关行政部门", "科技人员考核评价和专业技术职务评聘制度"⟩
theorem rule_69fd8b4c0f87_28 (e : Evidence) :
    review check_69fd8b4c0f87_28 e = .missing ↔ gap check_69fd8b4c0f87_28 e :=
  gap_iff check_69fd8b4c0f87_28 e
example : tests check_69fd8b4c0f87_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十九条（节选）　市、区人民政府及有关部门应当建立健全技术转移活动的评价、激励和服务机制，
建立与健全事项
-/
def check_69fd8b4c0f87_49 : Rule := ⟨.both, "市、区人民政府及有关部门", "技术转移活动的评价、激励和服务机制"⟩
theorem rule_69fd8b4c0f87_49 (e : Evidence) :
    review check_69fd8b4c0f87_49 e = .missing ↔ gap check_69fd8b4c0f87_49 e :=
  gap_iff check_69fd8b4c0f87_49 e
example : tests check_69fd8b4c0f87_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第四条（节选）　市、区、县人民政府应当将出租汽车客运纳入综合交通发展体系，
纳入或列入事项
-/
def check_ea838167428b_4 : Rule := ⟨.includeIn "综合交通发展体系", "市、区、县人民政府", "出租汽车客运"⟩
theorem rule_ea838167428b_4 (e : Evidence) :
    review check_ea838167428b_4 e = .missing ↔ gap check_ea838167428b_4 e :=
  gap_iff check_ea838167428b_4 e
example : tests check_ea838167428b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当将养老服务工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bec7f38206cb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府和江北新区管理机构", "养老服务工作"⟩
theorem rule_bec7f38206cb_4 (e : Evidence) :
    review check_bec7f38206cb_4 e = .missing ↔ gap check_bec7f38206cb_4 e :=
  gap_iff check_bec7f38206cb_4 e
example : tests check_bec7f38206cb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四十八条（节选）　市、区人民政府和江北新区管理机构应当建立健全政府购买养老服务制度，
建立与健全事项
-/
def check_bec7f38206cb_48 : Rule := ⟨.both, "市、区人民政府和江北新区管理机构", "政府购买养老服务制度"⟩
theorem rule_bec7f38206cb_48 (e : Evidence) :
    review check_bec7f38206cb_48 e = .missing ↔ gap check_bec7f38206cb_48 e :=
  gap_iff check_bec7f38206cb_48 e
example : tests check_bec7f38206cb_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五十七条（节选）　市、区人民政府和江北新区管理机构应当将养老服务工作纳入本级绩效考核体系，
纳入或列入事项
-/
def check_bec7f38206cb_57 : Rule := ⟨.includeIn "本级绩效考核体系", "市、区人民政府和江北新区管理机构", "养老服务工作"⟩
theorem rule_bec7f38206cb_57 (e : Evidence) :
    review check_bec7f38206cb_57 e = .missing ↔ gap check_bec7f38206cb_57 e :=
  gap_iff check_bec7f38206cb_57 e
example : tests check_bec7f38206cb_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十八条（节选）　开展区域协同立法，应当建立完善工作机制，
建立与健全事项
-/
def check_6e31a4b6b7a9_78 : Rule := ⟨.both, "开展区域协同立法，", "工作机制"⟩
theorem rule_6e31a4b6b7a9_78 (e : Evidence) :
    review check_6e31a4b6b7a9_78 e = .missing ↔ gap check_6e31a4b6b7a9_78 e :=
  gap_iff check_6e31a4b6b7a9_78 e
example : tests check_6e31a4b6b7a9_78 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第四十条（节选）　市场监管、商务等行政主管部门应当建立和完善市场信息公开查询制度，
建立与健全事项
-/
def check_6b0c94a089c5_40 : Rule := ⟨.both, "市场监管、商务等行政主管部门", "市场信息公开查询制度"⟩
theorem rule_6b0c94a089c5_40 (e : Evidence) :
    review check_6b0c94a089c5_40 e = .missing ↔ gap check_6b0c94a089c5_40 e :=
  gap_iff check_6b0c94a089c5_40 e
example : tests check_6b0c94a089c5_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十一条（节选）　市、区人民政府和江北新区管理机构应当将固体废物污染环境防治工作纳入国民经济和社会发展规划、国土空间规划、生态环境保护规划、生态环境基础设施建设规划，
纳入或列入事项
-/
def check_121b064c85d5_11 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划、生态环境保护规划、生态环境基础设施建设规划", "市、区人民政府和江北新区管理机构", "固体废物污染环境防治工作"⟩
theorem rule_121b064c85d5_11 (e : Evidence) :
    review check_121b064c85d5_11 e = .missing ↔ gap check_121b064c85d5_11 e :=
  gap_iff check_121b064c85d5_11 e
example : tests check_121b064c85d5_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十四条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当建立健全固体废物污染环境防治责任制度，
建立与健全事项
-/
def check_121b064c85d5_14 : Rule := ⟨.both, "产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，", "固体废物污染环境防治责任制度"⟩
theorem rule_121b064c85d5_14 (e : Evidence) :
    review check_121b064c85d5_14 e = .missing ↔ gap check_121b064c85d5_14 e :=
  gap_iff check_121b064c85d5_14 e
example : tests check_121b064c85d5_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十七条（节选）　农用薄膜生产者、经营者、回收网点、回收再利用企业等应当建立健全农用薄膜回收利用体系，
建立与健全事项
-/
def check_121b064c85d5_27 : Rule := ⟨.both, "农用薄膜生产者、经营者、回收网点、回收再利用企业等", "农用薄膜回收利用体系"⟩
theorem rule_121b064c85d5_27 (e : Evidence) :
    review check_121b064c85d5_27 e = .missing ↔ gap check_121b064c85d5_27 e :=
  gap_iff check_121b064c85d5_27 e
example : tests check_121b064c85d5_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十八条（节选）　农药生产者、经营者和回收网点应当建立管理台账，
建立或设立事项
-/
def check_121b064c85d5_28 : Rule := ⟨.establish, "农药生产者、经营者和回收网点", "管理台账"⟩
theorem rule_121b064c85d5_28 (e : Evidence) :
    review check_121b064c85d5_28 e = .missing ↔ gap check_121b064c85d5_28 e :=
  gap_iff check_121b064c85d5_28 e
example : tests check_121b064c85d5_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五十二条（节选）　市、区人民政府和江北新区管理机构应当将涉危险废物突发环境事件应急处置纳入政府应急响应体系，
纳入或列入事项
-/
def check_121b064c85d5_52 : Rule := ⟨.includeIn "政府应急响应体系", "市、区人民政府和江北新区管理机构", "涉危险废物突发环境事件应急处置"⟩
theorem rule_121b064c85d5_52 (e : Evidence) :
    review check_121b064c85d5_52 e = .missing ↔ gap check_121b064c85d5_52 e :=
  gap_iff check_121b064c85d5_52 e
example : tests check_121b064c85d5_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第五十一条（节选）　本市应当建立国土空间规划实施责任制和考核评价制度，
建立或设立事项
-/
def check_569a40208a01_51 : Rule := ⟨.establish, "本市", "国土空间规划实施责任制和考核评价制度"⟩
theorem rule_569a40208a01_51 (e : Evidence) :
    review check_569a40208a01_51 e = .missing ↔ gap check_569a40208a01_51 e :=
  gap_iff check_569a40208a01_51 e
example : tests check_569a40208a01_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三十四条（节选）　市地名主管部门应当建立历史地名评价体系，
建立或设立事项
-/
def check_607306b04582_34 : Rule := ⟨.establish, "市地名主管部门", "历史地名评价体系"⟩
theorem rule_607306b04582_34 (e : Evidence) :
    review check_607306b04582_34 e = .missing ↔ gap check_607306b04582_34 e :=
  gap_iff check_607306b04582_34 e
example : tests check_607306b04582_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第十条（节选）　各级财政应当将最低生活保障工作经费纳入年度部门预算，
纳入或列入事项
-/
def check_70a9780dd790_10 : Rule := ⟨.includeIn "年度部门预算", "各级财政", "最低生活保障工作经费"⟩
theorem rule_70a9780dd790_10 (e : Evidence) :
    review check_70a9780dd790_10 e = .missing ↔ gap check_70a9780dd790_10 e :=
  gap_iff check_70a9780dd790_10 e
example : tests check_70a9780dd790_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第五条（节选）　市、区、县人民政府应当完善政府负责、分工协作、规划先行、建管并重的城市治理工作机制，
健全或完善事项
-/
def check_d8a6dd6de064_5 : Rule := ⟨.improve, "市、区、县人民政府", "政府负责、分工协作、规划先行、建管并重的城市治理工作机制"⟩
theorem rule_d8a6dd6de064_5 (e : Evidence) :
    review check_d8a6dd6de064_5 e = .missing ↔ gap check_d8a6dd6de064_5 e :=
  gap_iff check_d8a6dd6de064_5 e
example : tests check_d8a6dd6de064_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十三条（节选）　城市管理行政执法部门、规划行政主管部门，区、县人民政府，街道办事处、镇人民政府应当建立查处违法建设地段责任制和日常巡查制度，
建立或设立事项
-/
def check_d8a6dd6de064_23 : Rule := ⟨.establish, "城市管理行政执法部门、规划行政主管部门，区、县人民政府，街道办事处、镇人民政府", "查处违法建设地段责任制和日常巡查制度"⟩
theorem rule_d8a6dd6de064_23 (e : Evidence) :
    review check_d8a6dd6de064_23 e = .missing ↔ gap check_d8a6dd6de064_23 e :=
  gap_iff check_d8a6dd6de064_23 e
example : tests check_d8a6dd6de064_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第五十六条（节选）　宾馆、饭店、餐馆以及机关、院校等单位应当建立餐厨垃圾收集处理情况台账，
建立或设立事项
-/
def check_d8a6dd6de064_56 : Rule := ⟨.establish, "宾馆、饭店、餐馆以及机关、院校等单位", "餐厨垃圾收集处理情况台账"⟩
theorem rule_d8a6dd6de064_56 (e : Evidence) :
    review check_d8a6dd6de064_56 e = .missing ↔ gap check_d8a6dd6de064_56 e :=
  gap_iff check_d8a6dd6de064_56 e
example : tests check_d8a6dd6de064_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十二条（节选）　市、区、县人民政府法制部门应当建立健全协管员证件管理制度。
建立与健全事项
-/
def check_d8a6dd6de064_62 : Rule := ⟨.both, "市、区、县人民政府法制部门", "协管员证件管理制度"⟩
theorem rule_d8a6dd6de064_62 (e : Evidence) :
    review check_d8a6dd6de064_62 e = .missing ↔ gap check_d8a6dd6de064_62 e :=
  gap_iff check_d8a6dd6de064_62 e
example : tests check_d8a6dd6de064_62 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第四条（节选）　市、区人民政府应当将城市绿化工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6b6011b9f5ed_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市绿化工作"⟩
theorem rule_6b6011b9f5ed_4 (e : Evidence) :
    review check_6b6011b9f5ed_4 e = .missing ↔ gap check_6b6011b9f5ed_4 e :=
  gap_iff check_6b6011b9f5ed_4 e
example : tests check_6b6011b9f5ed_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第五十条（节选）　市、区人民政府和江北新区管理机构应当制定农药、化肥减量计划和措施，
制定文件
-/
def check_7be9f2a3a457_50 : Rule := ⟨.formulate, "市、区人民政府和江北新区管理机构", "农药、化肥减量计划和措施"⟩
theorem rule_7be9f2a3a457_50 (e : Evidence) :
    review check_7be9f2a3a457_50 e = .missing ↔ gap check_7be9f2a3a457_50 e :=
  gap_iff check_7be9f2a3a457_50 e
example : tests check_7be9f2a3a457_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十八条（节选）　市、区人民政府应当将见义勇为人员就业纳入政府公共就业服务范围。
纳入或列入事项
-/
def check_7f7dfbdd987e_28 : Rule := ⟨.includeIn "政府公共就业服务范围", "市、区人民政府", "见义勇为人员就业"⟩
theorem rule_7f7dfbdd987e_28 (e : Evidence) :
    review check_7f7dfbdd987e_28 e = .missing ↔ gap check_7f7dfbdd987e_28 e :=
  gap_iff check_7f7dfbdd987e_28 e
example : tests check_7f7dfbdd987e_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十条（节选）　见义勇为基金会应当建立健全见义勇为基金的管理制度，
建立与健全事项
-/
def check_7f7dfbdd987e_40 : Rule := ⟨.both, "见义勇为基金会", "见义勇为基金的管理制度"⟩
theorem rule_7f7dfbdd987e_40 (e : Evidence) :
    review check_7f7dfbdd987e_40 e = .missing ↔ gap check_7f7dfbdd987e_40 e :=
  gap_iff check_7f7dfbdd987e_40 e
example : tests check_7f7dfbdd987e_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十一条（节选）　人力资源和社会保障行政主管部门应当将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围，
纳入或列入事项
-/
def check_b4f23f7b5c93_31 : Rule := ⟨.includeIn "劳动保障监察范围", "人力资源和社会保障行政主管部门", "招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为"⟩
theorem rule_b4f23f7b5c93_31 (e : Evidence) :
    review check_b4f23f7b5c93_31 e = .missing ↔ gap check_b4f23f7b5c93_31 e :=
  gap_iff check_b4f23f7b5c93_31 e
example : tests check_b4f23f7b5c93_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第四十二条（节选）　市、区人民政府和江北新区管理机构应当建立相应的安全生产资金保障机制，
建立或设立事项
-/
def check_6ccc1caf355f_42 : Rule := ⟨.establish, "市、区人民政府和江北新区管理机构", "相应的安全生产资金保障机制"⟩
theorem rule_6ccc1caf355f_42 (e : Evidence) :
    review check_6ccc1caf355f_42 e = .missing ↔ gap check_6ccc1caf355f_42 e :=
  gap_iff check_6ccc1caf355f_42 e
example : tests check_6ccc1caf355f_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第五十一条（节选）　市、区人民政府和江北新区管理机构应当将社会化应急救援纳入应急救援队伍体系，
纳入或列入事项
-/
def check_6ccc1caf355f_51 : Rule := ⟨.includeIn "应急救援队伍体系", "市、区人民政府和江北新区管理机构", "社会化应急救援"⟩
theorem rule_6ccc1caf355f_51 (e : Evidence) :
    review check_6ccc1caf355f_51 e = .missing ↔ gap check_6ccc1caf355f_51 e :=
  gap_iff check_6ccc1caf355f_51 e
example : tests check_6ccc1caf355f_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十九条（节选）　律师事务所应当建立健全薪酬福利保障体系，
建立与健全事项
-/
def check_b837f99564d0_39 : Rule := ⟨.both, "律师事务所", "薪酬福利保障体系"⟩
theorem rule_b837f99564d0_39 (e : Evidence) :
    review check_b837f99564d0_39 e = .missing ↔ gap check_b837f99564d0_39 e :=
  gap_iff check_b837f99564d0_39 e
example : tests check_b837f99564d0_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二十五条（节选）　学校、家庭和社会应当将培养青少年志愿服务意识纳入公民道德教育的范围。
纳入或列入事项
-/
def check_da3237635d9a_25 : Rule := ⟨.includeIn "公民道德教育的范围", "学校、家庭和社会", "培养青少年志愿服务意识"⟩
theorem rule_da3237635d9a_25 (e : Evidence) :
    review check_da3237635d9a_25 e = .missing ↔ gap check_da3237635d9a_25 e :=
  gap_iff check_da3237635d9a_25 e
example : tests check_da3237635d9a_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三十条（节选）　市、区人民政府应当建立房屋安全应急抢险救援组织体系，
建立或设立事项
-/
def check_6d2f56e34b06_30 : Rule := ⟨.establish, "市、区人民政府", "房屋安全应急抢险救援组织体系"⟩
theorem rule_6d2f56e34b06_30 (e : Evidence) :
    review check_6d2f56e34b06_30 e = .missing ↔ gap check_6d2f56e34b06_30 e :=
  gap_iff check_6d2f56e34b06_30 e
example : tests check_6d2f56e34b06_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第五十二条（节选）　镇人民政府、街道办事处应当建立农村房屋建设服务平台，
建立或设立事项
-/
def check_6d2f56e34b06_52 : Rule := ⟨.establish, "镇人民政府、街道办事处", "农村房屋建设服务平台"⟩
theorem rule_6d2f56e34b06_52 (e : Evidence) :
    review check_6d2f56e34b06_52 e = .missing ↔ gap check_6d2f56e34b06_52 e :=
  gap_iff check_6d2f56e34b06_52 e
example : tests check_6d2f56e34b06_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第二十七条（节选）　市科学技术行政部门应当建立社会化、专业化和网络化的技术交易服务体系，
建立或设立事项
-/
def check_6746d94ace10_27 : Rule := ⟨.establish, "市科学技术行政部门", "社会化、专业化和网络化的技术交易服务体系"⟩
theorem rule_6746d94ace10_27 (e : Evidence) :
    review check_6746d94ace10_27 e = .missing ↔ gap check_6746d94ace10_27 e :=
  gap_iff check_6746d94ace10_27 e
example : tests check_6746d94ace10_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第十一条（节选）　市审计机关应当制定社会审计机构、专业技术人员参与政府投资建设项目审计的程序和规范，
制定文件
-/
def check_b57331b048d5_11 : Rule := ⟨.formulate, "市审计机关", "社会审计机构、专业技术人员参与政府投资建设项目审计的程序和规范"⟩
theorem rule_b57331b048d5_11 (e : Evidence) :
    review check_b57331b048d5_11 e = .missing ↔ gap check_b57331b048d5_11 e :=
  gap_iff check_b57331b048d5_11 e
example : tests check_b57331b048d5_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十二条（节选）　地方国家档案馆应当建立档案信息网络和档案信息资源数据库。
建立或设立事项
-/
def check_9e9aaedc9ae2_22 : Rule := ⟨.establish, "地方国家档案馆", "档案信息网络和档案信息资源数据库"⟩
theorem rule_9e9aaedc9ae2_22 (e : Evidence) :
    review check_9e9aaedc9ae2_22 e = .missing ↔ gap check_9e9aaedc9ae2_22 e :=
  gap_iff check_9e9aaedc9ae2_22 e
example : tests check_9e9aaedc9ae2_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第八条（节选）　有林地区的县（区）人民政府、省级以上森林公园和风景名胜区应当建立专业森林消防队伍，
建立或设立事项
-/
def check_70f6535ed6b5_8 : Rule := ⟨.establish, "有林地区的县（区）人民政府、省级以上森林公园和风景名胜区", "专业森林消防队伍"⟩
theorem rule_70f6535ed6b5_8 (e : Evidence) :
    review check_70f6535ed6b5_8 e = .missing ↔ gap check_70f6535ed6b5_8 e :=
  gap_iff check_70f6535ed6b5_8 e
example : tests check_70f6535ed6b5_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十条（节选）　卫生健康行政主管部门和残疾人联合会应当建立出生实名登记、新生儿疾病和未成年人残疾筛查、残疾预防干预信息共享制度，
建立或设立事项
-/
def check_b6dd69a2af10_10 : Rule := ⟨.establish, "卫生健康行政主管部门和残疾人联合会", "出生实名登记、新生儿疾病和未成年人残疾筛查、残疾预防干预信息共享制度"⟩
theorem rule_b6dd69a2af10_10 (e : Evidence) :
    review check_b6dd69a2af10_10 e = .missing ↔ gap check_b6dd69a2af10_10 e :=
  gap_iff check_b6dd69a2af10_10 e
example : tests check_b6dd69a2af10_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十二条（节选）　市、区人民政府和江北新区管理机构应当将残疾人社区康复纳入社区公共服务体系，
纳入或列入事项
-/
def check_b6dd69a2af10_12 : Rule := ⟨.includeIn "社区公共服务体系", "市、区人民政府和江北新区管理机构", "残疾人社区康复"⟩
theorem rule_b6dd69a2af10_12 (e : Evidence) :
    review check_b6dd69a2af10_12 e = .missing ↔ gap check_b6dd69a2af10_12 e :=
  gap_iff check_b6dd69a2af10_12 e
example : tests check_b6dd69a2af10_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十六条（节选）　市、区人民政府和江北新区管理机构应当将残疾人教育纳入教育事业发展总体规划和教育发展评价考核体系，
纳入或列入事项
-/
def check_b6dd69a2af10_16 : Rule := ⟨.includeIn "教育事业发展总体规划和教育发展评价考核体系", "市、区人民政府和江北新区管理机构", "残疾人教育"⟩
theorem rule_b6dd69a2af10_16 (e : Evidence) :
    review check_b6dd69a2af10_16 e = .missing ↔ gap check_b6dd69a2af10_16 e :=
  gap_iff check_b6dd69a2af10_16 e
example : tests check_b6dd69a2af10_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十三条（节选）　市、区人民政府和江北新区管理机构及其有关行政主管部门应当将残疾人文化体育建设纳入本行政区域社会公共文化体育建设规划，
纳入或列入事项
-/
def check_b6dd69a2af10_33 : Rule := ⟨.includeIn "本行政区域社会公共文化体育建设规划", "市、区人民政府和江北新区管理机构及其有关行政主管部门", "残疾人文化体育建设"⟩
theorem rule_b6dd69a2af10_33 (e : Evidence) :
    review check_b6dd69a2af10_33 e = .missing ↔ gap check_b6dd69a2af10_33 e :=
  gap_iff check_b6dd69a2af10_33 e
example : tests check_b6dd69a2af10_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十四条（节选）　市、区人民政府和江北新区管理机构应当建立残疾人法律救助工作协调机制，
建立或设立事项
-/
def check_b6dd69a2af10_44 : Rule := ⟨.establish, "市、区人民政府和江北新区管理机构", "残疾人法律救助工作协调机制"⟩
theorem rule_b6dd69a2af10_44 (e : Evidence) :
    review check_b6dd69a2af10_44 e = .missing ↔ gap check_b6dd69a2af10_44 e :=
  gap_iff check_b6dd69a2af10_44 e
example : tests check_b6dd69a2af10_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十一条（节选）　工业和信息化、文化和旅游、通信管理等行政主管部门应当将无障碍信息建设纳入信息化建设规划，
纳入或列入事项
-/
def check_b6dd69a2af10_51 : Rule := ⟨.includeIn "信息化建设规划", "工业和信息化、文化和旅游、通信管理等行政主管部门", "无障碍信息建设"⟩
theorem rule_b6dd69a2af10_51 (e : Evidence) :
    review check_b6dd69a2af10_51 e = .missing ↔ gap check_b6dd69a2af10_51 e :=
  gap_iff check_b6dd69a2af10_51 e
example : tests check_b6dd69a2af10_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当将民用建筑节能工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4ac63fd6c002_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府和江北新区管理机构", "民用建筑节能工作"⟩
theorem rule_4ac63fd6c002_4 (e : Evidence) :
    review check_4ac63fd6c002_4 e = .missing ↔ gap check_4ac63fd6c002_4 e :=
  gap_iff check_4ac63fd6c002_4 e
example : tests check_4ac63fd6c002_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第九条（节选）　市、区人民政府和江北新区管理机构应当将国有水库的运行管理、维修养护、人员基本费用、除险加固等经费纳入本级政府预算。
纳入或列入事项
-/
def check_92795730f937_9 : Rule := ⟨.includeIn "本级政府预算", "市、区人民政府和江北新区管理机构", "国有水库的运行管理、维修养护、人员基本费用、除险加固等经费"⟩
theorem rule_92795730f937_9 (e : Evidence) :
    review check_92795730f937_9 e = .missing ↔ gap check_92795730f937_9 e :=
  gap_iff check_92795730f937_9 e
example : tests check_92795730f937_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第四条（节选）　市、区人民政府应当将水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ef787242ea2c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "水环境保护工作"⟩
theorem rule_ef787242ea2c_4 (e : Evidence) :
    review check_ef787242ea2c_4 e = .missing ↔ gap check_ef787242ea2c_4 e :=
  gap_iff check_ef787242ea2c_4 e
example : tests check_ef787242ea2c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十一条（节选）　市、区人民政府应当建立节水减污机制，
建立或设立事项
-/
def check_ef787242ea2c_11 : Rule := ⟨.establish, "市、区人民政府", "节水减污机制"⟩
theorem rule_ef787242ea2c_11 (e : Evidence) :
    review check_ef787242ea2c_11 e = .missing ↔ gap check_ef787242ea2c_11 e :=
  gap_iff check_ef787242ea2c_11 e
example : tests check_ef787242ea2c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第四条（节选）　市人民政府、江宁区人民政府应当将汤山旅游资源保护和管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4e05b612cca1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、江宁区人民政府", "汤山旅游资源保护和管理"⟩
theorem rule_4e05b612cca1_4 (e : Evidence) :
    review check_4e05b612cca1_4 e = .missing ↔ gap check_4e05b612cca1_4 e :=
  gap_iff check_4e05b612cca1_4 e
example : tests check_4e05b612cca1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第五条（节选）　市、区人民政府和江北新区管理机构应当将流动人口的发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7554387f4172_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府和江北新区管理机构", "流动人口的发展"⟩
theorem rule_7554387f4172_5 (e : Evidence) :
    review check_7554387f4172_5 e = .missing ↔ gap check_7554387f4172_5 e :=
  gap_iff check_7554387f4172_5 e
example : tests check_7554387f4172_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第八条（节选）　市、区人民政府和江北新区管理机构应当建立以村（居）民委员会为基础的流动人口服务管理体系，
建立或设立事项
-/
def check_7554387f4172_8 : Rule := ⟨.establish, "市、区人民政府和江北新区管理机构", "以村（居）民委员会为基础的流动人口服务管理体系"⟩
theorem rule_7554387f4172_8 (e : Evidence) :
    review check_7554387f4172_8 e = .missing ↔ gap check_7554387f4172_8 e :=
  gap_iff check_7554387f4172_8 e
example : tests check_7554387f4172_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十八条（节选）　市、区人民政府和江北新区管理机构以及有关部门应当将消防基础设施建设项目纳入市、区重点项目，
纳入或列入事项
-/
def check_46663b52e1c9_28 : Rule := ⟨.includeIn "市、区重点项目", "市、区人民政府和江北新区管理机构以及有关部门", "消防基础设施建设项目"⟩
theorem rule_46663b52e1c9_28 (e : Evidence) :
    review check_46663b52e1c9_28 e = .missing ↔ gap check_46663b52e1c9_28 e :=
  gap_iff check_46663b52e1c9_28 e
example : tests check_46663b52e1c9_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第三条（节选）　市、区人民政府和江北新区管理机构应当把渔业资源保护和利用纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1e05d82c6c55_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府和江北新区管理机构", "渔业资源保护和利用"⟩
theorem rule_1e05d82c6c55_3 (e : Evidence) :
    review check_1e05d82c6c55_3 e = .missing ↔ gap check_1e05d82c6c55_3 e :=
  gap_iff check_1e05d82c6c55_3 e
example : tests check_1e05d82c6c55_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十五条（节选）　市、区人民政府和江北新区管理机构应当建立湿地执法协作机制，
建立或设立事项
-/
def check_917950f65257_35 : Rule := ⟨.establish, "市、区人民政府和江北新区管理机构", "湿地执法协作机制"⟩
theorem rule_917950f65257_35 (e : Evidence) :
    review check_917950f65257_35 e = .missing ↔ gap check_917950f65257_35 e :=
  gap_iff check_917950f65257_35 e
example : tests check_917950f65257_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第六条（节选）　燃气经营者和非居民用户应当将燃气安全纳入本单位的安全生产管理工作，
纳入或列入事项
-/
def check_13a148e8e314_6 : Rule := ⟨.includeIn "本单位的安全生产管理工作", "燃气经营者和非居民用户", "燃气安全"⟩
theorem rule_13a148e8e314_6 (e : Evidence) :
    review check_13a148e8e314_6 e = .missing ↔ gap check_13a148e8e314_6 e :=
  gap_iff check_13a148e8e314_6 e
example : tests check_13a148e8e314_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第二十一条（节选）　城市商业综合体、商品交易市场等人员密集场所的产权单位、物业服务人应当建立健全燃气安全管理制度和可燃气体报警监控预警机制，
建立与健全事项
-/
def check_13a148e8e314_21 : Rule := ⟨.both, "城市商业综合体、商品交易市场等人员密集场所的产权单位、物业服务人", "燃气安全管理制度和可燃气体报警监控预警机制"⟩
theorem rule_13a148e8e314_21 (e : Evidence) :
    review check_13a148e8e314_21 e = .missing ↔ gap check_13a148e8e314_21 e :=
  gap_iff check_13a148e8e314_21 e
example : tests check_13a148e8e314_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第五条（节选）　市、区人民政府和江北新区管理机构应当建立献血工作联席会议制度，
建立或设立事项
-/
def check_64ce80d6b047_5 : Rule := ⟨.establish, "市、区人民政府和江北新区管理机构", "献血工作联席会议制度"⟩
theorem rule_64ce80d6b047_5 (e : Evidence) :
    review check_64ce80d6b047_5 e = .missing ↔ gap check_64ce80d6b047_5 e :=
  gap_iff check_64ce80d6b047_5 e
example : tests check_64ce80d6b047_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第二十三条（节选）　血站、医疗机构应当建立献血者信息保密制度，
建立或设立事项
-/
def check_64ce80d6b047_23 : Rule := ⟨.establish, "血站、医疗机构", "献血者信息保密制度"⟩
theorem rule_64ce80d6b047_23 (e : Evidence) :
    review check_64ce80d6b047_23 e = .missing ↔ gap check_64ce80d6b047_23 e :=
  gap_iff check_64ce80d6b047_23 e
example : tests check_64ce80d6b047_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第四条（节选）　市人民政府应当将景区的保护和管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9cf3b30dee67_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府", "景区的保护和管理"⟩
theorem rule_9cf3b30dee67_4 (e : Evidence) :
    review check_9cf3b30dee67_4 e = .missing ↔ gap check_9cf3b30dee67_4 e :=
  gap_iff check_9cf3b30dee67_4 e
example : tests check_9cf3b30dee67_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十条（节选）　城市管理行政主管部门应当制定生活垃圾源头减量和分类宣传教育计划，
制定文件
-/
def check_ed9d801dc2e4_10 : Rule := ⟨.formulate, "城市管理行政主管部门", "生活垃圾源头减量和分类宣传教育计划"⟩
theorem rule_ed9d801dc2e4_10 (e : Evidence) :
    review check_ed9d801dc2e4_10 e = .missing ↔ gap check_ed9d801dc2e4_10 e :=
  gap_iff check_ed9d801dc2e4_10 e
example : tests check_ed9d801dc2e4_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第二十六条（节选）　镇人民政府、街道办事处应当制定生活垃圾定时定点集中投放实施计划，
制定文件
-/
def check_ed9d801dc2e4_26 : Rule := ⟨.formulate, "镇人民政府、街道办事处", "生活垃圾定时定点集中投放实施计划"⟩
theorem rule_ed9d801dc2e4_26 (e : Evidence) :
    review check_ed9d801dc2e4_26 e = .missing ↔ gap check_ed9d801dc2e4_26 e :=
  gap_iff check_ed9d801dc2e4_26 e
example : tests check_ed9d801dc2e4_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十一条（节选）　公务员管理等相关部门应当将信用知识纳入领导干部和机关工作人员培训课程，
纳入或列入事项
-/
def check_515e0fb155dc_11 : Rule := ⟨.includeIn "领导干部和机关工作人员培训课程", "公务员管理等相关部门", "信用知识"⟩
theorem rule_515e0fb155dc_11 (e : Evidence) :
    review check_515e0fb155dc_11 e = .missing ↔ gap check_515e0fb155dc_11 e :=
  gap_iff check_515e0fb155dc_11 e
example : tests check_515e0fb155dc_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十三条（节选）　市场主体应当建立内部治理机制和信用风险防范机制，
建立或设立事项
-/
def check_515e0fb155dc_13 : Rule := ⟨.establish, "市场主体", "内部治理机制和信用风险防范机制"⟩
theorem rule_515e0fb155dc_13 (e : Evidence) :
    review check_515e0fb155dc_13 e = .missing ↔ gap check_515e0fb155dc_13 e :=
  gap_iff check_515e0fb155dc_13 e
example : tests check_515e0fb155dc_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第二十四条（节选）　国家机关应当建立健全信访工作制度，
建立与健全事项
-/
def check_5567adcc145b_24 : Rule := ⟨.both, "国家机关", "信访工作制度"⟩
theorem rule_5567adcc145b_24 (e : Evidence) :
    review check_5567adcc145b_24 e = .missing ↔ gap check_5567adcc145b_24 e :=
  gap_iff check_5567adcc145b_24 e
example : tests check_5567adcc145b_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第四十八条（节选）　市、区人民政府和江北新区管理机构应当将物业管理纳入社区治理体系，
纳入或列入事项
-/
def check_5567adcc145b_48 : Rule := ⟨.includeIn "社区治理体系", "市、区人民政府和江北新区管理机构", "物业管理"⟩
theorem rule_5567adcc145b_48 (e : Evidence) :
    review check_5567adcc145b_48 e = .missing ↔ gap check_5567adcc145b_48 e :=
  gap_iff check_5567adcc145b_48 e
example : tests check_5567adcc145b_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第六条（节选）　市、区、县人民政府应当将科普工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f49981c16bb1_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区、县人民政府", "科普工作"⟩
theorem rule_f49981c16bb1_6 (e : Evidence) :
    review check_f49981c16bb1_6 e = .missing ↔ gap check_f49981c16bb1_6 e :=
  gap_iff check_f49981c16bb1_6 e
example : tests check_f49981c16bb1_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第三十四条（节选）　市、区、县人民政府应当将优秀科普作品、科普产品列入科技进步奖和社会科学优秀成果奖评选范围。
纳入或列入事项
-/
def check_f49981c16bb1_34 : Rule := ⟨.includeIn "科技进步奖和社会科学优秀成果奖评选范围", "市、区、县人民政府", "优秀科普作品、科普产品"⟩
theorem rule_f49981c16bb1_34 (e : Evidence) :
    review check_f49981c16bb1_34 e = .missing ↔ gap check_f49981c16bb1_34 e :=
  gap_iff check_f49981c16bb1_34 e
example : tests check_f49981c16bb1_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十六条（节选）　市、区人民政府和江北新区管理机构应当建立健全科技人才服务制度，
建立与健全事项
-/
def check_3287e27298cb_36 : Rule := ⟨.both, "市、区人民政府和江北新区管理机构", "科技人才服务制度"⟩
theorem rule_3287e27298cb_36 (e : Evidence) :
    review check_3287e27298cb_36 e = .missing ↔ gap check_3287e27298cb_36 e :=
  gap_iff check_3287e27298cb_36 e
example : tests check_3287e27298cb_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十四条（节选）　市、区人民政府和江北新区管理机构应当建立健全知识产权协调、发展规划和投入保障机制，
建立与健全事项
-/
def check_3287e27298cb_64 : Rule := ⟨.both, "市、区人民政府和江北新区管理机构", "知识产权协调、发展规划和投入保障机制"⟩
theorem rule_3287e27298cb_64 (e : Evidence) :
    review check_3287e27298cb_64 e = .missing ↔ gap check_3287e27298cb_64 e :=
  gap_iff check_3287e27298cb_64 e
example : tests check_3287e27298cb_64 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十六条（节选）　市、区人民政府和江北新区管理机构应当建立红色文艺精品创作扶持机制，
建立或设立事项
-/
def check_95c5d8b0a110_36 : Rule := ⟨.establish, "市、区人民政府和江北新区管理机构", "红色文艺精品创作扶持机制"⟩
theorem rule_95c5d8b0a110_36 (e : Evidence) :
    review check_95c5d8b0a110_36 e = .missing ↔ gap check_95c5d8b0a110_36 e :=
  gap_iff check_95c5d8b0a110_36 e
example : tests check_95c5d8b0a110_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第二十二条（节选）　经营快递业务的企业应当建立快递运单实物和电子数据留存制度，
建立或设立事项
-/
def check_263f170233a2_22 : Rule := ⟨.establish, "经营快递业务的企业", "快递运单实物和电子数据留存制度"⟩
theorem rule_263f170233a2_22 (e : Evidence) :
    review check_263f170233a2_22 e = .missing ↔ gap check_263f170233a2_22 e :=
  gap_iff check_263f170233a2_22 e
example : tests check_263f170233a2_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第五十一条（节选）　本市各级行政执法机关、人民法院、人民检察院应当建立行政执法和刑事司法衔接机制，
建立或设立事项
-/
def check_44474dc3f795_51 : Rule := ⟨.establish, "本市各级行政执法机关、人民法院、人民检察院", "行政执法和刑事司法衔接机制"⟩
theorem rule_44474dc3f795_51 (e : Evidence) :
    review check_44474dc3f795_51 e = .missing ↔ gap check_44474dc3f795_51 e :=
  gap_iff check_44474dc3f795_51 e
example : tests check_44474dc3f795_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十一条（节选）　在雨花台烈士陵园保护范围内进行施工的，施工单位应当制定施工保护方案，
制定文件
-/
def check_3cadbf8f573a_11 : Rule := ⟨.formulate, "在雨花台烈士陵园保护范围内进行施工的，施工单位", "施工保护方案"⟩
theorem rule_3cadbf8f573a_11 (e : Evidence) :
    review check_3cadbf8f573a_11 e = .missing ↔ gap check_3cadbf8f573a_11 e :=
  gap_iff check_3cadbf8f573a_11 e
example : tests check_3cadbf8f573a_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第十四条（节选）　文化行政主管部门和相关保护单位应当编制专项规划；
编制文件
-/
def check_d17ffa001aa2_14 : Rule := ⟨.compile, "文化行政主管部门和相关保护单位", "专项规划"⟩
theorem rule_d17ffa001aa2_14 (e : Evidence) :
    review check_d17ffa001aa2_14 e = .missing ↔ gap check_d17ffa001aa2_14 e :=
  gap_iff check_d17ffa001aa2_14 e
example : tests check_d17ffa001aa2_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
