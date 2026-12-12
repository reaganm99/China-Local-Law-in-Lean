import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第十八条（节选）　实施云冈石窟修缮、抢险加固等文物保护工程，应当制定文物保护工程方案，
制定文件
-/
def check_200a2db448db_18 : Rule := ⟨.formulate, "实施云冈石窟修缮、抢险加固等文物保护工程，", "文物保护工程方案"⟩
theorem rule_200a2db448db_18 (e : Evidence) :
    review check_200a2db448db_18 e = .missing ↔ gap check_200a2db448db_18 e :=
  gap_iff check_200a2db448db_18 e
example : tests check_200a2db448db_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第五条（节选）　乡、镇人民代表大会应当设立办公室为日常办事机构，
建立或设立事项
-/
def check_5b8472ceeae1_5 : Rule := ⟨.establish, "乡、镇人民代表大会", "办公室为日常办事机构"⟩
theorem rule_5b8472ceeae1_5 (e : Evidence) :
    review check_5b8472ceeae1_5 e = .missing ↔ gap check_5b8472ceeae1_5 e :=
  gap_iff check_5b8472ceeae1_5 e
example : tests check_5b8472ceeae1_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四条（节选）　市人民代表大会举行会议时，应当设立议案审查委员会，
建立或设立事项
-/
def check_d7a4c312e6e7_4 : Rule := ⟨.establish, "市人民代表大会举行会议时，", "议案审查委员会"⟩
theorem rule_d7a4c312e6e7_4 (e : Evidence) :
    review check_d7a4c312e6e7_4 e = .missing ↔ gap check_d7a4c312e6e7_4 e :=
  gap_iff check_d7a4c312e6e7_4 e
example : tests check_d7a4c312e6e7_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第二条（节选）　在本市行政区域内的企业以及实行企业化管理的事业单位，应当建立平等协商机制和集体合同制度。
建立或设立事项
-/
def check_2c095083ca06_2 : Rule := ⟨.establish, "在本市行政区域内的企业以及实行企业化管理的事业单位，", "平等协商机制和集体合同制度"⟩
theorem rule_2c095083ca06_2 (e : Evidence) :
    review check_2c095083ca06_2 e = .missing ↔ gap check_2c095083ca06_2 e :=
  gap_iff check_2c095083ca06_2 e
example : tests check_2c095083ca06_2 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第六条（节选）　市、县（区）人民政府应当将国有博物馆的运行维护、藏品征集、陈列展览、宣传教育、科学研究、人员培训、文化创意产品开发等所需经费列入本级财政预算。
纳入或列入事项
-/
def check_40e50f5f2d1b_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "国有博物馆的运行维护、藏品征集、陈列展览、宣传教育、科学研究、人员培训、文化创意产品开发等所需经费"⟩
theorem rule_40e50f5f2d1b_6 (e : Evidence) :
    review check_40e50f5f2d1b_6 e = .missing ↔ gap check_40e50f5f2d1b_6 e :=
  gap_iff check_40e50f5f2d1b_6 e
example : tests check_40e50f5f2d1b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第二十条（节选）　博物馆应当建立讲解服务监管机制，
建立或设立事项
-/
def check_40e50f5f2d1b_20 : Rule := ⟨.establish, "博物馆", "讲解服务监管机制"⟩
theorem rule_40e50f5f2d1b_20 (e : Evidence) :
    review check_40e50f5f2d1b_20 e = .missing ↔ gap check_40e50f5f2d1b_20 e :=
  gap_iff check_40e50f5f2d1b_20 e
example : tests check_40e50f5f2d1b_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第二十七条（节选）　博物馆应当建立常态化志愿服务机制，
建立或设立事项
-/
def check_40e50f5f2d1b_27 : Rule := ⟨.establish, "博物馆", "常态化志愿服务机制"⟩
theorem rule_40e50f5f2d1b_27 (e : Evidence) :
    review check_40e50f5f2d1b_27 e = .missing ↔ gap check_40e50f5f2d1b_27 e :=
  gap_iff check_40e50f5f2d1b_27 e
example : tests check_40e50f5f2d1b_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十九条（节选）　市、县（区）、乡（镇）人民政府应当建立健全农村公路应急救援系统，
建立与健全事项
-/
def check_fdc9dd0261d6_29 : Rule := ⟨.both, "市、县（区）、乡（镇）人民政府", "农村公路应急救援系统"⟩
theorem rule_fdc9dd0261d6_29 (e : Evidence) :
    review check_fdc9dd0261d6_29 e = .missing ↔ gap check_fdc9dd0261d6_29 e :=
  gap_iff check_fdc9dd0261d6_29 e
example : tests check_fdc9dd0261d6_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当建立农村房屋建筑活动巡查制度，
建立或设立事项
-/
def check_ffef50bce652_11 : Rule := ⟨.establish, "乡（镇）人民政府、街道办事处", "农村房屋建筑活动巡查制度"⟩
theorem rule_ffef50bce652_11 (e : Evidence) :
    review check_ffef50bce652_11 e = .missing ↔ gap check_ffef50bce652_11 e :=
  gap_iff check_ffef50bce652_11 e
example : tests check_ffef50bce652_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十一条（节选）　市、县人民政府应当制定市、县人民政府所在地镇的规划年度实施计划。
制定文件
-/
def check_f61218c63b89_31 : Rule := ⟨.formulate, "市、县人民政府", "市、县人民政府所在地镇的规划年度实施计划"⟩
theorem rule_f61218c63b89_31 (e : Evidence) :
    review check_f61218c63b89_31 e = .missing ↔ gap check_f61218c63b89_31 e :=
  gap_iff check_f61218c63b89_31 e
example : tests check_f61218c63b89_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十九条（节选）　市、县人民政府及其城乡规划主管部门应当建立监督检查机制，
建立或设立事项
-/
def check_f61218c63b89_69 : Rule := ⟨.establish, "市、县人民政府及其城乡规划主管部门", "监督检查机制"⟩
theorem rule_f61218c63b89_69 (e : Evidence) :
    review check_f61218c63b89_69 e = .missing ↔ gap check_f61218c63b89_69 e :=
  gap_iff check_f61218c63b89_69 e
example : tests check_f61218c63b89_69 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第三十一条（节选）　城市道路改造应当制定对原有行道树妥善保留的实施方案，
制定文件
-/
def check_5b060620975d_31 : Rule := ⟨.formulate, "城市道路改造", "对原有行道树妥善保留的实施方案"⟩
theorem rule_5b060620975d_31 (e : Evidence) :
    review check_5b060620975d_31 e = .missing ↔ gap check_5b060620975d_31 e :=
  gap_iff check_5b060620975d_31 e
example : tests check_5b060620975d_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第十五条（节选）　市、县（区）、乡（镇）人民政府、街道办事处应当建立大气污染防治网格化监督管理制度，
建立或设立事项
-/
def check_6937638dab03_15 : Rule := ⟨.establish, "市、县（区）、乡（镇）人民政府、街道办事处", "大气污染防治网格化监督管理制度"⟩
theorem rule_6937638dab03_15 (e : Evidence) :
    review check_6937638dab03_15 e = .missing ↔ gap check_6937638dab03_15 e :=
  gap_iff check_6937638dab03_15 e
example : tests check_6937638dab03_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十条（节选）　新建的住宅小区，应当把小区内道路、排水、照明、环卫等公共配套设施纳入建设计划，
纳入或列入事项
-/
def check_945a181b61ed_10 : Rule := ⟨.includeIn "建设计划", "新建的住宅小区，", "小区内道路、排水、照明、环卫等公共配套设施"⟩
theorem rule_945a181b61ed_10 (e : Evidence) :
    review check_945a181b61ed_10 e = .missing ↔ gap check_945a181b61ed_10 e :=
  gap_iff check_945a181b61ed_10 e
example : tests check_945a181b61ed_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十七条（节选）　市政设施养护、维修单位应当建立市政设施使用管理巡查制度及接报制度。
建立或设立事项
-/
def check_945a181b61ed_17 : Rule := ⟨.establish, "市政设施养护、维修单位", "市政设施使用管理巡查制度及接报制度"⟩
theorem rule_945a181b61ed_17 (e : Evidence) :
    review check_945a181b61ed_17 e = .missing ↔ gap check_945a181b61ed_17 e :=
  gap_iff check_945a181b61ed_17 e
example : tests check_945a181b61ed_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第四条（节选）　市、县（区）人民政府应当将建筑节能工作纳入本级国民经济和社会发展计划。
纳入或列入事项
-/
def check_f8c9cf8043e2_4 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "市、县（区）人民政府", "建筑节能工作"⟩
theorem rule_f8c9cf8043e2_4 (e : Evidence) :
    review check_f8c9cf8043e2_4 e = .missing ↔ gap check_f8c9cf8043e2_4 e :=
  gap_iff check_f8c9cf8043e2_4 e
example : tests check_f8c9cf8043e2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第六条（节选）　市、县（区）人民政府应当将御河流域生态保护列入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d55b51104188_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "御河流域生态保护"⟩
theorem rule_d55b51104188_6 (e : Evidence) :
    review check_d55b51104188_6 e = .missing ↔ gap check_d55b51104188_6 e :=
  gap_iff check_d55b51104188_6 e
example : tests check_d55b51104188_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第六条（节选）　重点街区的户外广告应当制定详细规划。
制定文件
-/
def check_bb825c5980f3_6 : Rule := ⟨.formulate, "重点街区的户外广告", "详细规划"⟩
theorem rule_bb825c5980f3_6 (e : Evidence) :
    review check_bb825c5980f3_6 e = .missing ↔ gap check_bb825c5980f3_6 e :=
  gap_iff check_bb825c5980f3_6 e
example : tests check_bb825c5980f3_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十条（节选）　散装水泥和预拌混凝土、水泥制品生产企业，应当建立健全产品质量控制体系，
建立与健全事项
-/
def check_7eb7bb3d4109_10 : Rule := ⟨.both, "散装水泥和预拌混凝土、水泥制品生产企业，", "产品质量控制体系"⟩
theorem rule_7eb7bb3d4109_10 (e : Evidence) :
    review check_7eb7bb3d4109_10 e = .missing ↔ gap check_7eb7bb3d4109_10 e :=
  gap_iff check_7eb7bb3d4109_10 e
example : tests check_7eb7bb3d4109_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bfb042dda410_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_bfb042dda410_4 (e : Evidence) :
    review check_bfb042dda410_4 e = .missing ↔ gap check_bfb042dda410_4 e :=
  gap_iff check_bfb042dda410_4 e
example : tests check_bfb042dda410_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十四条（节选）　机关、企业事业单位、团体和其他组织等，应当将文明行为规范纳入本单位职业规范要求、岗位培训和考核内容，
纳入或列入事项
-/
def check_bfb042dda410_14 : Rule := ⟨.includeIn "本单位职业规范要求、岗位培训和考核内容", "机关、企业事业单位、团体和其他组织等，", "文明行为规范"⟩
theorem rule_bfb042dda410_14 (e : Evidence) :
    review check_bfb042dda410_14 e = .missing ↔ gap check_bfb042dda410_14 e :=
  gap_iff check_bfb042dda410_14 e
example : tests check_bfb042dda410_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十九条（节选）　市、县（区）精神文明建设工作机构应当建立文明行为促进工作考核评价制度，
建立或设立事项
-/
def check_bfb042dda410_19 : Rule := ⟨.establish, "市、县（区）精神文明建设工作机构", "文明行为促进工作考核评价制度"⟩
theorem rule_bfb042dda410_19 (e : Evidence) :
    review check_bfb042dda410_19 e = .missing ↔ gap check_bfb042dda410_19 e :=
  gap_iff check_bfb042dda410_19 e
example : tests check_bfb042dda410_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十七条（节选）　市、县（区）人民政府应当建立和完善旅游公共信息和咨询服务平台，
建立与健全事项
-/
def check_6749ea80942f_37 : Rule := ⟨.both, "市、县（区）人民政府", "旅游公共信息和咨询服务平台"⟩
theorem rule_6749ea80942f_37 (e : Evidence) :
    review check_6749ea80942f_37 e = .missing ↔ gap check_6749ea80942f_37 e :=
  gap_iff check_6749ea80942f_37 e
example : tests check_6749ea80942f_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第四条（节选）　市、县（区）人民政府应当将智慧城市基础设施建设、智慧应用推广、智慧产业发展纳入国民经济和社会发展规划；
纳入或列入事项
-/
def check_e5835f755be7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "智慧城市基础设施建设、智慧应用推广、智慧产业发展"⟩
theorem rule_e5835f755be7_4 (e : Evidence) :
    review check_e5835f755be7_4 e = .missing ↔ gap check_e5835f755be7_4 e :=
  gap_iff check_e5835f755be7_4 e
example : tests check_e5835f755be7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十六条（节选）　市、县（区）人民政府应当建立纵横互联互通的城建管理信息系统，
建立或设立事项
-/
def check_e5835f755be7_26 : Rule := ⟨.establish, "市、县（区）人民政府", "纵横互联互通的城建管理信息系统"⟩
theorem rule_e5835f755be7_26 (e : Evidence) :
    review check_e5835f755be7_26 e = .missing ↔ gap check_e5835f755be7_26 e :=
  gap_iff check_e5835f755be7_26 e
example : tests check_e5835f755be7_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十八条（节选）　市、县（区）人民政府生态环境主管部门应当建立环保大数据中心，
建立或设立事项
-/
def check_e5835f755be7_28 : Rule := ⟨.establish, "市、县（区）人民政府生态环境主管部门", "环保大数据中心"⟩
theorem rule_e5835f755be7_28 (e : Evidence) :
    review check_e5835f755be7_28 e = .missing ↔ gap check_e5835f755be7_28 e :=
  gap_iff check_e5835f755be7_28 e
example : tests check_e5835f755be7_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十八条（节选）　市、县（区）人民政府文化和旅游主管部门应当建立以旅游者需求为核心的旅游信息服务体系，
建立或设立事项
-/
def check_e5835f755be7_38 : Rule := ⟨.establish, "市、县（区）人民政府文化和旅游主管部门", "以旅游者需求为核心的旅游信息服务体系"⟩
theorem rule_e5835f755be7_38 (e : Evidence) :
    review check_e5835f755be7_38 e = .missing ↔ gap check_e5835f755be7_38 e :=
  gap_iff check_e5835f755be7_38 e
example : tests check_e5835f755be7_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第四十一条（节选）　市、县（区）人民政府应当将智慧农业、智慧乡村纳入建设规划，
纳入或列入事项
-/
def check_e5835f755be7_41 : Rule := ⟨.includeIn "建设规划", "市、县（区）人民政府", "智慧农业、智慧乡村"⟩
theorem rule_e5835f755be7_41 (e : Evidence) :
    review check_e5835f755be7_41 e = .missing ↔ gap check_e5835f755be7_41 e :=
  gap_iff check_e5835f755be7_41 e
example : tests check_e5835f755be7_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第六条（节选）　县（区）人民政府应当把村务公开工作纳入乡（镇）干部目标管理，
纳入或列入事项
-/
def check_6b9f14cb7402_6 : Rule := ⟨.includeIn "乡（镇）干部目标管理", "县（区）人民政府", "村务公开工作"⟩
theorem rule_6b9f14cb7402_6 (e : Evidence) :
    review check_6b9f14cb7402_6 e = .missing ↔ gap check_6b9f14cb7402_6 e :=
  gap_iff check_6b9f14cb7402_6 e
example : tests check_6b9f14cb7402_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第四条（节选）　市、县（区）人民政府应当将气象设施和探测环境保护工作所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_1559e72d6e75_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "气象设施和探测环境保护工作所需经费"⟩
theorem rule_1559e72d6e75_4 (e : Evidence) :
    review check_1559e72d6e75_4 e = .missing ↔ gap check_1559e72d6e75_4 e :=
  gap_iff check_1559e72d6e75_4 e
example : tests check_1559e72d6e75_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第十七条（节选）　市、县（区）人民政府应当将本行政区域内无人值守的气象探测设施纳入公共设施管理和保护范围，
纳入或列入事项
-/
def check_1559e72d6e75_17 : Rule := ⟨.includeIn "公共设施管理和保护范围", "市、县（区）人民政府", "本行政区域内无人值守的气象探测设施"⟩
theorem rule_1559e72d6e75_17 (e : Evidence) :
    review check_1559e72d6e75_17 e = .missing ↔ gap check_1559e72d6e75_17 e :=
  gap_iff check_1559e72d6e75_17 e
example : tests check_1559e72d6e75_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第四条（节选）　市、县（区）人民政府应当建立水土保持目标责任制，
建立或设立事项
-/
def check_361576ddd06d_4 : Rule := ⟨.establish, "市、县（区）人民政府", "水土保持目标责任制"⟩
theorem rule_361576ddd06d_4 (e : Evidence) :
    review check_361576ddd06d_4 e = .missing ↔ gap check_361576ddd06d_4 e :=
  gap_iff check_361576ddd06d_4 e
example : tests check_361576ddd06d_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十六条（节选）　可能发生水污染事故的企业事业单位应当制定有关水污染事故的应急预案，
制定文件
-/
def check_e3b261dde8e6_16 : Rule := ⟨.formulate, "可能发生水污染事故的企业事业单位", "有关水污染事故的应急预案"⟩
theorem rule_e3b261dde8e6_16 (e : Evidence) :
    review check_e3b261dde8e6_16 e = .missing ↔ gap check_e3b261dde8e6_16 e :=
  gap_iff check_e3b261dde8e6_16 e
example : tests check_e3b261dde8e6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十条（节选）　市、县（区）人民政府应当建立跨行政区域水污染防治协作机制，
建立或设立事项
-/
def check_e3b261dde8e6_20 : Rule := ⟨.establish, "市、县（区）人民政府", "跨行政区域水污染防治协作机制"⟩
theorem rule_e3b261dde8e6_20 (e : Evidence) :
    review check_e3b261dde8e6_20 e = .missing ↔ gap check_e3b261dde8e6_20 e :=
  gap_iff check_e3b261dde8e6_20 e
example : tests check_e3b261dde8e6_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第四条（节选）　市、县（区）人民政府应当将水资源保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_479b0ee48358_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "水资源保护工作"⟩
theorem rule_479b0ee48358_4 (e : Evidence) :
    review check_479b0ee48358_4 e = .missing ↔ gap check_479b0ee48358_4 e :=
  gap_iff check_479b0ee48358_4 e
example : tests check_479b0ee48358_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十二条（节选）　新建、改建、扩建建设项目，应当制定节水方案，
制定文件
-/
def check_479b0ee48358_12 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节水方案"⟩
theorem rule_479b0ee48358_12 (e : Evidence) :
    review check_479b0ee48358_12 e = .missing ↔ gap check_479b0ee48358_12 e :=
  gap_iff check_479b0ee48358_12 e
example : tests check_479b0ee48358_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十四条（节选）　市、县（区）人民政府水行政主管部门应当制定非常规水源开发利用规划，
制定文件
-/
def check_479b0ee48358_14 : Rule := ⟨.formulate, "市、县（区）人民政府水行政主管部门", "非常规水源开发利用规划"⟩
theorem rule_479b0ee48358_14 (e : Evidence) :
    review check_479b0ee48358_14 e = .missing ↔ gap check_479b0ee48358_14 e :=
  gap_iff check_479b0ee48358_14 e
example : tests check_479b0ee48358_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十四条（节选）　利用泉域资源开发旅游项目，应当制定泉域保护方案，
制定文件
-/
def check_0d75c8bb2881_14 : Rule := ⟨.formulate, "利用泉域资源开发旅游项目，", "泉域保护方案"⟩
theorem rule_0d75c8bb2881_14 (e : Evidence) :
    review check_0d75c8bb2881_14 e = .missing ↔ gap check_0d75c8bb2881_14 e :=
  gap_iff check_0d75c8bb2881_14 e
example : tests check_0d75c8bb2881_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第九条（节选）　市、县（区）人民政府应当建立海绵城市建设项目储备制度。
建立或设立事项
-/
def check_f1fbfd5b9a98_9 : Rule := ⟨.establish, "市、县（区）人民政府", "海绵城市建设项目储备制度"⟩
theorem rule_f1fbfd5b9a98_9 (e : Evidence) :
    review check_f1fbfd5b9a98_9 e = .missing ↔ gap check_f1fbfd5b9a98_9 e :=
  gap_iff check_f1fbfd5b9a98_9 e
example : tests check_f1fbfd5b9a98_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立海绵城市联席会议制度。
建立或设立事项
-/
def check_f1fbfd5b9a98_23 : Rule := ⟨.establish, "市、县（区）人民政府", "海绵城市联席会议制度"⟩
theorem rule_f1fbfd5b9a98_23 (e : Evidence) :
    review check_f1fbfd5b9a98_23 e = .missing ↔ gap check_f1fbfd5b9a98_23 e :=
  gap_iff check_f1fbfd5b9a98_23 e
example : tests check_f1fbfd5b9a98_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第二十八条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当建立海绵城市建设管理举报、投诉制度。
建立或设立事项
-/
def check_f1fbfd5b9a98_28 : Rule := ⟨.establish, "市、县（区）人民政府住房和城乡建设主管部门", "海绵城市建设管理举报、投诉制度"⟩
theorem rule_f1fbfd5b9a98_28 (e : Evidence) :
    review check_f1fbfd5b9a98_28 e = .missing ↔ gap check_f1fbfd5b9a98_28 e :=
  gap_iff check_f1fbfd5b9a98_28 e
example : tests check_f1fbfd5b9a98_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第四条（节选）　市、县（区）人民政府应当建立湿地保护目标责任制，
建立或设立事项
-/
def check_cf50ac249548_4 : Rule := ⟨.establish, "市、县（区）人民政府", "湿地保护目标责任制"⟩
theorem rule_cf50ac249548_4 (e : Evidence) :
    review check_cf50ac249548_4 e = .missing ↔ gap check_cf50ac249548_4 e :=
  gap_iff check_cf50ac249548_4 e
example : tests check_cf50ac249548_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第三十九条（节选）　市、县区物业管理主管部门，街道办事处、乡镇人民政府，应当建立物业投诉受理制度，
建立或设立事项
-/
def check_e3545483c009_39 : Rule := ⟨.establish, "市、县区物业管理主管部门，街道办事处、乡镇人民政府，", "物业投诉受理制度"⟩
theorem rule_e3545483c009_39 (e : Evidence) :
    review check_e3545483c009_39 e = .missing ↔ gap check_e3545483c009_39 e :=
  gap_iff check_e3545483c009_39 e
example : tests check_e3545483c009_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第十条（节选）　市、县（区）人民政府市容环境卫生主管部门应当建立生活垃圾分类监督管理信息系统，
建立或设立事项
-/
def check_08e395906c66_10 : Rule := ⟨.establish, "市、县（区）人民政府市容环境卫生主管部门", "生活垃圾分类监督管理信息系统"⟩
theorem rule_08e395906c66_10 (e : Evidence) :
    review check_08e395906c66_10 e = .missing ↔ gap check_08e395906c66_10 e :=
  gap_iff check_08e395906c66_10 e
example : tests check_08e395906c66_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第六条（节选）　电动车销售者应当建立进货检查验收制度，
建立或设立事项
-/
def check_e5991f501558_6 : Rule := ⟨.establish, "电动车销售者", "进货检查验收制度"⟩
theorem rule_e5991f501558_6 (e : Evidence) :
    review check_e5991f501558_6 e = .missing ↔ gap check_e5991f501558_6 e :=
  gap_iff check_e5991f501558_6 e
example : tests check_e5991f501558_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第七条（节选）　电动车维修者应当建立维修台账，
建立或设立事项
-/
def check_e5991f501558_7 : Rule := ⟨.establish, "电动车维修者", "维修台账"⟩
theorem rule_e5991f501558_7 (e : Evidence) :
    review check_e5991f501558_7 e = .missing ↔ gap check_e5991f501558_7 e :=
  gap_iff check_e5991f501558_7 e
example : tests check_e5991f501558_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三十七条（节选）　特种设备安全监督管理部门应当建立电梯维保质量评价制度，
建立或设立事项
-/
def check_939d1fcd30ea_37 : Rule := ⟨.establish, "特种设备安全监督管理部门", "电梯维保质量评价制度"⟩
theorem rule_939d1fcd30ea_37 (e : Evidence) :
    review check_939d1fcd30ea_37 e = .missing ↔ gap check_939d1fcd30ea_37 e :=
  gap_iff check_939d1fcd30ea_37 e
example : tests check_939d1fcd30ea_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第十三条（节选）　行政执法机关应当建立行政决策听证制度，
建立或设立事项
-/
def check_5fe93e8bc769_13 : Rule := ⟨.establish, "行政执法机关", "行政决策听证制度"⟩
theorem rule_5fe93e8bc769_13 (e : Evidence) :
    review check_5fe93e8bc769_13 e = .missing ↔ gap check_5fe93e8bc769_13 e :=
  gap_iff check_5fe93e8bc769_13 e
example : tests check_5fe93e8bc769_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位应当将预防和制止家庭暴力工作纳入本行业、本单位的法制宣传教育、社会治安综合治理和精神文明建设工作范围，
纳入或列入事项
-/
def check_2efcf87bd8c9_8 : Rule := ⟨.includeIn "本行业、本单位的法制宣传教育、社会治安综合治理和精神文明建设工作范围", "国家机关、社会团体、企业事业单位", "预防和制止家庭暴力工作"⟩
theorem rule_2efcf87bd8c9_8 (e : Evidence) :
    review check_2efcf87bd8c9_8 e = .missing ↔ gap check_2efcf87bd8c9_8 e :=
  gap_iff check_2efcf87bd8c9_8 e
example : tests check_2efcf87bd8c9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第三条（节选）　市、县（区）人民政府对本行政区域内的饮用水水源质量负责，应当把饮用水水源保护规划纳入城乡总体规划和水污染防治规划，
纳入或列入事项
-/
def check_c27d2bfe9133_3 : Rule := ⟨.includeIn "城乡总体规划和水污染防治规划", "市、县（区）人民政府对本行政区域内的饮用水水源质量负责，", "饮用水水源保护规划"⟩
theorem rule_c27d2bfe9133_3 (e : Evidence) :
    review check_c27d2bfe9133_3 e = .missing ↔ gap check_c27d2bfe9133_3 e :=
  gap_iff check_c27d2bfe9133_3 e
example : tests check_c27d2bfe9133_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第四条（节选）　市人民政府和云州区、阳高县人民政府应当完善保护和管理机制，
健全或完善事项
-/
def check_1fa4be074cf1_4 : Rule := ⟨.improve, "市人民政府和云州区、阳高县人民政府", "保护和管理机制"⟩
theorem rule_1fa4be074cf1_4 (e : Evidence) :
    review check_1fa4be074cf1_4 e = .missing ↔ gap check_1fa4be074cf1_4 e :=
  gap_iff check_1fa4be074cf1_4 e
example : tests check_1fa4be074cf1_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第十五条（节选）　恒山风景名胜区管理机构应当建立健全恒山风景名胜资源保护的各项具体管理制度，
建立与健全事项
-/
def check_3c85cd6c83a1_15 : Rule := ⟨.both, "恒山风景名胜区管理机构", "恒山风景名胜资源保护的各项具体管理制度"⟩
theorem rule_3c85cd6c83a1_15 (e : Evidence) :
    review check_3c85cd6c83a1_15 e = .missing ↔ gap check_3c85cd6c83a1_15 e :=
  gap_iff check_3c85cd6c83a1_15 e
example : tests check_3c85cd6c83a1_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第二十四条（节选）　浑源县人民政府及恒山风景名胜区管理机构，应当建立健全景区游览管理和安全管理制度，
建立与健全事项
-/
def check_3c85cd6c83a1_24 : Rule := ⟨.both, "浑源县人民政府及恒山风景名胜区管理机构，", "景区游览管理和安全管理制度"⟩
theorem rule_3c85cd6c83a1_24 (e : Evidence) :
    review check_3c85cd6c83a1_24 e = .missing ↔ gap check_3c85cd6c83a1_24 e :=
  gap_iff check_3c85cd6c83a1_24 e
example : tests check_3c85cd6c83a1_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
