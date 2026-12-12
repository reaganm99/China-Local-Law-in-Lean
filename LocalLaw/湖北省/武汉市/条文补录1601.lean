import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第二十四条（节选）　风景区管委会应当建立健全风景名胜资源和设施保护管理制度；
建立与健全事项
-/
def check_423e666bec29_24 : Rule := ⟨.both, "风景区管委会", "风景名胜资源和设施保护管理制度"⟩
theorem rule_423e666bec29_24 (e : Evidence) :
    review check_423e666bec29_24 e = .missing ↔ gap check_423e666bec29_24 e :=
  gap_iff check_423e666bec29_24 e
example : tests check_423e666bec29_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十一条（节选）　风景区管委会应当建立健全风景区内的安全管理制度，
建立与健全事项
-/
def check_423e666bec29_41 : Rule := ⟨.both, "风景区管委会", "风景区内的安全管理制度"⟩
theorem rule_423e666bec29_41 (e : Evidence) :
    review check_423e666bec29_41 e = .missing ↔ gap check_423e666bec29_41 e :=
  gap_iff check_423e666bec29_41 e
example : tests check_423e666bec29_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十八条（节选）　风景区管委会应当建立信息平台，
建立或设立事项
-/
def check_423e666bec29_48 : Rule := ⟨.establish, "风景区管委会", "信息平台"⟩
theorem rule_423e666bec29_48 (e : Evidence) :
    review check_423e666bec29_48 e = .missing ↔ gap check_423e666bec29_48 e :=
  gap_iff check_423e666bec29_48 e
example : tests check_423e666bec29_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十五条（节选）　公积金管理中心应当完善服务体系和网络，
健全或完善事项
-/
def check_e181b4e11718_25 : Rule := ⟨.improve, "公积金管理中心", "服务体系和网络"⟩
theorem rule_e181b4e11718_25 (e : Evidence) :
    review check_e181b4e11718_25 e = .missing ↔ gap check_e181b4e11718_25 e :=
  gap_iff check_e181b4e11718_25 e
example : tests check_e181b4e11718_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第二十九条（节选）　学校组织学生参加校外活动，应当制定安全预案，
制定文件
-/
def check_7833e3d77cd0_29 : Rule := ⟨.formulate, "学校组织学生参加校外活动，", "安全预案"⟩
theorem rule_7833e3d77cd0_29 (e : Evidence) :
    review check_7833e3d77cd0_29 e = .missing ↔ gap check_7833e3d77cd0_29 e :=
  gap_iff check_7833e3d77cd0_29 e
example : tests check_7833e3d77cd0_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四十五条（节选）　市、区人民政府应当设立学生人身损害赔偿事故专项资金，
建立或设立事项
-/
def check_7833e3d77cd0_45 : Rule := ⟨.establish, "市、区人民政府", "学生人身损害赔偿事故专项资金"⟩
theorem rule_7833e3d77cd0_45 (e : Evidence) :
    review check_7833e3d77cd0_45 e = .missing ↔ gap check_7833e3d77cd0_45 e :=
  gap_iff check_7833e3d77cd0_45 e
example : tests check_7833e3d77cd0_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十条（节选）　市、区人民政府应当完善公共人力资源服务体系，
健全或完善事项
-/
def check_c217686a9158_10 : Rule := ⟨.improve, "市、区人民政府", "公共人力资源服务体系"⟩
theorem rule_c217686a9158_10 (e : Evidence) :
    review check_c217686a9158_10 e = .missing ↔ gap check_c217686a9158_10 e :=
  gap_iff check_c217686a9158_10 e
example : tests check_c217686a9158_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第四十四条（节选）　从事住房租赁经营的企业、房地产经纪机构、互联网信息服务平台，应当建立投诉处理机制，
建立或设立事项
-/
def check_6d3113ccfabc_44 : Rule := ⟨.establish, "从事住房租赁经营的企业、房地产经纪机构、互联网信息服务平台，", "投诉处理机制"⟩
theorem rule_6d3113ccfabc_44 (e : Evidence) :
    review check_6d3113ccfabc_44 e = .missing ↔ gap check_6d3113ccfabc_44 e :=
  gap_iff check_6d3113ccfabc_44 e
example : tests check_6d3113ccfabc_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十二条（节选）　市人民政府、革命老区所在地的区人民政府应当建立贫困人口大病医疗补充保险制度，
建立或设立事项
-/
def check_c3fad2fc045b_12 : Rule := ⟨.establish, "市人民政府、革命老区所在地的区人民政府", "贫困人口大病医疗补充保险制度"⟩
theorem rule_c3fad2fc045b_12 (e : Evidence) :
    review check_c3fad2fc045b_12 e = .missing ↔ gap check_c3fad2fc045b_12 e :=
  gap_iff check_c3fad2fc045b_12 e
example : tests check_c3fad2fc045b_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十三条（节选）　市人民政府、革命老区所在地的区人民政府应当制定扶持激励政策，
制定文件
-/
def check_c3fad2fc045b_13 : Rule := ⟨.formulate, "市人民政府、革命老区所在地的区人民政府", "扶持激励政策"⟩
theorem rule_c3fad2fc045b_13 (e : Evidence) :
    review check_c3fad2fc045b_13 e = .missing ↔ gap check_c3fad2fc045b_13 e :=
  gap_iff check_c3fad2fc045b_13 e
example : tests check_c3fad2fc045b_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十六条（节选）　市人民政府、革命老区所在地的区人民政府应当建立健全革命老区生态补偿脱贫机制，
建立与健全事项
-/
def check_c3fad2fc045b_16 : Rule := ⟨.both, "市人民政府、革命老区所在地的区人民政府", "革命老区生态补偿脱贫机制"⟩
theorem rule_c3fad2fc045b_16 (e : Evidence) :
    review check_c3fad2fc045b_16 e = .missing ↔ gap check_c3fad2fc045b_16 e :=
  gap_iff check_c3fad2fc045b_16 e
example : tests check_c3fad2fc045b_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第十七条（节选）　市、区人民政府应当将游泳场馆建设优先纳入体育场地设施空间布局年度实施计划，
纳入或列入事项
-/
def check_bb68b8c52b37_17 : Rule := ⟨.includeIn "体育场地设施空间布局年度实施计划", "市、区人民政府", "游泳场馆建设优先"⟩
theorem rule_bb68b8c52b37_17 (e : Evidence) :
    review check_bb68b8c52b37_17 e = .missing ↔ gap check_bb68b8c52b37_17 e :=
  gap_iff check_bb68b8c52b37_17 e
example : tests check_bb68b8c52b37_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十二条（节选）　街道办事处、乡镇人民政府应当建立探访关爱服务制度，
建立或设立事项
-/
def check_44df46b30abd_22 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "探访关爱服务制度"⟩
theorem rule_44df46b30abd_22 (e : Evidence) :
    review check_44df46b30abd_22 e = .missing ↔ gap check_44df46b30abd_22 e :=
  gap_iff check_44df46b30abd_22 e
example : tests check_44df46b30abd_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第五十六条（节选）　市、区人民政府应当完善养老服务财政投入政策和多渠道筹资机制，
健全或完善事项
-/
def check_44df46b30abd_56 : Rule := ⟨.improve, "市、区人民政府", "养老服务财政投入政策和多渠道筹资机制"⟩
theorem rule_44df46b30abd_56 (e : Evidence) :
    review check_44df46b30abd_56 e = .missing ↔ gap check_44df46b30abd_56 e :=
  gap_iff check_44df46b30abd_56 e
example : tests check_44df46b30abd_56 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第四条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当将地质灾害防治和地质环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e1a445aef35f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", "地质灾害防治和地质环境保护工作"⟩
theorem rule_e1a445aef35f_4 (e : Evidence) :
    review check_e1a445aef35f_4 e = .missing ↔ gap check_e1a445aef35f_4 e :=
  gap_iff check_e1a445aef35f_4 e
example : tests check_e1a445aef35f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第六条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当将公园建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_2312fd1bb6b7_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", "公园建设"⟩
theorem rule_2312fd1bb6b7_6 (e : Evidence) :
    review check_2312fd1bb6b7_6 e = .missing ↔ gap check_2312fd1bb6b7_6 e :=
  gap_iff check_2312fd1bb6b7_6 e
example : tests check_2312fd1bb6b7_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十五条（节选）　市、区人民政府应当将城市更新所需工作经费列入同级财政预算，
纳入或列入事项
-/
def check_88e8154fb0b1_45 : Rule := ⟨.includeIn "同级财政预算", "市、区人民政府", "城市更新所需工作经费"⟩
theorem rule_88e8154fb0b1_45 (e : Evidence) :
    review check_88e8154fb0b1_45 e = .missing ↔ gap check_88e8154fb0b1_45 e :=
  gap_iff check_88e8154fb0b1_45 e
example : tests check_88e8154fb0b1_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五十条（节选）　市、区人民政府有关部门应当将城市更新项目土地使用权出让合同和其他相关合同明确的管理要求以及履约情况纳入城市更新信息系统，
纳入或列入事项
-/
def check_88e8154fb0b1_50 : Rule := ⟨.includeIn "城市更新信息系统", "市、区人民政府有关部门", "城市更新项目土地使用权出让合同和其他相关合同明确的管理要求以及履约情况"⟩
theorem rule_88e8154fb0b1_50 (e : Evidence) :
    review check_88e8154fb0b1_50 e = .missing ↔ gap check_88e8154fb0b1_50 e :=
  gap_iff check_88e8154fb0b1_50 e
example : tests check_88e8154fb0b1_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第八条（节选）　市、区城市管理执法部门及其城市桥梁、隧道管理机构应当建立安全隐患和违法行为举报制度，
建立或设立事项
-/
def check_3bfa5491c2b0_8 : Rule := ⟨.establish, "市、区城市管理执法部门及其城市桥梁、隧道管理机构", "安全隐患和违法行为举报制度"⟩
theorem rule_3bfa5491c2b0_8 (e : Evidence) :
    review check_3bfa5491c2b0_8 e = .missing ↔ gap check_3bfa5491c2b0_8 e :=
  gap_iff check_3bfa5491c2b0_8 e
example : tests check_3bfa5491c2b0_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十五条（节选）　市城市管理执法部门应当建立全市城市桥梁、隧道安全信息监控管理平台。
建立或设立事项
-/
def check_3bfa5491c2b0_15 : Rule := ⟨.establish, "市城市管理执法部门", "全市城市桥梁、隧道安全信息监控管理平台"⟩
theorem rule_3bfa5491c2b0_15 (e : Evidence) :
    review check_3bfa5491c2b0_15 e = .missing ↔ gap check_3bfa5491c2b0_15 e :=
  gap_iff check_3bfa5491c2b0_15 e
example : tests check_3bfa5491c2b0_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十条（节选）　城市综合管理相关部门间应当建立健全执法协作和执法联动机制，
建立与健全事项
-/
def check_3af3303b7a9b_50 : Rule := ⟨.both, "城市综合管理相关部门间", "执法协作和执法联动机制"⟩
theorem rule_3af3303b7a9b_50 (e : Evidence) :
    review check_3af3303b7a9b_50 e = .missing ↔ gap check_3af3303b7a9b_50 e :=
  gap_iff check_3af3303b7a9b_50 e
example : tests check_3af3303b7a9b_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十条（节选）　基本生态控制线范围内位于都市发展区内的区域，应当编制控制性详细规划；
编制文件
-/
def check_2d0221cc7fc0_20 : Rule := ⟨.compile, "基本生态控制线范围内位于都市发展区内的区域，", "控制性详细规划"⟩
theorem rule_2d0221cc7fc0_20 (e : Evidence) :
    review check_2d0221cc7fc0_20 e = .missing ↔ gap check_2d0221cc7fc0_20 e :=
  gap_iff check_2d0221cc7fc0_20 e
example : tests check_2d0221cc7fc0_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第七条（节选）　市、区人民政府应当将多元化解纠纷工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a15f76180be2_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "多元化解纠纷工作"⟩
theorem rule_a15f76180be2_7 (e : Evidence) :
    review check_a15f76180be2_7 e = .missing ↔ gap check_a15f76180be2_7 e :=
  gap_iff check_a15f76180be2_7 e
example : tests check_a15f76180be2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第九条（节选）　人民法院应当建立健全诉讼与非诉讼纠纷化解途径相衔接的工作机制，
建立与健全事项
-/
def check_a15f76180be2_9 : Rule := ⟨.both, "人民法院", "诉讼与非诉讼纠纷化解途径相衔接的工作机制"⟩
theorem rule_a15f76180be2_9 (e : Evidence) :
    review check_a15f76180be2_9 e = .missing ↔ gap check_a15f76180be2_9 e :=
  gap_iff check_a15f76180be2_9 e
example : tests check_a15f76180be2_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十条（节选）　人民检察院应当建立健全参与纠纷化解工作机制，
建立与健全事项
-/
def check_a15f76180be2_10 : Rule := ⟨.both, "人民检察院", "参与纠纷化解工作机制"⟩
theorem rule_a15f76180be2_10 (e : Evidence) :
    review check_a15f76180be2_10 e = .missing ↔ gap check_a15f76180be2_10 e :=
  gap_iff check_a15f76180be2_10 e
example : tests check_a15f76180be2_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十六条（节选）　市、区平安建设主管机关、人民政府有关部门、人民法院、人民检察院、有关人民团体应当建立健全多元化解纠纷工作责任制度。
建立与健全事项
-/
def check_a15f76180be2_46 : Rule := ⟨.both, "市、区平安建设主管机关、人民政府有关部门、人民法院、人民检察院、有关人民团体", "多元化解纠纷工作责任制度"⟩
theorem rule_a15f76180be2_46 (e : Evidence) :
    review check_a15f76180be2_46 e = .missing ↔ gap check_a15f76180be2_46 e :=
  gap_iff check_a15f76180be2_46 e
example : tests check_a15f76180be2_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十八条（节选）　市、区人民政府及其有关部门设立的中小企业服务机构应当建立开放的信息服务系统，
建立或设立事项
-/
def check_c73a0e131120_18 : Rule := ⟨.establish, "市、区人民政府及其有关部门设立的中小企业服务机构", "开放的信息服务系统"⟩
theorem rule_c73a0e131120_18 (e : Evidence) :
    review check_c73a0e131120_18 e = .missing ↔ gap check_c73a0e131120_18 e :=
  gap_iff check_c73a0e131120_18 e
example : tests check_c73a0e131120_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十九条（节选）　发展改革主管部门应当建立废弃电池、节能灯管统计核查制度，
建立或设立事项
-/
def check_f13be06f7fe1_39 : Rule := ⟨.establish, "发展改革主管部门", "废弃电池、节能灯管统计核查制度"⟩
theorem rule_f13be06f7fe1_39 (e : Evidence) :
    review check_f13be06f7fe1_39 e = .missing ↔ gap check_f13be06f7fe1_39 e :=
  gap_iff check_f13be06f7fe1_39 e
example : tests check_f13be06f7fe1_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十条（节选）　市、区人民政府应当建立公益性的残疾人康复机构；
建立或设立事项
-/
def check_088f7da97324_20 : Rule := ⟨.establish, "市、区人民政府", "公益性的残疾人康复机构"⟩
theorem rule_088f7da97324_20 (e : Evidence) :
    review check_088f7da97324_20 e = .missing ↔ gap check_088f7da97324_20 e :=
  gap_iff check_088f7da97324_20 e
example : tests check_088f7da97324_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十一条（节选）　市、区人民政府应当将红十字青少年工作纳入未成年人思想道德建设和大学生思想政治教育的整体规划，
纳入或列入事项
-/
def check_40b5b63a820c_11 : Rule := ⟨.includeIn "未成年人思想道德建设和大学生思想政治教育的整体规划", "市、区人民政府", "红十字青少年工作"⟩
theorem rule_40b5b63a820c_11 (e : Evidence) :
    review check_40b5b63a820c_11 e = .missing ↔ gap check_40b5b63a820c_11 e :=
  gap_iff check_40b5b63a820c_11 e
example : tests check_40b5b63a820c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第二十条（节选）　红十字会应当建立健全信息公开制度，
建立与健全事项
-/
def check_40b5b63a820c_20 : Rule := ⟨.both, "红十字会", "信息公开制度"⟩
theorem rule_40b5b63a820c_20 (e : Evidence) :
    review check_40b5b63a820c_20 e = .missing ↔ gap check_40b5b63a820c_20 e :=
  gap_iff check_40b5b63a820c_20 e
example : tests check_40b5b63a820c_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三条（节选）　市、区人民政府（包括开发区、风景区、化工区管委会，下同）应当建立健全道路交通安全综合协调工作机制，
建立与健全事项
-/
def check_d0d85bf6baa2_3 : Rule := ⟨.both, "市、区人民政府（包括开发区、风景区、化工区管委会，下同）", "道路交通安全综合协调工作机制"⟩
theorem rule_d0d85bf6baa2_3 (e : Evidence) :
    review check_d0d85bf6baa2_3 e = .missing ↔ gap check_d0d85bf6baa2_3 e :=
  gap_iff check_d0d85bf6baa2_3 e
example : tests check_d0d85bf6baa2_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第四条（节选）　市、区人民政府应当将道路交通安全宣传教育、道路交通安全基础设施的建设和维护、道路交通安全管理装备、交通事故处理等所需经费列入财政预算，
纳入或列入事项
-/
def check_d0d85bf6baa2_4 : Rule := ⟨.includeIn "财政预算", "市、区人民政府", "道路交通安全宣传教育、道路交通安全基础设施的建设和维护、道路交通安全管理装备、交通事故处理等所需经费"⟩
theorem rule_d0d85bf6baa2_4 (e : Evidence) :
    review check_d0d85bf6baa2_4 e = .missing ↔ gap check_d0d85bf6baa2_4 e :=
  gap_iff check_d0d85bf6baa2_4 e
example : tests check_d0d85bf6baa2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四十二条（节选）　工会经审会应当建立审计整改督查制度，
建立或设立事项
-/
def check_c6bac84f89d1_42 : Rule := ⟨.establish, "工会经审会", "审计整改督查制度"⟩
theorem rule_c6bac84f89d1_42 (e : Evidence) :
    review check_c6bac84f89d1_42 e = .missing ↔ gap check_c6bac84f89d1_42 e :=
  gap_iff check_c6bac84f89d1_42 e
example : tests check_c6bac84f89d1_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第四条（节选）　市、区人民政府应当将市容环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9ac0f760eb03_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "市容环境卫生事业"⟩
theorem rule_9ac0f760eb03_4 (e : Evidence) :
    review check_9ac0f760eb03_4 e = .missing ↔ gap check_9ac0f760eb03_4 e :=
  gap_iff check_9ac0f760eb03_4 e
example : tests check_9ac0f760eb03_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四条（节选）　市人民政府以及江岸区、硚口区、东西湖区、黄陂区人民政府和武汉长江新区管理委员会（以下统称区人民政府）应当将府澴河流域保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_adeab8e113c9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府以及江岸区、硚口区、东西湖区、黄陂区人民政府和武汉长江新区管理委员会（以下统称区人民政府）", "府澴河流域保护工作"⟩
theorem rule_adeab8e113c9_4 (e : Evidence) :
    review check_adeab8e113c9_4 e = .missing ↔ gap check_adeab8e113c9_4 e :=
  gap_iff check_adeab8e113c9_4 e
example : tests check_adeab8e113c9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十七条（节选）　市建设主管部门应当将建筑节能标准与技术培训列入相关注册执业资格人员的继续教育内容。
纳入或列入事项
-/
def check_72b048b017f6_27 : Rule := ⟨.includeIn "相关注册执业资格人员的继续教育内容", "市建设主管部门", "建筑节能标准与技术培训"⟩
theorem rule_72b048b017f6_27 (e : Evidence) :
    review check_72b048b017f6_27 e = .missing ↔ gap check_72b048b017f6_27 e :=
  gap_iff check_72b048b017f6_27 e
example : tests check_72b048b017f6_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第五条（节选）　市、区人民政府（包括开发区、风景区、化工区管委会，下同）应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_365b5dc7a592_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府（包括开发区、风景区、化工区管委会，下同）", "志愿服务事业"⟩
theorem rule_365b5dc7a592_5 (e : Evidence) :
    review check_365b5dc7a592_5 e = .missing ↔ gap check_365b5dc7a592_5 e :=
  gap_iff check_365b5dc7a592_5 e
example : tests check_365b5dc7a592_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第二十八条（节选）　市、区人民政府应当将志愿服务工作经费和志愿服务专项资金纳入年度财政预算，
纳入或列入事项
-/
def check_365b5dc7a592_28 : Rule := ⟨.includeIn "年度财政预算", "市、区人民政府", "志愿服务工作经费和志愿服务专项资金"⟩
theorem rule_365b5dc7a592_28 (e : Evidence) :
    review check_365b5dc7a592_28 e = .missing ↔ gap check_365b5dc7a592_28 e :=
  gap_iff check_365b5dc7a592_28 e
example : tests check_365b5dc7a592_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十五条（节选）　高等学校应当将学生参加志愿服务活动纳入实践学分管理。
纳入或列入事项
-/
def check_365b5dc7a592_35 : Rule := ⟨.includeIn "实践学分管理", "高等学校", "学生参加志愿服务活动"⟩
theorem rule_365b5dc7a592_35 (e : Evidence) :
    review check_365b5dc7a592_35 e = .missing ↔ gap check_365b5dc7a592_35 e :=
  gap_iff check_365b5dc7a592_35 e
example : tests check_365b5dc7a592_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十一条（节选）　市、区人民政府应当将托育服务纳入国民经济和社会发展规划以及公共服务体系，
纳入或列入事项
-/
def check_a361da0f0272_11 : Rule := ⟨.includeIn "国民经济和社会发展规划以及公共服务体系", "市、区人民政府", "托育服务"⟩
theorem rule_a361da0f0272_11 (e : Evidence) :
    review check_a361da0f0272_11 e = .missing ↔ gap check_a361da0f0272_11 e :=
  gap_iff check_a361da0f0272_11 e
example : tests check_a361da0f0272_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十六条（节选）　卫生健康、教育、人力资源等部门应当建立健全托育服务人才培养、管理和评价机制。
建立与健全事项
-/
def check_a361da0f0272_26 : Rule := ⟨.both, "卫生健康、教育、人力资源等部门", "托育服务人才培养、管理和评价机制"⟩
theorem rule_a361da0f0272_26 (e : Evidence) :
    review check_a361da0f0272_26 e = .missing ↔ gap check_a361da0f0272_26 e :=
  gap_iff check_a361da0f0272_26 e
example : tests check_a361da0f0272_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第六条（节选）　市、区人民政府应当将控制和查处违法建设工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_382b34c31b66_6 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "控制和查处违法建设工作经费"⟩
theorem rule_382b34c31b66_6 (e : Evidence) :
    review check_382b34c31b66_6 e = .missing ↔ gap check_382b34c31b66_6 e :=
  gap_iff check_382b34c31b66_6 e
example : tests check_382b34c31b66_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十条（节选）　市、区人民政府应当完善符合科技创新创业投资规律的国有投资基金投资机制和国有资产绩效考核机制。
健全或完善事项
-/
def check_0a33ebb02b22_40 : Rule := ⟨.improve, "市、区人民政府", "符合科技创新创业投资规律的国有投资基金投资机制和国有资产绩效考核机制"⟩
theorem rule_0a33ebb02b22_40 (e : Evidence) :
    review check_0a33ebb02b22_40 e = .missing ↔ gap check_0a33ebb02b22_40 e :=
  gap_iff check_0a33ebb02b22_40 e
example : tests check_0a33ebb02b22_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三条（节选）　市、区人民政府（包括开发区、风景区、化工区管委会，下同）应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5d0326d43d71_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府（包括开发区、风景区、化工区管委会，下同）", "文明行为促进工作"⟩
theorem rule_5d0326d43d71_3 (e : Evidence) :
    review check_5d0326d43d71_3 e = .missing ↔ gap check_5d0326d43d71_3 e :=
  gap_iff check_5d0326d43d71_3 e
example : tests check_5d0326d43d71_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十七条（节选）　市、区财政主管部门应当将文明行为促进工作经费纳入年度财政预算，
纳入或列入事项
-/
def check_5d0326d43d71_27 : Rule := ⟨.includeIn "年度财政预算", "市、区财政主管部门", "文明行为促进工作经费"⟩
theorem rule_5d0326d43d71_27 (e : Evidence) :
    review check_5d0326d43d71_27 e = .missing ↔ gap check_5d0326d43d71_27 e :=
  gap_iff check_5d0326d43d71_27 e
example : tests check_5d0326d43d71_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十八条（节选）　国家机关、企事业单位、社会组织应当将文明行为培训纳入入职培训、岗位培训内容。
纳入或列入事项
-/
def check_5d0326d43d71_28 : Rule := ⟨.includeIn "入职培训、岗位培训内容", "国家机关、企事业单位、社会组织", "文明行为培训"⟩
theorem rule_5d0326d43d71_28 (e : Evidence) :
    review check_5d0326d43d71_28 e = .missing ↔ gap check_5d0326d43d71_28 e :=
  gap_iff check_5d0326d43d71_28 e
example : tests check_5d0326d43d71_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十七条（节选）　行政执法部门之间应当建立信息共享和执法合作机制。
建立或设立事项
-/
def check_5d0326d43d71_37 : Rule := ⟨.establish, "行政执法部门之间", "信息共享和执法合作机制"⟩
theorem rule_5d0326d43d71_37 (e : Evidence) :
    review check_5d0326d43d71_37 e = .missing ↔ gap check_5d0326d43d71_37 e :=
  gap_iff check_5d0326d43d71_37 e
example : tests check_5d0326d43d71_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十九条（节选）　市、区人民政府及精神文明建设工作机构应当建立、健全城市文明行为促进目标责任制和考评制度，
建立与健全事项
-/
def check_5d0326d43d71_39 : Rule := ⟨.both, "市、区人民政府及精神文明建设工作机构", "城市文明行为促进目标责任制和考评制度"⟩
theorem rule_5d0326d43d71_39 (e : Evidence) :
    review check_5d0326d43d71_39 e = .missing ↔ gap check_5d0326d43d71_39 e :=
  gap_iff check_5d0326d43d71_39 e
example : tests check_5d0326d43d71_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第七条（节选）　市规划行政主管部门应当将经批准的文物保护单位保护范围、建设控制地带纳入城市总体规划和详细规划。
纳入或列入事项
-/
def check_11341d9b6433_7 : Rule := ⟨.includeIn "城市总体规划和详细规划", "市规划行政主管部门", "经批准的文物保护单位保护范围、建设控制地带"⟩
theorem rule_11341d9b6433_7 (e : Evidence) :
    review check_11341d9b6433_7 e = .missing ↔ gap check_11341d9b6433_7 e :=
  gap_iff check_11341d9b6433_7 e
example : tests check_11341d9b6433_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第七条（节选）　市、区人民政府应当将旅游业的发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8ae7d6606ffe_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "旅游业的发展"⟩
theorem rule_8ae7d6606ffe_7 (e : Evidence) :
    review check_8ae7d6606ffe_7 e = .missing ↔ gap check_8ae7d6606ffe_7 e :=
  gap_iff check_8ae7d6606ffe_7 e
example : tests check_8ae7d6606ffe_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四十三条（节选）　市、区人民政府统一负责本区域内的旅游安全工作，应当将旅游应急管理纳入政府应急管理体系，
纳入或列入事项
-/
def check_8ae7d6606ffe_43 : Rule := ⟨.includeIn "政府应急管理体系", "市、区人民政府统一负责本区域内的旅游安全工作，", "旅游应急管理"⟩
theorem rule_8ae7d6606ffe_43 (e : Evidence) :
    review check_8ae7d6606ffe_43 e = .missing ↔ gap check_8ae7d6606ffe_43 e :=
  gap_iff check_8ae7d6606ffe_43 e
example : tests check_8ae7d6606ffe_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第二十六条（节选）　市、区人民政府应当建立未成年人保护管理信息系统，
建立或设立事项
-/
def check_486b456528a5_26 : Rule := ⟨.establish, "市、区人民政府", "未成年人保护管理信息系统"⟩
theorem rule_486b456528a5_26 (e : Evidence) :
    review check_486b456528a5_26 e = .missing ↔ gap check_486b456528a5_26 e :=
  gap_iff check_486b456528a5_26 e
example : tests check_486b456528a5_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三十一条（节选）　民政部门应当健全未成年人关爱服务体系和救助保护机制；
健全或完善事项
-/
def check_486b456528a5_31 : Rule := ⟨.improve, "民政部门", "未成年人关爱服务体系和救助保护机制"⟩
theorem rule_486b456528a5_31 (e : Evidence) :
    review check_486b456528a5_31 e = .missing ↔ gap check_486b456528a5_31 e :=
  gap_iff check_486b456528a5_31 e
example : tests check_486b456528a5_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十条（节选）　市、区人民政府应当将外来务工人员随迁子女接受义务教育纳入公共教育体系，
纳入或列入事项
-/
def check_486b456528a5_60 : Rule := ⟨.includeIn "公共教育体系", "市、区人民政府", "外来务工人员随迁子女接受义务教育"⟩
theorem rule_486b456528a5_60 (e : Evidence) :
    review check_486b456528a5_60 e = .missing ↔ gap check_486b456528a5_60 e :=
  gap_iff check_486b456528a5_60 e
example : tests check_486b456528a5_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十五条（节选）　国有、集体林场和林木集中成片的乡镇、村及其他森林经营单位，应当建立护林组织，
建立或设立事项
-/
def check_5119c85ef7da_25 : Rule := ⟨.establish, "国有、集体林场和林木集中成片的乡镇、村及其他森林经营单位，", "护林组织"⟩
theorem rule_5119c85ef7da_25 (e : Evidence) :
    review check_5119c85ef7da_25 e = .missing ↔ gap check_5119c85ef7da_25 e :=
  gap_iff check_5119c85ef7da_25 e
example : tests check_5119c85ef7da_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十七条（节选）　市、区人民政府应当建立政府主导、部门联动的气象灾害应急处置机制，
建立或设立事项
-/
def check_319b0441d5e1_27 : Rule := ⟨.establish, "市、区人民政府", "政府主导、部门联动的气象灾害应急处置机制"⟩
theorem rule_319b0441d5e1_27 (e : Evidence) :
    review check_319b0441d5e1_27 e = .missing ↔ gap check_319b0441d5e1_27 e :=
  gap_iff check_319b0441d5e1_27 e
example : tests check_319b0441d5e1_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第三条（节选）　市、区人民政府应当将水土保持工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_e86d94a9dbed_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "水土保持工作"⟩
theorem rule_e86d94a9dbed_3 (e : Evidence) :
    review check_e86d94a9dbed_3 e = .missing ↔ gap check_e86d94a9dbed_3 e :=
  gap_iff check_e86d94a9dbed_3 e
example : tests check_e86d94a9dbed_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三条（节选）　市、区人民政府应当将法律援助纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f08b8d734dc0_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "法律援助"⟩
theorem rule_f08b8d734dc0_3 (e : Evidence) :
    review check_f08b8d734dc0_3 e = .missing ↔ gap check_f08b8d734dc0_3 e :=
  gap_iff check_f08b8d734dc0_3 e
example : tests check_f08b8d734dc0_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十二条（节选）　测绘主管部门和其他专业测绘的主管部门应当建立测绘成果质量监督检查制度，
建立或设立事项
-/
def check_b34aa2023799_32 : Rule := ⟨.establish, "测绘主管部门和其他专业测绘的主管部门", "测绘成果质量监督检查制度"⟩
theorem rule_b34aa2023799_32 (e : Evidence) :
    review check_b34aa2023799_32 e = .missing ↔ gap check_b34aa2023799_32 e :=
  gap_iff check_b34aa2023799_32 e
example : tests check_b34aa2023799_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当将湖泊保护纳入国民经济与社会发展计划，
纳入或列入事项
-/
def check_5f86a9b1f830_3 : Rule := ⟨.includeIn "国民经济与社会发展计划", "市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", "湖泊保护"⟩
theorem rule_5f86a9b1f830_3 (e : Evidence) :
    review check_5f86a9b1f830_3 e = .missing ↔ gap check_5f86a9b1f830_3 e :=
  gap_iff check_5f86a9b1f830_3 e
example : tests check_5f86a9b1f830_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第二十三条（节选）　市、区人民政府应当设立湖泊保护生态补偿专项资金，
建立或设立事项
-/
def check_5f86a9b1f830_23 : Rule := ⟨.establish, "市、区人民政府", "湖泊保护生态补偿专项资金"⟩
theorem rule_5f86a9b1f830_23 (e : Evidence) :
    review check_5f86a9b1f830_23 e = .missing ↔ gap check_5f86a9b1f830_23 e :=
  gap_iff check_5f86a9b1f830_23 e
example : tests check_5f86a9b1f830_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第五条（节选）　市、区人民政府及其燃气主管部门和其他相关部门应当建立健全燃气安全监督管理制度，
建立与健全事项
-/
def check_6d4f35d209c5_5 : Rule := ⟨.both, "市、区人民政府及其燃气主管部门和其他相关部门", "燃气安全监督管理制度"⟩
theorem rule_6d4f35d209c5_5 (e : Evidence) :
    review check_6d4f35d209c5_5 e = .missing ↔ gap check_6d4f35d209c5_5 e :=
  gap_iff check_6d4f35d209c5_5 e
example : tests check_6d4f35d209c5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十三条（节选）　市、区燃气主管部门应当建立对瓶装气经营活动实施监督管理的机制，
建立或设立事项
-/
def check_6d4f35d209c5_43 : Rule := ⟨.establish, "市、区燃气主管部门", "对瓶装气经营活动实施监督管理的机制"⟩
theorem rule_6d4f35d209c5_43 (e : Evidence) :
    review check_6d4f35d209c5_43 e = .missing ↔ gap check_6d4f35d209c5_43 e :=
  gap_iff check_6d4f35d209c5_43 e
example : tests check_6d4f35d209c5_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十一条（节选）　市、区人民政府应当健全健康教育工作网络，
健全或完善事项
-/
def check_bdb807bda002_21 : Rule := ⟨.improve, "市、区人民政府", "健康教育工作网络"⟩
theorem rule_bdb807bda002_21 (e : Evidence) :
    review check_bdb807bda002_21 e = .missing ↔ gap check_bdb807bda002_21 e :=
  gap_iff check_bdb807bda002_21 e
example : tests check_bdb807bda002_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十七条（节选）　国家机关、企事业单位和社会组织等应当建立卫生管理制度，
建立或设立事项
-/
def check_bdb807bda002_27 : Rule := ⟨.establish, "国家机关、企事业单位和社会组织等", "卫生管理制度"⟩
theorem rule_bdb807bda002_27 (e : Evidence) :
    review check_bdb807bda002_27 e = .missing ↔ gap check_bdb807bda002_27 e :=
  gap_iff check_bdb807bda002_27 e
example : tests check_bdb807bda002_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十七条（节选）　市、区爱卫会应当建立举报、投诉处理制度，
建立或设立事项
-/
def check_bdb807bda002_37 : Rule := ⟨.establish, "市、区爱卫会", "举报、投诉处理制度"⟩
theorem rule_bdb807bda002_37 (e : Evidence) :
    review check_bdb807bda002_37 e = .missing ↔ gap check_bdb807bda002_37 e :=
  gap_iff check_bdb807bda002_37 e
example : tests check_bdb807bda002_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第七十条（节选）　街道办事处、乡镇人民政府应当建立健全物业管理联席会议制度。
建立与健全事项
-/
def check_e20e554c4e88_70 : Rule := ⟨.both, "街道办事处、乡镇人民政府", "物业管理联席会议制度"⟩
theorem rule_e20e554c4e88_70 (e : Evidence) :
    review check_e20e554c4e88_70 e = .missing ↔ gap check_e20e554c4e88_70 e :=
  gap_iff check_e20e554c4e88_70 e
example : tests check_e20e554c4e88_70 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十二条（节选）　市、区人民政府应当建立健全知识产权公共服务体系，
建立与健全事项
-/
def check_be4e22bd5afe_42 : Rule := ⟨.both, "市、区人民政府", "知识产权公共服务体系"⟩
theorem rule_be4e22bd5afe_42 (e : Evidence) :
    review check_be4e22bd5afe_42 e = .missing ↔ gap check_be4e22bd5afe_42 e :=
  gap_iff check_be4e22bd5afe_42 e
example : tests check_be4e22bd5afe_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十四条（节选）　市、区人民政府应当建立健全知识产权分析评议机制，
建立与健全事项
-/
def check_be4e22bd5afe_44 : Rule := ⟨.both, "市、区人民政府", "知识产权分析评议机制"⟩
theorem rule_be4e22bd5afe_44 (e : Evidence) :
    review check_be4e22bd5afe_44 e = .missing ↔ gap check_be4e22bd5afe_44 e :=
  gap_iff check_be4e22bd5afe_44 e
example : tests check_be4e22bd5afe_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第十五条（节选）　各级党校、行政学院等干部培训机构应当将禁毒教育纳入相关教学内容。
纳入或列入事项
-/
def check_88dc54c14d2b_15 : Rule := ⟨.includeIn "相关教学内容", "各级党校、行政学院等干部培训机构", "禁毒教育"⟩
theorem rule_88dc54c14d2b_15 (e : Evidence) :
    review check_88dc54c14d2b_15 e = .missing ↔ gap check_88dc54c14d2b_15 e :=
  gap_iff check_88dc54c14d2b_15 e
example : tests check_88dc54c14d2b_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十五条（节选）　市人民政府应当完善科学技术顾问制度，
健全或完善事项
-/
def check_7255433f243b_35 : Rule := ⟨.improve, "市人民政府", "科学技术顾问制度"⟩
theorem rule_7255433f243b_35 (e : Evidence) :
    review check_7255433f243b_35 e = .missing ↔ gap check_7255433f243b_35 e :=
  gap_iff check_7255433f243b_35 e
example : tests check_7255433f243b_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十一条（节选）　市、区人民政府应当将终身学习促进工作所需经费列入本级政府教育经费预算，
纳入或列入事项
-/
def check_f4d256f462ea_11 : Rule := ⟨.includeIn "本级政府教育经费预算", "市、区人民政府", "终身学习促进工作所需经费"⟩
theorem rule_f4d256f462ea_11 (e : Evidence) :
    review check_f4d256f462ea_11 e = .missing ↔ gap check_f4d256f462ea_11 e :=
  gap_iff check_f4d256f462ea_11 e
example : tests check_f4d256f462ea_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十条（节选）　街道办事处应当建立行政执法协调机制，
建立或设立事项
-/
def check_c6903295ebfb_10 : Rule := ⟨.establish, "街道办事处", "行政执法协调机制"⟩
theorem rule_c6903295ebfb_10 (e : Evidence) :
    review check_c6903295ebfb_10 e = .missing ↔ gap check_c6903295ebfb_10 e :=
  gap_iff check_c6903295ebfb_10 e
example : tests check_c6903295ebfb_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十二条（节选）　街道办事处应当设立网格化综合管理平台，
建立或设立事项
-/
def check_c6903295ebfb_12 : Rule := ⟨.establish, "街道办事处", "网格化综合管理平台"⟩
theorem rule_c6903295ebfb_12 (e : Evidence) :
    review check_c6903295ebfb_12 e = .missing ↔ gap check_c6903295ebfb_12 e :=
  gap_iff check_c6903295ebfb_12 e
example : tests check_c6903295ebfb_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十三条（节选）　街道办事处应当设立街道政务服务平台，
建立或设立事项
-/
def check_c6903295ebfb_13 : Rule := ⟨.establish, "街道办事处", "街道政务服务平台"⟩
theorem rule_c6903295ebfb_13 (e : Evidence) :
    review check_c6903295ebfb_13 e = .missing ↔ gap check_c6903295ebfb_13 e :=
  gap_iff check_c6903295ebfb_13 e
example : tests check_c6903295ebfb_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十五条（节选）　市、区人民政府应当制订政府购买社区（村）服务指导目录和社会组织承接社区（村）服务指导目录；
制定文件
-/
def check_c6903295ebfb_15 : Rule := ⟨.formulate, "市、区人民政府", "政府购买社区（村）服务指导目录和社会组织承接社区（村）服务指导目录"⟩
theorem rule_c6903295ebfb_15 (e : Evidence) :
    review check_c6903295ebfb_15 e = .missing ↔ gap check_c6903295ebfb_15 e :=
  gap_iff check_c6903295ebfb_15 e
example : tests check_c6903295ebfb_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十七条（节选）　街道办事处应当建立健全基层民主协商机制，
建立与健全事项
-/
def check_c6903295ebfb_17 : Rule := ⟨.both, "街道办事处", "基层民主协商机制"⟩
theorem rule_c6903295ebfb_17 (e : Evidence) :
    review check_c6903295ebfb_17 e = .missing ↔ gap check_c6903295ebfb_17 e :=
  gap_iff check_c6903295ebfb_17 e
example : tests check_c6903295ebfb_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第五条（节选）　有关部门和轨道交通运营单位应当建立轨道交通执法联动机制，
建立或设立事项
-/
def check_172e9ad8f38b_5 : Rule := ⟨.establish, "有关部门和轨道交通运营单位", "轨道交通执法联动机制"⟩
theorem rule_172e9ad8f38b_5 (e : Evidence) :
    review check_172e9ad8f38b_5 e = .missing ↔ gap check_172e9ad8f38b_5 e :=
  gap_iff check_172e9ad8f38b_5 e
example : tests check_172e9ad8f38b_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第八条（节选）　市人民政府应当建立轨道交通运营补贴机制并制定具体实施办法。
建立或设立事项
-/
def check_172e9ad8f38b_8 : Rule := ⟨.establish, "市人民政府", "轨道交通运营补贴机制并制定具体实施办法"⟩
theorem rule_172e9ad8f38b_8 (e : Evidence) :
    review check_172e9ad8f38b_8 e = .missing ↔ gap check_172e9ad8f38b_8 e :=
  gap_iff check_172e9ad8f38b_8 e
example : tests check_172e9ad8f38b_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第十二条（节选）　机场、火车站、长途汽车站、地铁站、体育场馆、会展场馆、风景旅游区、大型商场、宾馆饭店、学校等人员密集场所和其他容易发生灾害事故的企业、事业单位以及社区，应当建立群众性的救护组织，
建立或设立事项
-/
def check_be3d90d59304_12 : Rule := ⟨.establish, "机场、火车站、长途汽车站、地铁站、体育场馆、会展场馆、风景旅游区、大型商场、宾馆饭店、学校等人员密集场所和其他容易发生灾害事故的企业、事业单位以及社区，", "群众性的救护组织"⟩
theorem rule_be3d90d59304_12 (e : Evidence) :
    review check_be3d90d59304_12 e = .missing ↔ gap check_be3d90d59304_12 e :=
  gap_iff check_be3d90d59304_12 e
example : tests check_be3d90d59304_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十五条（节选）　文化主管部门应当建立濒危项目名录，
建立或设立事项
-/
def check_4d444733aee1_15 : Rule := ⟨.establish, "文化主管部门", "濒危项目名录"⟩
theorem rule_4d444733aee1_15 (e : Evidence) :
    review check_4d444733aee1_15 e = .missing ↔ gap check_4d444733aee1_15 e :=
  gap_iff check_4d444733aee1_15 e
example : tests check_4d444733aee1_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十二条（节选）　市文化主管部门应当制订非物质文化遗产人才培养计划，
制定文件
-/
def check_4d444733aee1_22 : Rule := ⟨.formulate, "市文化主管部门", "非物质文化遗产人才培养计划"⟩
theorem rule_4d444733aee1_22 (e : Evidence) :
    review check_4d444733aee1_22 e = .missing ↔ gap check_4d444733aee1_22 e :=
  gap_iff check_4d444733aee1_22 e
example : tests check_4d444733aee1_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十一条（节选）　国有企业事业单位、人民团体应当建立重大投资、资产处置、资金调度及其他重要经济活动的决策、执行的监督制约机制。
建立或设立事项
-/
def check_2017ff9a155f_11 : Rule := ⟨.establish, "国有企业事业单位、人民团体", "重大投资、资产处置、资金调度及其他重要经济活动的决策、执行的监督制约机制"⟩
theorem rule_2017ff9a155f_11 (e : Evidence) :
    review check_2017ff9a155f_11 e = .missing ↔ gap check_2017ff9a155f_11 e :=
  gap_iff check_2017ff9a155f_11 e
example : tests check_2017ff9a155f_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
