import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第十八条（节选）　小学应当建立低年级学生接送交接制度。
建立或设立事项
-/
def check_a5c6ea98f137_18 : Rule := ⟨.establish, "小学", "低年级学生接送交接制度"⟩
theorem rule_a5c6ea98f137_18 (e : Evidence) :
    review check_a5c6ea98f137_18 e = .missing ↔ gap check_a5c6ea98f137_18 e :=
  gap_iff check_a5c6ea98f137_18 e
example : tests check_a5c6ea98f137_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二十六条（节选）　寄宿制学校应当建立健全宿舍安全管理制度，
建立与健全事项
-/
def check_a5c6ea98f137_26 : Rule := ⟨.both, "寄宿制学校", "宿舍安全管理制度"⟩
theorem rule_a5c6ea98f137_26 (e : Evidence) :
    review check_a5c6ea98f137_26 e = .missing ↔ gap check_a5c6ea98f137_26 e :=
  gap_iff check_a5c6ea98f137_26 e
example : tests check_a5c6ea98f137_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第三十四条（节选）　学校应当建立健全校务会议和教职工代表大会等管理制度和议事规则，
建立与健全事项
-/
def check_94d3dd12bdde_34 : Rule := ⟨.both, "学校", "校务会议和教职工代表大会等管理制度和议事规则"⟩
theorem rule_94d3dd12bdde_34 (e : Evidence) :
    review check_94d3dd12bdde_34 e = .missing ↔ gap check_94d3dd12bdde_34 e :=
  gap_iff check_94d3dd12bdde_34 e
example : tests check_94d3dd12bdde_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第三十六条（节选）　各级人民政府应当建立政府、村级组织、企业、农民等各方面参与的共建共管共享机制，
建立或设立事项
-/
def check_27fb002d2d23_36 : Rule := ⟨.establish, "各级人民政府", "政府、村级组织、企业、农民等各方面参与的共建共管共享机制"⟩
theorem rule_27fb002d2d23_36 (e : Evidence) :
    review check_27fb002d2d23_36 e = .missing ↔ gap check_27fb002d2d23_36 e :=
  gap_iff check_27fb002d2d23_36 e
example : tests check_27fb002d2d23_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第六条（节选）　生产者、销售者应当建立健全内部产品质量管理制度，
建立与健全事项
-/
def check_23e5babcda3f_6 : Rule := ⟨.both, "生产者、销售者", "内部产品质量管理制度"⟩
theorem rule_23e5babcda3f_6 (e : Evidence) :
    review check_23e5babcda3f_6 e = .missing ↔ gap check_23e5babcda3f_6 e :=
  gap_iff check_23e5babcda3f_6 e
example : tests check_23e5babcda3f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第四十二条（节选）　各级人民政府及有关部门和单位应当建立健全涉企政策跟踪落实制度，
建立与健全事项
-/
def check_b04f1925291a_42 : Rule := ⟨.both, "各级人民政府及有关部门和单位", "涉企政策跟踪落实制度"⟩
theorem rule_b04f1925291a_42 (e : Evidence) :
    review check_b04f1925291a_42 e = .missing ↔ gap check_b04f1925291a_42 e :=
  gap_iff check_b04f1925291a_42 e
example : tests check_b04f1925291a_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门、司法机关以及承担社会治安综合治理的机构，应当建立健全调解、仲裁、行政裁决、行政复议、诉讼等有机衔接和相互协调的多元化涉企纠纷解决机制，
建立与健全事项
-/
def check_b04f1925291a_44 : Rule := ⟨.both, "县级以上人民政府及其有关部门、司法机关以及承担社会治安综合治理的机构，", "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接和相互协调的多元化涉企纠纷解决机制"⟩
theorem rule_b04f1925291a_44 (e : Evidence) :
    review check_b04f1925291a_44 e = .missing ↔ gap check_b04f1925291a_44 e :=
  gap_iff check_b04f1925291a_44 e
example : tests check_b04f1925291a_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十六条（节选）　省、市（州）人民政府电力管理部门应当建立电力供应与使用信用信息管理制度，
建立或设立事项
-/
def check_ceb74e470c72_46 : Rule := ⟨.establish, "省、市（州）人民政府电力管理部门", "电力供应与使用信用信息管理制度"⟩
theorem rule_ceb74e470c72_46 (e : Evidence) :
    review check_ceb74e470c72_46 e = .missing ↔ gap check_ceb74e470c72_46 e :=
  gap_iff check_ceb74e470c72_46 e
example : tests check_ceb74e470c72_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二条（节选）　县级以上人民政府负责管理、指导和协调本行政区域内的科技成果转化工作，应当将科技成果的转化纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b231509666f4_2 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府负责管理、指导和协调本行政区域内的科技成果转化工作，", "科技成果的转化"⟩
theorem rule_b231509666f4_2 (e : Evidence) :
    review check_b231509666f4_2 e = .missing ↔ gap check_b231509666f4_2 e :=
  gap_iff check_b231509666f4_2 e
example : tests check_b231509666f4_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二十五条（节选）　县级以上人民政府应当将公共体育场地设施建设纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_646e60b1800d_25 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "县级以上人民政府", "公共体育场地设施建设"⟩
theorem rule_646e60b1800d_25 (e : Evidence) :
    review check_646e60b1800d_25 e = .missing ↔ gap check_646e60b1800d_25 e :=
  gap_iff check_646e60b1800d_25 e
example : tests check_646e60b1800d_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第六十七条（节选）　县级以上人民政府交通运输主管部门、公安机关交通管理部门以及其他有关部门应当建立健全协同管理、联合执法、信息共享、数据交换、情况通报等公路管理工作机制，
建立与健全事项
-/
def check_85b302223cfa_67 : Rule := ⟨.both, "县级以上人民政府交通运输主管部门、公安机关交通管理部门以及其他有关部门", "协同管理、联合执法、信息共享、数据交换、情况通报等公路管理工作机制"⟩
theorem rule_85b302223cfa_67 (e : Evidence) :
    review check_85b302223cfa_67 e = .missing ↔ gap check_85b302223cfa_67 e :=
  gap_iff check_85b302223cfa_67 e
example : tests check_85b302223cfa_67 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四条（节选）　兰白自创区应当建立健全有利于自主创新的体制、机制和制度，
建立与健全事项
-/
def check_32685eeb93e6_4 : Rule := ⟨.both, "兰白自创区", "有利于自主创新的体制、机制和制度"⟩
theorem rule_32685eeb93e6_4 (e : Evidence) :
    review check_32685eeb93e6_4 e = .missing ↔ gap check_32685eeb93e6_4 e :=
  gap_iff check_32685eeb93e6_4 e
example : tests check_32685eeb93e6_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十二条（节选）　兰州市、白银市人民政府和兰州、白银高新区管委会应当完善科技成果转化激励机制，
健全或完善事项
-/
def check_32685eeb93e6_22 : Rule := ⟨.improve, "兰州市、白银市人民政府和兰州、白银高新区管委会", "科技成果转化激励机制"⟩
theorem rule_32685eeb93e6_22 (e : Evidence) :
    review check_32685eeb93e6_22 e = .missing ↔ gap check_32685eeb93e6_22 e :=
  gap_iff check_32685eeb93e6_22 e
example : tests check_32685eeb93e6_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十二条（节选）　兰州、白银高新区管委会应当制定创新创业型人才发展规划，
制定文件
-/
def check_32685eeb93e6_32 : Rule := ⟨.formulate, "兰州、白银高新区管委会", "创新创业型人才发展规划"⟩
theorem rule_32685eeb93e6_32 (e : Evidence) :
    review check_32685eeb93e6_32 e = .missing ↔ gap check_32685eeb93e6_32 e :=
  gap_iff check_32685eeb93e6_32 e
example : tests check_32685eeb93e6_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十四条（节选）　兰州市、白银市人民政府和兰州、白银高新区管委会应当建立人才综合服务平台，
建立或设立事项
-/
def check_32685eeb93e6_34 : Rule := ⟨.establish, "兰州市、白银市人民政府和兰州、白银高新区管委会", "人才综合服务平台"⟩
theorem rule_32685eeb93e6_34 (e : Evidence) :
    review check_32685eeb93e6_34 e = .missing ↔ gap check_32685eeb93e6_34 e :=
  gap_iff check_32685eeb93e6_34 e
example : tests check_32685eeb93e6_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十三条（节选）　兰州、白银高新区管委会应当建立科学、民主、依法决策机制，
建立或设立事项
-/
def check_32685eeb93e6_43 : Rule := ⟨.establish, "兰州、白银高新区管委会", "科学、民主、依法决策机制"⟩
theorem rule_32685eeb93e6_43 (e : Evidence) :
    review check_32685eeb93e6_43 e = .missing ↔ gap check_32685eeb93e6_43 e :=
  gap_iff check_32685eeb93e6_43 e
example : tests check_32685eeb93e6_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十四条（节选）　兰州、白银高新区管委会应当建立合作协调、联动执法的工作机制，
建立或设立事项
-/
def check_32685eeb93e6_44 : Rule := ⟨.establish, "兰州、白银高新区管委会", "合作协调、联动执法的工作机制"⟩
theorem rule_32685eeb93e6_44 (e : Evidence) :
    review check_32685eeb93e6_44 e = .missing ↔ gap check_32685eeb93e6_44 e :=
  gap_iff check_32685eeb93e6_44 e
example : tests check_32685eeb93e6_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十六条（节选）　兰州、白银高新区管委会应当建立民商事纠纷多元化解决机制。
建立或设立事项
-/
def check_32685eeb93e6_46 : Rule := ⟨.establish, "兰州、白银高新区管委会", "民商事纠纷多元化解决机制"⟩
theorem rule_32685eeb93e6_46 (e : Evidence) :
    review check_32685eeb93e6_46 e = .missing ↔ gap check_32685eeb93e6_46 e :=
  gap_iff check_32685eeb93e6_46 e
example : tests check_32685eeb93e6_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第五十二条（节选）　县级以上人民政府及其相关部门应当制定现有公共场所和设施的无障碍改造计划，
制定文件
-/
def check_cc23b9ca1c1b_52 : Rule := ⟨.formulate, "县级以上人民政府及其相关部门", "现有公共场所和设施的无障碍改造计划"⟩
theorem rule_cc23b9ca1c1b_52 (e : Evidence) :
    review check_cc23b9ca1c1b_52 e = .missing ↔ gap check_cc23b9ca1c1b_52 e :=
  gap_iff check_cc23b9ca1c1b_52 e
example : tests check_cc23b9ca1c1b_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十五条（节选）　农作物种子生产经营者应当建立种子生产经营档案，
建立或设立事项
-/
def check_3f8c023d0159_25 : Rule := ⟨.establish, "农作物种子生产经营者", "种子生产经营档案"⟩
theorem rule_3f8c023d0159_25 (e : Evidence) :
    review check_3f8c023d0159_25 e = .missing ↔ gap check_3f8c023d0159_25 e :=
  gap_iff check_3f8c023d0159_25 e
example : tests check_3f8c023d0159_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第二十五条（节选）　县（市、区）人民政府应当将农村生活垃圾管理费用纳入财政预算。
纳入或列入事项
-/
def check_fb350007d8fa_25 : Rule := ⟨.includeIn "财政预算", "县（市、区）人民政府", "农村生活垃圾管理费用"⟩
theorem rule_fb350007d8fa_25 (e : Evidence) :
    review check_fb350007d8fa_25 e = .missing ↔ gap check_fb350007d8fa_25 e :=
  gap_iff check_fb350007d8fa_25 e
example : tests check_fb350007d8fa_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第十四条（节选）　风、光、热等资源富集地区的各级人民政府，应当将风、光、热等能源的开发、利用纳入农业农村现代化、村镇规划。
纳入或列入事项
-/
def check_81a17cc5c82d_14 : Rule := ⟨.includeIn "农业农村现代化、村镇规划", "风、光、热等资源富集地区的各级人民政府，", "风、光、热等能源的开发、利用"⟩
theorem rule_81a17cc5c82d_14 (e : Evidence) :
    review check_81a17cc5c82d_14 e = .missing ↔ gap check_81a17cc5c82d_14 e :=
  gap_iff check_81a17cc5c82d_14 e
example : tests check_81a17cc5c82d_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第十六条（节选）　农村集体经济组织通过承包、出租、入股、出让等方式经营资产资源的，应当制定相关方案，
制定文件
-/
def check_2af2d57af4c8_16 : Rule := ⟨.formulate, "农村集体经济组织通过承包、出租、入股、出让等方式经营资产资源的，", "相关方案"⟩
theorem rule_2af2d57af4c8_16 (e : Evidence) :
    review check_2af2d57af4c8_16 e = .missing ↔ gap check_2af2d57af4c8_16 e :=
  gap_iff check_2af2d57af4c8_16 e
example : tests check_2af2d57af4c8_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十六条（节选）　农民教育培训机构承担政府教育培训任务的，应当建立实名制培训台账，
建立或设立事项
-/
def check_5eb2087f7e16_26 : Rule := ⟨.establish, "农民教育培训机构承担政府教育培训任务的，", "实名制培训台账"⟩
theorem rule_5eb2087f7e16_26 (e : Evidence) :
    review check_5eb2087f7e16_26 e = .missing ↔ gap check_5eb2087f7e16_26 e :=
  gap_iff check_5eb2087f7e16_26 e
example : tests check_5eb2087f7e16_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十一条（节选）　幼儿园、学校应当将厉行节约、反对浪费纳入幼儿、学生国情与思想品德教育内容，
纳入或列入事项
-/
def check_6576b4bf35c6_11 : Rule := ⟨.includeIn "幼儿、学生国情与思想品德教育内容", "幼儿园、学校", "厉行节约、反对浪费"⟩
theorem rule_6576b4bf35c6_11 (e : Evidence) :
    review check_6576b4bf35c6_11 e = .missing ↔ gap check_6576b4bf35c6_11 e :=
  gap_iff check_6576b4bf35c6_11 e
example : tests check_6576b4bf35c6_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十二条（节选）　旅游行业组织应当将旅游经营者反餐饮浪费工作情况纳入相关质量标准等级评定指标。
纳入或列入事项
-/
def check_6576b4bf35c6_22 : Rule := ⟨.includeIn "相关质量标准等级评定指标", "旅游行业组织", "旅游经营者反餐饮浪费工作情况"⟩
theorem rule_6576b4bf35c6_22 (e : Evidence) :
    review check_6576b4bf35c6_22 e = .missing ↔ gap check_6576b4bf35c6_22 e :=
  gap_iff check_6576b4bf35c6_22 e
example : tests check_6576b4bf35c6_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第五十四条（节选）　备案审查工作机构应当建立健全备案审查衔接联动工作机制，
建立与健全事项
-/
def check_d8449a05defa_54 : Rule := ⟨.both, "备案审查工作机构", "备案审查衔接联动工作机制"⟩
theorem rule_d8449a05defa_54 (e : Evidence) :
    review check_d8449a05defa_54 e = .missing ↔ gap check_d8449a05defa_54 e :=
  gap_iff check_d8449a05defa_54 e
example : tests check_d8449a05defa_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第十条（节选）　新闻出版、报纸刊物、广播电视及其他宣传文化部门，应当把宣传国防教育纳入自己的工作规划，
纳入或列入事项
-/
def check_4bb9b6de2c35_10 : Rule := ⟨.includeIn "自己的工作规划", "新闻出版、报纸刊物、广播电视及其他宣传文化部门，", "宣传国防教育"⟩
theorem rule_4bb9b6de2c35_10 (e : Evidence) :
    review check_4bb9b6de2c35_10 e = .missing ↔ gap check_4bb9b6de2c35_10 e :=
  gap_iff check_4bb9b6de2c35_10 e
example : tests check_4bb9b6de2c35_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三十五条（节选）　司法行政部门应当将婚姻家庭纠纷人民调解工作纳入公共法律服务体系，
纳入或列入事项
-/
def check_572ccde5d809_35 : Rule := ⟨.includeIn "公共法律服务体系", "司法行政部门", "婚姻家庭纠纷人民调解工作"⟩
theorem rule_572ccde5d809_35 (e : Evidence) :
    review check_572ccde5d809_35 e = .missing ↔ gap check_572ccde5d809_35 e :=
  gap_iff check_572ccde5d809_35 e
example : tests check_572ccde5d809_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十九条（节选）　地下生产经营单位应当建立安全设施设备检查、维修制度，
建立或设立事项
-/
def check_2c9bd9d35166_39 : Rule := ⟨.establish, "地下生产经营单位", "安全设施设备检查、维修制度"⟩
theorem rule_2c9bd9d35166_39 (e : Evidence) :
    review check_2c9bd9d35166_39 e = .missing ↔ gap check_2c9bd9d35166_39 e :=
  gap_iff check_2c9bd9d35166_39 e
example : tests check_2c9bd9d35166_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十七条（节选）　宗教院校应当建立健全内部管理和运行机制，
建立与健全事项
-/
def check_4bc68c1b298e_17 : Rule := ⟨.both, "宗教院校", "内部管理和运行机制"⟩
theorem rule_4bc68c1b298e_17 (e : Evidence) :
    review check_4bc68c1b298e_17 e = .missing ↔ gap check_4bc68c1b298e_17 e :=
  gap_iff check_4bc68c1b298e_17 e
example : tests check_4bc68c1b298e_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十二条（节选）　县级以上人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当建立代表活动经费管理使用制度，
建立或设立事项
-/
def check_261e897a005c_32 : Rule := ⟨.establish, "县级以上人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "代表活动经费管理使用制度"⟩
theorem rule_261e897a005c_32 (e : Evidence) :
    review check_261e897a005c_32 e = .missing ↔ gap check_261e897a005c_32 e :=
  gap_iff check_261e897a005c_32 e
example : tests check_261e897a005c_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十条（节选）　开展专题询问应当制定专题询问方案，
制定文件
-/
def check_e774851a4655_60 : Rule := ⟨.formulate, "开展专题询问", "专题询问方案"⟩
theorem rule_e774851a4655_60 (e : Evidence) :
    review check_e774851a4655_60 e = .missing ↔ gap check_e774851a4655_60 e :=
  gap_iff check_e774851a4655_60 e
example : tests check_e774851a4655_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第二十七条（节选）　学校、幼儿园应当建立健全食品安全管理制度，
建立与健全事项
-/
def check_48f5db816f89_27 : Rule := ⟨.both, "学校、幼儿园", "食品安全管理制度"⟩
theorem rule_48f5db816f89_27 (e : Evidence) :
    review check_48f5db816f89_27 e = .missing ↔ gap check_48f5db816f89_27 e :=
  gap_iff check_48f5db816f89_27 e
example : tests check_48f5db816f89_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第二十八条（节选）　使用校车的学校、幼儿园应当建立健全校车安全管理制度，
建立与健全事项
-/
def check_48f5db816f89_28 : Rule := ⟨.both, "使用校车的学校、幼儿园", "校车安全管理制度"⟩
theorem rule_48f5db816f89_28 (e : Evidence) :
    review check_48f5db816f89_28 e = .missing ↔ gap check_48f5db816f89_28 e :=
  gap_iff check_48f5db816f89_28 e
example : tests check_48f5db816f89_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第二十九条（节选）　学校应当将学生欺凌的预防治理纳入学校安全工作，
纳入或列入事项
-/
def check_48f5db816f89_29 : Rule := ⟨.includeIn "学校安全工作", "学校", "学生欺凌的预防治理"⟩
theorem rule_48f5db816f89_29 (e : Evidence) :
    review check_48f5db816f89_29 e = .missing ↔ gap check_48f5db816f89_29 e :=
  gap_iff check_48f5db816f89_29 e
example : tests check_48f5db816f89_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第二十八条（节选）　应当制定优惠政策，
制定文件
-/
def check_7db03e26753f_28 : Rule := ⟨.formulate, "", "优惠政策"⟩
theorem rule_7db03e26753f_28 (e : Evidence) :
    review check_7db03e26753f_28 e = .missing ↔ gap check_7db03e26753f_28 e :=
  gap_iff check_7db03e26753f_28 e
example : tests check_7db03e26753f_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第二十三条（节选）　学校、幼儿园应当将火灾、中毒、传染性疾病、交通事故、洪水、地震、溺水、触电、烧伤及紧急疏散等应急知识纳入教学内容，
纳入或列入事项
-/
def check_3d2631f4608e_23 : Rule := ⟨.includeIn "教学内容", "学校、幼儿园", "火灾、中毒、传染性疾病、交通事故、洪水、地震、溺水、触电、烧伤及紧急疏散等应急知识"⟩
theorem rule_3d2631f4608e_23 (e : Evidence) :
    review check_3d2631f4608e_23 e = .missing ↔ gap check_3d2631f4608e_23 e :=
  gap_iff check_3d2631f4608e_23 e
example : tests check_3d2631f4608e_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第十二条（节选）　承担社会治安综合治理职责的机构应当建立健全协调联动、集约高效的工作运行机制，
建立与健全事项
-/
def check_977271dc10d2_12 : Rule := ⟨.both, "承担社会治安综合治理职责的机构", "协调联动、集约高效的工作运行机制"⟩
theorem rule_977271dc10d2_12 (e : Evidence) :
    review check_977271dc10d2_12 e = .missing ↔ gap check_977271dc10d2_12 e :=
  gap_iff check_977271dc10d2_12 e
example : tests check_977271dc10d2_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第三十九条（节选）　承担平安建设协调职责的机构应当建立健全社会治安突出问题重点治理和挂牌整治机制，
建立与健全事项
-/
def check_977271dc10d2_39 : Rule := ⟨.both, "承担平安建设协调职责的机构", "社会治安突出问题重点治理和挂牌整治机制"⟩
theorem rule_977271dc10d2_39 (e : Evidence) :
    review check_977271dc10d2_39 e = .missing ↔ gap check_977271dc10d2_39 e :=
  gap_iff check_977271dc10d2_39 e
example : tests check_977271dc10d2_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第六十五条（节选）　省级承担平安建设协调职责的机构应当建立健全平安建设考核评价制度，
建立与健全事项
-/
def check_977271dc10d2_65 : Rule := ⟨.both, "省级承担平安建设协调职责的机构", "平安建设考核评价制度"⟩
theorem rule_977271dc10d2_65 (e : Evidence) :
    review check_977271dc10d2_65 e = .missing ↔ gap check_977271dc10d2_65 e :=
  gap_iff check_977271dc10d2_65 e
example : tests check_977271dc10d2_65 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第三十六条（节选）　市场监督管理部门对妨碍社会安定、损害社会公共利益、妨碍社会公共秩序、不良倾向和导向的广告以及侵害广大消费者生命健康和财产安全的虚假广告，应当建立健全广告监管突发事件应急处置机制和责任追究制度。
建立与健全事项
-/
def check_78669e779933_36 : Rule := ⟨.both, "市场监督管理部门对妨碍社会安定、损害社会公共利益、妨碍社会公共秩序、不良倾向和导向的广告以及侵害广大消费者生命健康和财产安全的虚假广告，", "广告监管突发事件应急处置机制和责任追究制度"⟩
theorem rule_78669e779933_36 (e : Evidence) :
    review check_78669e779933_36 e = .missing ↔ gap check_78669e779933_36 e :=
  gap_iff check_78669e779933_36 e
example : tests check_78669e779933_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十三条（节选）　废旧农膜回收利用企业和回收网点，应当建立规范的回收台账，
建立或设立事项
-/
def check_ca489e241d4b_13 : Rule := ⟨.establish, "废旧农膜回收利用企业和回收网点，", "规范的回收台账"⟩
theorem rule_ca489e241d4b_13 (e : Evidence) :
    review check_ca489e241d4b_13 e = .missing ↔ gap check_ca489e241d4b_13 e :=
  gap_iff check_ca489e241d4b_13 e
example : tests check_ca489e241d4b_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第二十七条（节选）　建筑工程的建设、勘察、设计、施工单位应当建立完善工程质量安全保证体系，
建立与健全事项
-/
def check_29f5b95a65f5_27 : Rule := ⟨.both, "建筑工程的建设、勘察、设计、施工单位", "工程质量安全保证体系"⟩
theorem rule_29f5b95a65f5_27 (e : Evidence) :
    review check_29f5b95a65f5_27 e = .missing ↔ gap check_29f5b95a65f5_27 e :=
  gap_iff check_29f5b95a65f5_27 e
example : tests check_29f5b95a65f5_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第三十六条（节选）　省建设行政主管部门应当建立全省统一的建筑市场综合监管体系和信息平台，
建立或设立事项
-/
def check_29f5b95a65f5_36 : Rule := ⟨.establish, "省建设行政主管部门", "全省统一的建筑市场综合监管体系和信息平台"⟩
theorem rule_29f5b95a65f5_36 (e : Evidence) :
    review check_29f5b95a65f5_36 e = .missing ↔ gap check_29f5b95a65f5_36 e :=
  gap_iff check_29f5b95a65f5_36 e
example : tests check_29f5b95a65f5_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第二十六条（节选）　拆除前应当编制安全可靠的拆除施工方案，
编制文件
-/
def check_40eb5e28222a_26 : Rule := ⟨.compile, "拆除前", "安全可靠的拆除施工方案"⟩
theorem rule_40eb5e28222a_26 (e : Evidence) :
    review check_40eb5e28222a_26 e = .missing ↔ gap check_40eb5e28222a_26 e :=
  gap_iff check_40eb5e28222a_26 e
example : tests check_40eb5e28222a_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十九条（节选）　开发区应当建立健全重大安全风险联防联控制度，
建立与健全事项
-/
def check_a2f21c192f35_29 : Rule := ⟨.both, "开发区", "重大安全风险联防联控制度"⟩
theorem rule_a2f21c192f35_29 (e : Evidence) :
    review check_a2f21c192f35_29 e = .missing ↔ gap check_a2f21c192f35_29 e :=
  gap_iff check_a2f21c192f35_29 e
example : tests check_a2f21c192f35_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第五条（节选）　县级以上人民政府征兵办公室应当建立常态化运行机制，
建立或设立事项
-/
def check_f9888a05829f_5 : Rule := ⟨.establish, "县级以上人民政府征兵办公室", "常态化运行机制"⟩
theorem rule_f9888a05829f_5 (e : Evidence) :
    review check_f9888a05829f_5 e = .missing ↔ gap check_f9888a05829f_5 e :=
  gap_iff check_f9888a05829f_5 e
example : tests check_f9888a05829f_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第六条（节选）　国家机关、企业事业单位及其他组织应当建立健全管理制度，
建立与健全事项
-/
def check_4a43c0af6082_6 : Rule := ⟨.both, "国家机关、企业事业单位及其他组织", "管理制度"⟩
theorem rule_4a43c0af6082_6 (e : Evidence) :
    review check_4a43c0af6082_6 e = .missing ↔ gap check_4a43c0af6082_6 e :=
  gap_iff check_4a43c0af6082_6 e
example : tests check_4a43c0af6082_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十二条（节选）　数据安全责任主体应当建立数据安全常态化运行管理机制，
建立或设立事项
-/
def check_178da1c14f8d_42 : Rule := ⟨.establish, "数据安全责任主体", "数据安全常态化运行管理机制"⟩
theorem rule_178da1c14f8d_42 (e : Evidence) :
    review check_178da1c14f8d_42 e = .missing ↔ gap check_178da1c14f8d_42 e :=
  gap_iff check_178da1c14f8d_42 e
example : tests check_178da1c14f8d_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十九条（节选）　综合档案馆应当制定本馆的档案收集范围细则和工作方案，
制定文件
-/
def check_bc9a48e43f00_19 : Rule := ⟨.formulate, "综合档案馆", "本馆的档案收集范围细则和工作方案"⟩
theorem rule_bc9a48e43f00_19 (e : Evidence) :
    review check_bc9a48e43f00_19 e = .missing ↔ gap check_bc9a48e43f00_19 e :=
  gap_iff check_bc9a48e43f00_19 e
example : tests check_bc9a48e43f00_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案登记统计制度，
建立与健全事项
-/
def check_bc9a48e43f00_32 : Rule := ⟨.both, "档案馆和机关、团体、企业事业单位以及其他组织", "档案登记统计制度"⟩
theorem rule_bc9a48e43f00_32 (e : Evidence) :
    review check_bc9a48e43f00_32 e = .missing ↔ gap check_bc9a48e43f00_32 e :=
  gap_iff check_bc9a48e43f00_32 e
example : tests check_bc9a48e43f00_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第二十一条（节选）　县级以上人民政府和有关部门应当建立和完善残疾人医疗康复保障体系，
建立与健全事项
-/
def check_f9605f80d088_21 : Rule := ⟨.both, "县级以上人民政府和有关部门", "残疾人医疗康复保障体系"⟩
theorem rule_f9605f80d088_21 (e : Evidence) :
    review check_f9605f80d088_21 e = .missing ↔ gap check_f9605f80d088_21 e :=
  gap_iff check_f9605f80d088_21 e
example : tests check_f9605f80d088_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第十六条（节选）　县级以上气象主管机构应当建立气象灾害防御信息平台，
建立或设立事项
-/
def check_fbe069d32dbf_16 : Rule := ⟨.establish, "县级以上气象主管机构", "气象灾害防御信息平台"⟩
theorem rule_fbe069d32dbf_16 (e : Evidence) :
    review check_fbe069d32dbf_16 e = .missing ↔ gap check_fbe069d32dbf_16 e :=
  gap_iff check_fbe069d32dbf_16 e
example : tests check_fbe069d32dbf_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十六条（节选）　水土保持规划一经批准，相关部门应当制定年度实施计划，
制定文件
-/
def check_bf5fd5d5fa35_16 : Rule := ⟨.formulate, "水土保持规划一经批准，相关部门", "年度实施计划"⟩
theorem rule_bf5fd5d5fa35_16 (e : Evidence) :
    review check_bf5fd5d5fa35_16 e = .missing ↔ gap check_bf5fd5d5fa35_16 e :=
  gap_iff check_bf5fd5d5fa35_16 e
example : tests check_bf5fd5d5fa35_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第二十五条（节选）　渡口所在地县级以上人民政府应当建立健全渡口安全管理责任制，
建立与健全事项
-/
def check_644bd831af48_25 : Rule := ⟨.both, "渡口所在地县级以上人民政府", "渡口安全管理责任制"⟩
theorem rule_644bd831af48_25 (e : Evidence) :
    review check_644bd831af48_25 e = .missing ↔ gap check_644bd831af48_25 e :=
  gap_iff check_644bd831af48_25 e
example : tests check_644bd831af48_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三十九条（节选）　经营者应当建立商品进货索证索票制度。
建立或设立事项
-/
def check_f0d85173c229_39 : Rule := ⟨.establish, "经营者", "商品进货索证索票制度"⟩
theorem rule_f0d85173c229_39 (e : Evidence) :
    review check_f0d85173c229_39 e = .missing ↔ gap check_f0d85173c229_39 e :=
  gap_iff check_f0d85173c229_39 e
example : tests check_f0d85173c229_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十一条（节选）　有关国家机关和法律、法规授权的具有管理公共事务职能的组织等应当建立经营者信用记录制度，
建立或设立事项
-/
def check_f0d85173c229_51 : Rule := ⟨.establish, "有关国家机关和法律、法规授权的具有管理公共事务职能的组织等", "经营者信用记录制度"⟩
theorem rule_f0d85173c229_51 (e : Evidence) :
    review check_f0d85173c229_51 e = .missing ↔ gap check_f0d85173c229_51 e :=
  gap_iff check_f0d85173c229_51 e
example : tests check_f0d85173c229_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_94c68ecf1065_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "各级人民政府负责本行政区域内的消防工作，", "消防工作"⟩
theorem rule_94c68ecf1065_4 (e : Evidence) :
    review check_94c68ecf1065_4 e = .missing ↔ gap check_94c68ecf1065_4 e :=
  gap_iff check_94c68ecf1065_4 e
example : tests check_94c68ecf1065_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五十二条（节选）　燃气主管部门与其他负有燃气管理职责的部门应当建立健全燃气执法协作和安全信息通报机制，
建立与健全事项
-/
def check_35cd305b4b5f_52 : Rule := ⟨.both, "燃气主管部门与其他负有燃气管理职责的部门", "燃气执法协作和安全信息通报机制"⟩
theorem rule_35cd305b4b5f_52 (e : Evidence) :
    review check_35cd305b4b5f_52 e = .missing ↔ gap check_35cd305b4b5f_52 e :=
  gap_iff check_35cd305b4b5f_52 e
example : tests check_35cd305b4b5f_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十三条（节选）　供水单位、现制现售饮用水生产经营者应当制定本单位生活饮用水安全突发事件应急方案，
制定文件
-/
def check_793aa82f8cb6_23 : Rule := ⟨.formulate, "供水单位、现制现售饮用水生产经营者", "本单位生活饮用水安全突发事件应急方案"⟩
theorem rule_793aa82f8cb6_23 (e : Evidence) :
    review check_793aa82f8cb6_23 e = .missing ↔ gap check_793aa82f8cb6_23 e :=
  gap_iff check_793aa82f8cb6_23 e
example : tests check_793aa82f8cb6_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十一条（节选）　编制新城区、旧城区改造及工业、产业园区规划，应当将相应区域的电网设施建设纳入其控制性详细规划。
纳入或列入事项
-/
def check_24a561237054_11 : Rule := ⟨.includeIn "其控制性详细规划", "编制新城区、旧城区改造及工业、产业园区规划，", "相应区域的电网设施建设"⟩
theorem rule_24a561237054_11 (e : Evidence) :
    review check_24a561237054_11 e = .missing ↔ gap check_24a561237054_11 e :=
  gap_iff check_24a561237054_11 e
example : tests check_24a561237054_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第八条（节选）　人民法院应当健全诉讼与非诉讼相衔接的矛盾纠纷化解工作机制，
健全或完善事项
-/
def check_0a64da2d4846_8 : Rule := ⟨.improve, "人民法院", "诉讼与非诉讼相衔接的矛盾纠纷化解工作机制"⟩
theorem rule_0a64da2d4846_8 (e : Evidence) :
    review check_0a64da2d4846_8 e = .missing ↔ gap check_0a64da2d4846_8 e :=
  gap_iff check_0a64da2d4846_8 e
example : tests check_0a64da2d4846_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十二条（节选）　人民法院应当健全案件繁简分流机制，
健全或完善事项
-/
def check_0a64da2d4846_32 : Rule := ⟨.improve, "人民法院", "案件繁简分流机制"⟩
theorem rule_0a64da2d4846_32 (e : Evidence) :
    review check_0a64da2d4846_32 e = .missing ↔ gap check_0a64da2d4846_32 e :=
  gap_iff check_0a64da2d4846_32 e
example : tests check_0a64da2d4846_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十一条（节选）　人民法院应当建立健全审判执行案件跟踪机制，
建立与健全事项
-/
def check_0a64da2d4846_41 : Rule := ⟨.both, "人民法院", "审判执行案件跟踪机制"⟩
theorem rule_0a64da2d4846_41 (e : Evidence) :
    review check_0a64da2d4846_41 e = .missing ↔ gap check_0a64da2d4846_41 e :=
  gap_iff check_0a64da2d4846_41 e
example : tests check_0a64da2d4846_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十四条（节选）　各级承担平安建设协调职责的机构应当将矛盾纠纷预防化解工作纳入平安建设考核。
纳入或列入事项
-/
def check_0a64da2d4846_44 : Rule := ⟨.includeIn "平安建设考核", "各级承担平安建设协调职责的机构", "矛盾纠纷预防化解工作"⟩
theorem rule_0a64da2d4846_44 (e : Evidence) :
    review check_0a64da2d4846_44 e = .missing ↔ gap check_0a64da2d4846_44 e :=
  gap_iff check_0a64da2d4846_44 e
example : tests check_0a64da2d4846_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第十四条（节选）　企业、高等院校、科研机构应当建立健全商业秘密保护制度，
建立与健全事项
-/
def check_564b468649c5_14 : Rule := ⟨.both, "企业、高等院校、科研机构", "商业秘密保护制度"⟩
theorem rule_564b468649c5_14 (e : Evidence) :
    review check_564b468649c5_14 e = .missing ↔ gap check_564b468649c5_14 e :=
  gap_iff check_564b468649c5_14 e
example : tests check_564b468649c5_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十三条（节选）　流域内市、县（区）人民政府应当建立节水投入保障和激励机制，
建立或设立事项
-/
def check_ae6cbba6408a_23 : Rule := ⟨.establish, "流域内市、县（区）人民政府", "节水投入保障和激励机制"⟩
theorem rule_ae6cbba6408a_23 (e : Evidence) :
    review check_ae6cbba6408a_23 e = .missing ↔ gap check_ae6cbba6408a_23 e :=
  gap_iff check_ae6cbba6408a_23 e
example : tests check_ae6cbba6408a_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十条（节选）　有关国家机关和法律、法规授权的具有管理公共事务职能的组织等，应当建立本行业、本领域信用评价机制，
建立或设立事项
-/
def check_8569de9331d4_30 : Rule := ⟨.establish, "有关国家机关和法律、法规授权的具有管理公共事务职能的组织等，", "本行业、本领域信用评价机制"⟩
theorem rule_8569de9331d4_30 (e : Evidence) :
    review check_8569de9331d4_30 e = .missing ↔ gap check_8569de9331d4_30 e :=
  gap_iff check_8569de9331d4_30 e
example : tests check_8569de9331d4_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十九条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织应当建立健全信用承诺制度，
建立与健全事项
-/
def check_8569de9331d4_39 : Rule := ⟨.both, "国家机关和法律、法规授权的具有管理公共事务职能的组织", "信用承诺制度"⟩
theorem rule_8569de9331d4_39 (e : Evidence) :
    review check_8569de9331d4_39 e = .missing ↔ gap check_8569de9331d4_39 e :=
  gap_iff check_8569de9331d4_39 e
example : tests check_8569de9331d4_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第十三条（节选）　使用机构应当建立真实、完整的终止妊娠药品购买、使用记录。
建立或设立事项
-/
def check_53e39423bf9b_13 : Rule := ⟨.establish, "使用机构", "真实、完整的终止妊娠药品购买、使用记录"⟩
theorem rule_53e39423bf9b_13 (e : Evidence) :
    review check_53e39423bf9b_13 e = .missing ↔ gap check_53e39423bf9b_13 e :=
  gap_iff check_53e39423bf9b_13 e
example : tests check_53e39423bf9b_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第十二条（节选）　教育行政部门、学校应当将禁毒知识纳入教育、教学内容，
纳入或列入事项
-/
def check_1856cfe5cbc9_12 : Rule := ⟨.includeIn "教育、教学内容", "教育行政部门、学校", "禁毒知识"⟩
theorem rule_1856cfe5cbc9_12 (e : Evidence) :
    review check_1856cfe5cbc9_12 e = .missing ↔ gap check_1856cfe5cbc9_12 e :=
  gap_iff check_1856cfe5cbc9_12 e
example : tests check_1856cfe5cbc9_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第二十三条（节选）　旅店、娱乐场所应当建立巡查制度，
建立或设立事项
-/
def check_1856cfe5cbc9_23 : Rule := ⟨.establish, "旅店、娱乐场所", "巡查制度"⟩
theorem rule_1856cfe5cbc9_23 (e : Evidence) :
    review check_1856cfe5cbc9_23 e = .missing ↔ gap check_1856cfe5cbc9_23 e :=
  gap_iff check_1856cfe5cbc9_23 e
example : tests check_1856cfe5cbc9_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十四条（节选）　县级以上人民政府应当将科普经费列入同级财政预算，
纳入或列入事项
-/
def check_2745e50a0608_24 : Rule := ⟨.includeIn "同级财政预算", "县级以上人民政府", "科普经费"⟩
theorem rule_2745e50a0608_24 (e : Evidence) :
    review check_2745e50a0608_24 e = .missing ↔ gap check_2745e50a0608_24 e :=
  gap_iff check_2745e50a0608_24 e
example : tests check_2745e50a0608_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第三十二条（节选）　利用财政性资金设立的科学技术研究开发机构应当建立现代院所制度，
建立或设立事项
-/
def check_f2dfcc3c08bb_32 : Rule := ⟨.establish, "利用财政性资金设立的科学技术研究开发机构", "现代院所制度"⟩
theorem rule_f2dfcc3c08bb_32 (e : Evidence) :
    review check_f2dfcc3c08bb_32 e = .missing ↔ gap check_f2dfcc3c08bb_32 e :=
  gap_iff check_f2dfcc3c08bb_32 e
example : tests check_f2dfcc3c08bb_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第十一条（节选）　县级以上红十字会应当建立红十字会人道救助体系，
建立或设立事项
-/
def check_1fd4b000f950_11 : Rule := ⟨.establish, "县级以上红十字会", "红十字会人道救助体系"⟩
theorem rule_1fd4b000f950_11 (e : Evidence) :
    review check_1fd4b000f950_11 e = .missing ↔ gap check_1fd4b000f950_11 e :=
  gap_iff check_1fd4b000f950_11 e
example : tests check_1fd4b000f950_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十二条（节选）　县级以上红十字会对接受的境外捐赠款物，应当建立专项审查监督制度。
建立或设立事项
-/
def check_1fd4b000f950_22 : Rule := ⟨.establish, "县级以上红十字会对接受的境外捐赠款物，", "专项审查监督制度"⟩
theorem rule_1fd4b000f950_22 (e : Evidence) :
    review check_1fd4b000f950_22 e = .missing ↔ gap check_1fd4b000f950_22 e :=
  gap_iff check_1fd4b000f950_22 e
example : tests check_1fd4b000f950_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第八条（节选）　红色资源保护传承工作协调机制应当建立红色资源保护传承专家委员会，
建立或设立事项
-/
def check_746700117999_8 : Rule := ⟨.establish, "红色资源保护传承工作协调机制", "红色资源保护传承专家委员会"⟩
theorem rule_746700117999_8 (e : Evidence) :
    review check_746700117999_8 e = .missing ↔ gap check_746700117999_8 e :=
  gap_iff check_746700117999_8 e
example : tests check_746700117999_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十五条（节选）　干部教育培训机构应当将红色文化教育纳入培训必修课程，
纳入或列入事项
-/
def check_746700117999_35 : Rule := ⟨.includeIn "培训必修课程", "干部教育培训机构", "红色文化教育"⟩
theorem rule_746700117999_35 (e : Evidence) :
    review check_746700117999_35 e = .missing ↔ gap check_746700117999_35 e :=
  gap_iff check_746700117999_35 e
example : tests check_746700117999_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十条（节选）　卫生健康、医疗保障等部门应当完善基本医疗保险社区服务制度，
健全或完善事项
-/
def check_7f384622ee36_30 : Rule := ⟨.improve, "卫生健康、医疗保障等部门", "基本医疗保险社区服务制度"⟩
theorem rule_7f384622ee36_30 (e : Evidence) :
    review check_7f384622ee36_30 e = .missing ↔ gap check_7f384622ee36_30 e :=
  gap_iff check_7f384622ee36_30 e
example : tests check_7f384622ee36_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第五条（节选）　省人民政府和边境所在地市、县人民政府应当将陆地国界及边境相关工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1ee18854a5aa_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府和边境所在地市、县人民政府", "陆地国界及边境相关工作"⟩
theorem rule_1ee18854a5aa_5 (e : Evidence) :
    review check_1ee18854a5aa_5 e = .missing ↔ gap check_1ee18854a5aa_5 e :=
  gap_iff check_1ee18854a5aa_5 e
example : tests check_1ee18854a5aa_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五条（节选）　县级以上人民政府应当建立健全道路交通安全工作协调机制，
建立与健全事项
-/
def check_00d78b626194_5 : Rule := ⟨.both, "县级以上人民政府", "道路交通安全工作协调机制"⟩
theorem rule_00d78b626194_5 (e : Evidence) :
    review check_00d78b626194_5 e = .missing ↔ gap check_00d78b626194_5 e :=
  gap_iff check_00d78b626194_5 e
example : tests check_00d78b626194_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第十条（节选）　发展改革、交通运输、自然资源、住建等部门应当将交通安全基础设施建设纳入道路建设规划，
纳入或列入事项
-/
def check_00d78b626194_10 : Rule := ⟨.includeIn "道路建设规划", "发展改革、交通运输、自然资源、住建等部门", "交通安全基础设施建设"⟩
theorem rule_00d78b626194_10 (e : Evidence) :
    review check_00d78b626194_10 e = .missing ↔ gap check_00d78b626194_10 e :=
  gap_iff check_00d78b626194_10 e
example : tests check_00d78b626194_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第十七条（节选）　教育行政部门、学校应当将道路交通安全教育纳入法制教育的内容。
纳入或列入事项
-/
def check_00d78b626194_17 : Rule := ⟨.includeIn "法制教育的内容", "教育行政部门、学校", "道路交通安全教育"⟩
theorem rule_00d78b626194_17 (e : Evidence) :
    review check_00d78b626194_17 e = .missing ↔ gap check_00d78b626194_17 e :=
  gap_iff check_00d78b626194_17 e
example : tests check_00d78b626194_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第十八条（节选）　机关、企业事业单位、社会团体以及其他组织应当建立健全内部交通安全制度，
建立与健全事项
-/
def check_00d78b626194_18 : Rule := ⟨.both, "机关、企业事业单位、社会团体以及其他组织", "内部交通安全制度"⟩
theorem rule_00d78b626194_18 (e : Evidence) :
    review check_00d78b626194_18 e = .missing ↔ gap check_00d78b626194_18 e :=
  gap_iff check_00d78b626194_18 e
example : tests check_00d78b626194_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第八十一条（节选）　县级以上人民政府应当制定道路交通事故应急处置预案，
制定文件
-/
def check_00d78b626194_81 : Rule := ⟨.formulate, "县级以上人民政府", "道路交通事故应急处置预案"⟩
theorem rule_00d78b626194_81 (e : Evidence) :
    review check_00d78b626194_81 e = .missing ↔ gap check_00d78b626194_81 e :=
  gap_iff check_00d78b626194_81 e
example : tests check_00d78b626194_81 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第四十一条（节选）　道路货物运输经营者运输超限物品时，应当制定道路运输组织方案，
制定文件
-/
def check_1e792596ecdc_41 : Rule := ⟨.formulate, "道路货物运输经营者运输超限物品时，", "道路运输组织方案"⟩
theorem rule_1e792596ecdc_41 (e : Evidence) :
    review check_1e792596ecdc_41 e = .missing ↔ gap check_1e792596ecdc_41 e :=
  gap_iff check_1e792596ecdc_41 e
example : tests check_1e792596ecdc_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第五十二条（节选）　邮政企业、快递企业应当建立受理用户投诉处理机制，
建立或设立事项
-/
def check_8bdce6e75612_52 : Rule := ⟨.establish, "邮政企业、快递企业", "受理用户投诉处理机制"⟩
theorem rule_8bdce6e75612_52 (e : Evidence) :
    review check_8bdce6e75612_52 e = .missing ↔ gap check_8bdce6e75612_52 e :=
  gap_iff check_8bdce6e75612_52 e
example : tests check_8bdce6e75612_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第六条（节选）　长城段落为行政区域边界的，其毗邻的县级以上人民政府应当建立沟通机制，
建立或设立事项
-/
def check_3652e865cf0c_6 : Rule := ⟨.establish, "长城段落为行政区域边界的，其毗邻的县级以上人民政府", "沟通机制"⟩
theorem rule_3652e865cf0c_6 (e : Evidence) :
    review check_3652e865cf0c_6 e = .missing ↔ gap check_3652e865cf0c_6 e :=
  gap_iff check_3652e865cf0c_6 e
example : tests check_3652e865cf0c_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第八条（节选）　省人民政府文化主管部门应当建立陇剧名剧、名家保护名录。
建立或设立事项
-/
def check_41afca0ff24d_8 : Rule := ⟨.establish, "省人民政府文化主管部门", "陇剧名剧、名家保护名录"⟩
theorem rule_41afca0ff24d_8 (e : Evidence) :
    review check_41afca0ff24d_8 e = .missing ↔ gap check_41afca0ff24d_8 e :=
  gap_iff check_41afca0ff24d_8 e
example : tests check_41afca0ff24d_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第三十五条（节选）　县级人民政府市场监督管理部门应当建立食品小作坊、小经营店和小摊点信用档案，
建立或设立事项
-/
def check_7331dedaea1a_35 : Rule := ⟨.establish, "县级人民政府市场监督管理部门", "食品小作坊、小经营店和小摊点信用档案"⟩
theorem rule_7331dedaea1a_35 (e : Evidence) :
    review check_7331dedaea1a_35 e = .missing ↔ gap check_7331dedaea1a_35 e :=
  gap_iff check_7331dedaea1a_35 e
example : tests check_7331dedaea1a_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二十二条（节选）　管委会应当建立健全安全保障制度，
建立与健全事项
-/
def check_d24f97614274_22 : Rule := ⟨.both, "管委会", "安全保障制度"⟩
theorem rule_d24f97614274_22 (e : Evidence) :
    review check_d24f97614274_22 e = .missing ↔ gap check_d24f97614274_22 e :=
  gap_iff check_d24f97614274_22 e
example : tests check_d24f97614274_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第六十七条（节选）　黄河流域县级以上人民政府应当建立能源高效利用制度，
建立或设立事项
-/
def check_480693c61ae8_67 : Rule := ⟨.establish, "黄河流域县级以上人民政府", "能源高效利用制度"⟩
theorem rule_480693c61ae8_67 (e : Evidence) :
    review check_480693c61ae8_67 e = .missing ↔ gap check_480693c61ae8_67 e :=
  gap_iff check_480693c61ae8_67 e
example : tests check_480693c61ae8_67 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
