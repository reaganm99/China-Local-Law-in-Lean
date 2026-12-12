import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第四十三条（节选）　地方各级人民政府和有关部门应当加强农村房屋安全管理，
加强工作
-/
def check_5137605e8517_43 : Rule := ⟨"地方各级人民政府和有关部门", .strengthen, "农村房屋安全管理"⟩
theorem rule_5137605e8517_43 (e : Evidence) :
    review check_5137605e8517_43 e = .missing ↔ gap check_5137605e8517_43 e :=
  gap_iff check_5137605e8517_43 e
example : tests check_5137605e8517_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十二条（节选）　卫生健康、教育、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育。
组织开展活动
-/
def check_eb2e8e50a99c_12 : Rule := ⟨"卫生健康、教育、新闻出版、广播电视等部门", .organizeConduct, "人口与计划生育宣传教育"⟩
theorem rule_eb2e8e50a99c_12 (e : Evidence) :
    review check_eb2e8e50a99c_12 e = .missing ↔ gap check_eb2e8e50a99c_12 e :=
  gap_iff check_eb2e8e50a99c_12 e
example : tests check_eb2e8e50a99c_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十二条（节选）　省人大常委会应当组织安排省人大代表开展年末视察和年中专题调研活动，
组织活动
-/
def check_9923312a773f_12 : Rule := ⟨"省人大常委会", .organize, "安排省人大代表开展年末视察和年中专题调研活动"⟩
theorem rule_9923312a773f_12 (e : Evidence) :
    review check_9923312a773f_12 e = .missing ↔ gap check_9923312a773f_12 e :=
  gap_iff check_9923312a773f_12 e
example : tests check_9923312a773f_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第二十三条（节选）　设区的市和县（市、区）人民政府及其有关部门应当加强对公用企事业单位运营的监督管理，
加强工作
-/
def check_db1269d466ad_23 : Rule := ⟨"设区的市和县（市、区）人民政府及其有关部门", .strengthen, "对公用企事业单位运营的监督管理"⟩
theorem rule_db1269d466ad_23 (e : Evidence) :
    review check_db1269d466ad_23 e = .missing ↔ gap check_db1269d466ad_23 e :=
  gap_iff check_db1269d466ad_23 e
example : tests check_db1269d466ad_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第八条（节选）　县级以上地方人民政府应当加强对制作传统工艺美术产品所需的矿产等天然原材料的保护和管理，
加强工作
-/
def check_3a6dba065945_8 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对制作传统工艺美术产品所需的矿产等天然原材料的保护和管理"⟩
theorem rule_3a6dba065945_8 (e : Evidence) :
    review check_3a6dba065945_8 e = .missing ↔ gap check_3a6dba065945_8 e :=
  gap_iff check_3a6dba065945_8 e
example : tests check_3a6dba065945_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第五条（节选）　省、无锡市、宜兴市人民政府应当加强对宜兴陶瓷高质量发展的组织领导，
加强工作
-/
def check_31fb58e69907_5 : Rule := ⟨"省、无锡市、宜兴市人民政府", .strengthen, "对宜兴陶瓷高质量发展的组织领导"⟩
theorem rule_31fb58e69907_5 (e : Evidence) :
    review check_31fb58e69907_5 e = .missing ↔ gap check_31fb58e69907_5 e :=
  gap_iff check_31fb58e69907_5 e
example : tests check_31fb58e69907_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第十八条（节选）　省、无锡市、宜兴市人民政府及其有关部门应当加强陶都城市品牌建设，
加强工作
-/
def check_31fb58e69907_18 : Rule := ⟨"省、无锡市、宜兴市人民政府及其有关部门", .strengthen, "陶都城市品牌建设"⟩
theorem rule_31fb58e69907_18 (e : Evidence) :
    review check_31fb58e69907_18 e = .missing ↔ gap check_31fb58e69907_18 e :=
  gap_iff check_31fb58e69907_18 e
example : tests check_31fb58e69907_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十五条（节选）　省、无锡市、宜兴市工业和信息化等部门应当加强信息化建设，
加强工作
-/
def check_31fb58e69907_25 : Rule := ⟨"省、无锡市、宜兴市工业和信息化等部门", .strengthen, "信息化建设"⟩
theorem rule_31fb58e69907_25 (e : Evidence) :
    review check_31fb58e69907_25 e = .missing ↔ gap check_31fb58e69907_25 e :=
  gap_iff check_31fb58e69907_25 e
example : tests check_31fb58e69907_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十一条（节选）　文化和旅游、新闻出版等部门应当加强对全民阅读推广活动的支持和指导。
加强工作
-/
def check_4e288de2f90d_31 : Rule := ⟨"文化和旅游、新闻出版等部门", .strengthen, "对全民阅读推广活动的支持和指导"⟩
theorem rule_4e288de2f90d_31 (e : Evidence) :
    review check_4e288de2f90d_31 e = .missing ↔ gap check_4e288de2f90d_31 e :=
  gap_iff check_4e288de2f90d_31 e
example : tests check_4e288de2f90d_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十一条（节选）　交通运输主管部门应当加强对有关公路工程质量的法律、法规和强制性标准执行情况的监督检查。
加强工作
-/
def check_e1ae4f51926f_21 : Rule := ⟨"交通运输主管部门", .strengthen, "对有关公路工程质量的法律、法规和强制性标准执行情况的监督检查"⟩
theorem rule_e1ae4f51926f_21 (e : Evidence) :
    review check_e1ae4f51926f_21 e = .missing ↔ gap check_e1ae4f51926f_21 e :=
  gap_iff check_e1ae4f51926f_21 e
example : tests check_e1ae4f51926f_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四十条（节选）　交通运输主管部门应当加强对施工路段现场的监督管理。
加强工作
-/
def check_e1ae4f51926f_40 : Rule := ⟨"交通运输主管部门", .strengthen, "对施工路段现场的监督管理"⟩
theorem rule_e1ae4f51926f_40 (e : Evidence) :
    review check_e1ae4f51926f_40 e = .missing ↔ gap check_e1ae4f51926f_40 e :=
  gap_iff check_e1ae4f51926f_40 e
example : tests check_e1ae4f51926f_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第十二条（节选）　省人民政府应当加强基本养老服务制度建设，
加强工作
-/
def check_56e31841522b_12 : Rule := ⟨"省人民政府", .strengthen, "基本养老服务制度建设"⟩
theorem rule_56e31841522b_12 (e : Evidence) :
    review check_56e31841522b_12 e = .missing ↔ gap check_56e31841522b_12 e :=
  gap_iff check_56e31841522b_12 e
example : tests check_56e31841522b_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第十四条（节选）　民政部门应当加强对专业评估组织的监督管理。
加强工作
-/
def check_56e31841522b_14 : Rule := ⟨"民政部门", .strengthen, "对专业评估组织的监督管理"⟩
theorem rule_56e31841522b_14 (e : Evidence) :
    review check_56e31841522b_14 e = .missing ↔ gap check_56e31841522b_14 e :=
  gap_iff check_56e31841522b_14 e
example : tests check_56e31841522b_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第五条（节选）　地方各级人民政府应当加强对农业机械化工作的领导，
加强工作
-/
def check_6b293e4f4efd_5 : Rule := ⟨"地方各级人民政府", .strengthen, "对农业机械化工作的领导"⟩
theorem rule_6b293e4f4efd_5 (e : Evidence) :
    review check_6b293e4f4efd_5 e = .missing ↔ gap check_6b293e4f4efd_5 e :=
  gap_iff check_6b293e4f4efd_5 e
example : tests check_6b293e4f4efd_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十条（节选）　农业机械管理部门应当加强对农业机械驾驶、操作、维修人员的职业技能培训和管理。
加强工作
-/
def check_6b293e4f4efd_10 : Rule := ⟨"农业机械管理部门", .strengthen, "对农业机械驾驶、操作、维修人员的职业技能培训和管理"⟩
theorem rule_6b293e4f4efd_10 (e : Evidence) :
    review check_6b293e4f4efd_10 e = .missing ↔ gap check_6b293e4f4efd_10 e :=
  gap_iff check_6b293e4f4efd_10 e
example : tests check_6b293e4f4efd_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十五条（节选）　农业农村主管部门应当加强渔业养殖水面的监测，
加强工作
-/
def check_65d92ce3a959_25 : Rule := ⟨"农业农村主管部门", .strengthen, "渔业养殖水面的监测"⟩
theorem rule_65d92ce3a959_25 (e : Evidence) :
    review check_65d92ce3a959_25 e = .missing ↔ gap check_65d92ce3a959_25 e :=
  gap_iff check_65d92ce3a959_25 e
example : tests check_65d92ce3a959_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第五条（节选）　省、设区的市和开发县人民政府应当加强对农业综合开发工作的领导，
加强工作
-/
def check_10687ce7411d_5 : Rule := ⟨"省、设区的市和开发县人民政府", .strengthen, "对农业综合开发工作的领导"⟩
theorem rule_10687ce7411d_5 (e : Evidence) :
    review check_10687ce7411d_5 e = .missing ↔ gap check_10687ce7411d_5 e :=
  gap_iff check_10687ce7411d_5 e
example : tests check_10687ce7411d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十八条（节选）　县（市、区）人民政府应当组织开展农村河道划界工作，
组织开展活动
-/
def check_f9e081984c0b_18 : Rule := ⟨"县（市、区）人民政府", .organizeConduct, "农村河道划界工作"⟩
theorem rule_f9e081984c0b_18 (e : Evidence) :
    review check_f9e081984c0b_18 e = .missing ↔ gap check_f9e081984c0b_18 e :=
  gap_iff check_f9e081984c0b_18 e
example : tests check_f9e081984c0b_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第五十五条（节选）　水行政主管部门应当加强对农村水利工作的指导和监督检查，
加强工作
-/
def check_f9e081984c0b_55 : Rule := ⟨"水行政主管部门", .strengthen, "对农村水利工作的指导和监督检查"⟩
theorem rule_f9e081984c0b_55 (e : Evidence) :
    review check_f9e081984c0b_55 e = .missing ↔ gap check_f9e081984c0b_55 e :=
  gap_iff check_f9e081984c0b_55 e
example : tests check_f9e081984c0b_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第三十一条（节选）　县级以上地方人民政府应当加强农村产权流转交易市场建设，
加强工作
-/
def check_59d375b99fa9_31 : Rule := ⟨"县级以上地方人民政府", .strengthen, "农村产权流转交易市场建设"⟩
theorem rule_59d375b99fa9_31 (e : Evidence) :
    review check_59d375b99fa9_31 e = .missing ↔ gap check_59d375b99fa9_31 e :=
  gap_iff check_59d375b99fa9_31 e
example : tests check_59d375b99fa9_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十五条（节选）　法制工作委员会应当加强对设区的市制定和调整立法规划、立法计划工作的协调和指导。
加强工作
-/
def check_b6c8d2f959a6_15 : Rule := ⟨"法制工作委员会", .strengthen, "对设区的市制定和调整立法规划、立法计划工作的协调和指导"⟩
theorem rule_b6c8d2f959a6_15 (e : Evidence) :
    review check_b6c8d2f959a6_15 e = .missing ↔ gap check_b6c8d2f959a6_15 e :=
  gap_iff check_b6c8d2f959a6_15 e
example : tests check_b6c8d2f959a6_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十四条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_b6c8d2f959a6_84 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_b6c8d2f959a6_84 (e : Evidence) :
    review check_b6c8d2f959a6_84 e = .missing ↔ gap check_b6c8d2f959a6_84 e :=
  gap_iff check_b6c8d2f959a6_84 e
example : tests check_b6c8d2f959a6_84 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第九条（节选）　医院协会、医师协会等行业协会应当加强行业自律，
加强工作
-/
def check_140d761491b5_9 : Rule := ⟨"医院协会、医师协会等行业协会", .strengthen, "行业自律"⟩
theorem rule_140d761491b5_9 (e : Evidence) :
    review check_140d761491b5_9 e = .missing ↔ gap check_140d761491b5_9 e :=
  gap_iff check_140d761491b5_9 e
example : tests check_140d761491b5_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十七条（节选）　人大常委会应当加强对其任命的国家机关工作人员的监督。
加强工作
-/
def check_b945cfbd49e3_37 : Rule := ⟨"人大常委会", .strengthen, "对其任命的国家机关工作人员的监督"⟩
theorem rule_b945cfbd49e3_37 (e : Evidence) :
    review check_b945cfbd49e3_37 e = .missing ↔ gap check_b945cfbd49e3_37 e :=
  gap_iff check_b945cfbd49e3_37 e
example : tests check_b945cfbd49e3_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第八条（节选）　哲学社会科学机构应当加强对本单位哲学社会科学工作的领导，
加强工作
-/
def check_2d0a2d9c3018_8 : Rule := ⟨"哲学社会科学机构", .strengthen, "对本单位哲学社会科学工作的领导"⟩
theorem rule_2d0a2d9c3018_8 (e : Evidence) :
    review check_2d0a2d9c3018_8 e = .missing ↔ gap check_2d0a2d9c3018_8 e :=
  gap_iff check_2d0a2d9c3018_8 e
example : tests check_2d0a2d9c3018_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六十二条（节选）　县级以上地方人民政府应当组织发展改革、科技、工业和信息化、生态环境、住房城乡建设（环境卫生）、交通运输、水利、农业农村、商务、文化和旅游、卫生健康、市场监管、林业、邮政管理等部门，
组织活动
-/
def check_b3896a6eb331_62 : Rule := ⟨"县级以上地方人民政府", .organize, "发展改革、科技、工业和信息化、生态环境、住房城乡建设（环境卫生）、交通运输、水利、农业农村、商务、文化和旅游、卫生健康、市场监管、林业、邮政管理等部门"⟩
theorem rule_b3896a6eb331_62 (e : Evidence) :
    review check_b3896a6eb331_62 e = .missing ↔ gap check_b3896a6eb331_62 e :=
  gap_iff check_b3896a6eb331_62 e
example : tests check_b3896a6eb331_62 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十六条（节选）　设区的市、县（市、区）人民政府应当组织自然资源、财政、人力资源社会保障等有关部门依法做好土地征收工作，
组织活动
-/
def check_9ab3ca9b6267_66 : Rule := ⟨"设区的市、县（市、区）人民政府", .organize, "自然资源、财政、人力资源社会保障等有关部门依法做好土地征收工作"⟩
theorem rule_9ab3ca9b6267_66 (e : Evidence) :
    review check_9ab3ca9b6267_66 e = .missing ↔ gap check_9ab3ca9b6267_66 e :=
  gap_iff check_9ab3ca9b6267_66 e
example : tests check_9ab3ca9b6267_66 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十七条（节选）　设区的市、县（市、区）人民政府应当组织自然资源、农业农村等有关部门依法对设施农业用地、宅基地管理开展行政指导，
组织活动
-/
def check_9ab3ca9b6267_67 : Rule := ⟨"设区的市、县（市、区）人民政府", .organize, "自然资源、农业农村等有关部门依法对设施农业用地、宅基地管理开展行政指导"⟩
theorem rule_9ab3ca9b6267_67 (e : Evidence) :
    review check_9ab3ca9b6267_67 e = .missing ↔ gap check_9ab3ca9b6267_67 e :=
  gap_iff check_9ab3ca9b6267_67 e
example : tests check_9ab3ca9b6267_67 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十八条（节选）　设区的市、县（市）人民政府应当组织发展改革、自然资源、住房城乡建设等有关部门，
组织活动
-/
def check_9ab3ca9b6267_68 : Rule := ⟨"设区的市、县（市）人民政府", .organize, "发展改革、自然资源、住房城乡建设等有关部门"⟩
theorem rule_9ab3ca9b6267_68 (e : Evidence) :
    review check_9ab3ca9b6267_68 e = .missing ↔ gap check_9ab3ca9b6267_68 e :=
  gap_iff check_9ab3ca9b6267_68 e
example : tests check_9ab3ca9b6267_68 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第十三条（节选）　省人民政府应当加强地方土壤污染防治标准体系建设，
加强工作
-/
def check_0a2b1f5bf235_13 : Rule := ⟨"省人民政府", .strengthen, "地方土壤污染防治标准体系建设"⟩
theorem rule_0a2b1f5bf235_13 (e : Evidence) :
    review check_0a2b1f5bf235_13 e = .missing ↔ gap check_0a2b1f5bf235_13 e :=
  gap_iff check_0a2b1f5bf235_13 e
example : tests check_0a2b1f5bf235_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第五条（节选）　县级以上地方人民政府应当加强对地名管理工作的组织领导，
加强工作
-/
def check_fb58d434371f_5 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对地名管理工作的组织领导"⟩
theorem rule_fb58d434371f_5 (e : Evidence) :
    review check_fb58d434371f_5 e = .missing ↔ gap check_fb58d434371f_5 e :=
  gap_iff check_fb58d434371f_5 e
example : tests check_fb58d434371f_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第五十一条（节选）　省、城市和县人民政府及其城乡规划主管部门应当加强对城乡规划编制、审批、实施、修改的监督检查。
加强工作
-/
def check_29cc7912d1b1_51 : Rule := ⟨"省、城市和县人民政府及其城乡规划主管部门", .strengthen, "对城乡规划编制、审批、实施、修改的监督检查"⟩
theorem rule_29cc7912d1b1_51 (e : Evidence) :
    review check_29cc7912d1b1_51 e = .missing ↔ gap check_29cc7912d1b1_51 e :=
  gap_iff check_29cc7912d1b1_51 e
example : tests check_29cc7912d1b1_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十九条（节选）　设区的市、县（市、区）人民政府应当加强智慧城管建设，
加强工作
-/
def check_1761c1f1f33c_49 : Rule := ⟨"设区的市、县（市、区）人民政府", .strengthen, "智慧城管建设"⟩
theorem rule_1761c1f1f33c_49 (e : Evidence) :
    review check_1761c1f1f33c_49 e = .missing ↔ gap check_1761c1f1f33c_49 e :=
  gap_iff check_1761c1f1f33c_49 e
example : tests check_1761c1f1f33c_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十五条（节选）　城镇污水集中处理设施主管部门应当加强对城镇污水集中处理设施运营的监督管理。
加强工作
-/
def check_f5c26ac4078e_25 : Rule := ⟨"城镇污水集中处理设施主管部门", .strengthen, "对城镇污水集中处理设施运营的监督管理"⟩
theorem rule_f5c26ac4078e_25 (e : Evidence) :
    review check_f5c26ac4078e_25 e = .missing ↔ gap check_f5c26ac4078e_25 e :=
  gap_iff check_f5c26ac4078e_25 e
example : tests check_f5c26ac4078e_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第三十六条（节选）　太湖流域市、县（市、区）人民政府应当组织住房城乡建设、自然资源、发展改革、生态环境、水利等部门，
组织活动
-/
def check_f5c26ac4078e_36 : Rule := ⟨"太湖流域市、县（市、区）人民政府", .organize, "住房城乡建设、自然资源、发展改革、生态环境、水利等部门"⟩
theorem rule_f5c26ac4078e_36 (e : Evidence) :
    review check_f5c26ac4078e_36 e = .missing ↔ gap check_f5c26ac4078e_36 e :=
  gap_iff check_f5c26ac4078e_36 e
example : tests check_f5c26ac4078e_36 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第四十条（节选）　农业农村部门应当加强对水产养殖的监督管理，
加强工作
-/
def check_f5c26ac4078e_40 : Rule := ⟨"农业农村部门", .strengthen, "对水产养殖的监督管理"⟩
theorem rule_f5c26ac4078e_40 (e : Evidence) :
    review check_f5c26ac4078e_40 e = .missing ↔ gap check_f5c26ac4078e_40 e :=
  gap_iff check_f5c26ac4078e_40 e
example : tests check_f5c26ac4078e_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第七条（节选）　国家机关、企业事业单位、人民团体和其他社会组织应当加强见义勇为宣传教育，
加强工作
-/
def check_2e4bcff4c1f2_7 : Rule := ⟨"国家机关、企业事业单位、人民团体和其他社会组织", .strengthen, "见义勇为宣传教育"⟩
theorem rule_2e4bcff4c1f2_7 (e : Evidence) :
    review check_2e4bcff4c1f2_7 e = .missing ↔ gap check_2e4bcff4c1f2_7 e :=
  gap_iff check_2e4bcff4c1f2_7 e
example : tests check_2e4bcff4c1f2_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十六条（节选）　国家机关、群团组织、企业事业单位和其他社会组织应当开展移风易俗、家庭美德和反家庭暴力宣传教育。
开展活动
-/
def check_d09616cdb5f5_46 : Rule := ⟨"国家机关、群团组织、企业事业单位和其他社会组织", .conduct, "移风易俗、家庭美德和反家庭暴力宣传教育"⟩
theorem rule_d09616cdb5f5_46 (e : Evidence) :
    review check_d09616cdb5f5_46 e = .missing ↔ gap check_d09616cdb5f5_46 e :=
  gap_iff check_d09616cdb5f5_46 e
example : tests check_d09616cdb5f5_46 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第五条（节选）　县级以上地方人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_003a0d56f5bc_5 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_003a0d56f5bc_5 (e : Evidence) :
    review check_003a0d56f5bc_5 e = .missing ↔ gap check_003a0d56f5bc_5 e :=
  gap_iff check_003a0d56f5bc_5 e
example : tests check_003a0d56f5bc_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第六条（节选）　旅游行业组织应当加强对会员的法治宣传和教育，
加强工作
-/
def check_744ed1c0d3b9_6 : Rule := ⟨"旅游行业组织", .strengthen, "对会员的法治宣传和教育"⟩
theorem rule_744ed1c0d3b9_6 (e : Evidence) :
    review check_744ed1c0d3b9_6 e = .missing ↔ gap check_744ed1c0d3b9_6 e :=
  gap_iff check_744ed1c0d3b9_6 e
example : tests check_744ed1c0d3b9_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第三十一条（节选）　无线电管理部门以及公安、气象、民航等部门和单位应当加强技术协作和信息共享，
加强工作
-/
def check_e2af60b177f9_31 : Rule := ⟨"无线电管理部门以及公安、气象、民航等部门和单位", .strengthen, "技术协作和信息共享"⟩
theorem rule_e2af60b177f9_31 (e : Evidence) :
    review check_e2af60b177f9_31 e = .missing ↔ gap check_e2af60b177f9_31 e :=
  gap_iff check_e2af60b177f9_31 e
example : tests check_e2af60b177f9_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第三十四条（节选）　无线电管理部门应当加强无线电管理一体化平台及应用系统建设，
加强工作
-/
def check_e2af60b177f9_34 : Rule := ⟨"无线电管理部门", .strengthen, "无线电管理一体化平台及应用系统建设"⟩
theorem rule_e2af60b177f9_34 (e : Evidence) :
    review check_e2af60b177f9_34 e = .missing ↔ gap check_e2af60b177f9_34 e :=
  gap_iff check_e2af60b177f9_34 e
example : tests check_e2af60b177f9_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三十四条（节选）　卫生、食品药品监督、质量技术监督、工商等行政部门应当加强对生产、销售儿童食品、药品、用品等的监督管理，
加强工作
-/
def check_46d6ebc11c89_34 : Rule := ⟨"卫生、食品药品监督、质量技术监督、工商等行政部门", .strengthen, "对生产、销售儿童食品、药品、用品等的监督管理"⟩
theorem rule_46d6ebc11c89_34 (e : Evidence) :
    review check_46d6ebc11c89_34 e = .missing ↔ gap check_46d6ebc11c89_34 e :=
  gap_iff check_46d6ebc11c89_34 e
example : tests check_46d6ebc11c89_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第四条（节选）　县级以上地方各级人民政府应当加强档案工作，
加强工作
-/
def check_65364a9ef3d4_4 : Rule := ⟨"县级以上地方各级人民政府", .strengthen, "档案工作"⟩
theorem rule_65364a9ef3d4_4 (e : Evidence) :
    review check_65364a9ef3d4_4 e = .missing ↔ gap check_65364a9ef3d4_4 e :=
  gap_iff check_65364a9ef3d4_4 e
example : tests check_65364a9ef3d4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第五条（节选）　县级以上地方人民政府应当加强对检验检测工作的领导，
加强工作
-/
def check_b8e7e3acf88d_5 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对检验检测工作的领导"⟩
theorem rule_b8e7e3acf88d_5 (e : Evidence) :
    review check_b8e7e3acf88d_5 e = .missing ↔ gap check_b8e7e3acf88d_5 e :=
  gap_iff check_b8e7e3acf88d_5 e
example : tests check_b8e7e3acf88d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第十一条（节选）　水库溢洪河道所在地地方人民政府应当加强水库溢洪河道的规划、建设与运行管理，
加强工作
-/
def check_d62f180aa3a4_11 : Rule := ⟨"水库溢洪河道所在地地方人民政府", .strengthen, "水库溢洪河道的规划、建设与运行管理"⟩
theorem rule_d62f180aa3a4_11 (e : Evidence) :
    review check_d62f180aa3a4_11 e = .missing ↔ gap check_d62f180aa3a4_11 e :=
  gap_iff check_d62f180aa3a4_11 e
example : tests check_d62f180aa3a4_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第三十八条（节选）　水行政主管部门应当加强水库水量、水质监测，
加强工作
-/
def check_d62f180aa3a4_38 : Rule := ⟨"水行政主管部门", .strengthen, "水库水量、水质监测"⟩
theorem rule_d62f180aa3a4_38 (e : Evidence) :
    review check_d62f180aa3a4_38 e = .missing ↔ gap check_d62f180aa3a4_38 e :=
  gap_iff check_d62f180aa3a4_38 e
example : tests check_d62f180aa3a4_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第五十五条（节选）　地方各级人民政府应当组织开展河道保洁、生态化治理，
组织开展活动
-/
def check_68c7c935e7ba_55 : Rule := ⟨"地方各级人民政府", .organizeConduct, "河道保洁、生态化治理"⟩
theorem rule_68c7c935e7ba_55 (e : Evidence) :
    review check_68c7c935e7ba_55 e = .missing ↔ gap check_68c7c935e7ba_55 e :=
  gap_iff check_68c7c935e7ba_55 e
example : tests check_68c7c935e7ba_55 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第六十六条（节选）　省人民政府和有关设区的市、县（市、区）人民政府应当加强长江、太湖、淮河、京杭运河、洪泽湖、微山湖等跨省水体水污染防治协作，
加强工作
-/
def check_68c7c935e7ba_66 : Rule := ⟨"省人民政府和有关设区的市、县（市、区）人民政府", .strengthen, "长江、太湖、淮河、京杭运河、洪泽湖、微山湖等跨省水体水污染防治协作"⟩
theorem rule_68c7c935e7ba_66 (e : Evidence) :
    review check_68c7c935e7ba_66 e = .missing ↔ gap check_68c7c935e7ba_66 e :=
  gap_iff check_68c7c935e7ba_66 e
example : tests check_68c7c935e7ba_66 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三十五条（节选）　相关设区的市、县（区）人民政府应当组织开展洪泽湖入湖河道排污口核查整治，
组织开展活动
-/
def check_5e510dac9013_35 : Rule := ⟨"相关设区的市、县（区）人民政府", .organizeConduct, "洪泽湖入湖河道排污口核查整治"⟩
theorem rule_5e510dac9013_35 (e : Evidence) :
    review check_5e510dac9013_35 e = .missing ↔ gap check_5e510dac9013_35 e :=
  gap_iff check_5e510dac9013_35 e
example : tests check_5e510dac9013_35 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第四十五条（节选）　相关县（区）人民政府应当加强洪泽湖和入湖河道水生植物的管理，
加强工作
-/
def check_5e510dac9013_45 : Rule := ⟨"相关县（区）人民政府", .strengthen, "洪泽湖和入湖河道水生植物的管理"⟩
theorem rule_5e510dac9013_45 (e : Evidence) :
    review check_5e510dac9013_45 e = .missing ↔ gap check_5e510dac9013_45 e :=
  gap_iff check_5e510dac9013_45 e
example : tests check_5e510dac9013_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二十七条（节选）　地方各级人民政府和测绘地理信息、新闻出版广电、民政、教育、网信等有关部门和单位应当加强对国家版图意识的宣传教育，
加强工作
-/
def check_c6c452e0011e_27 : Rule := ⟨"地方各级人民政府和测绘地理信息、新闻出版广电、民政、教育、网信等有关部门和单位", .strengthen, "对国家版图意识的宣传教育"⟩
theorem rule_c6c452e0011e_27 (e : Evidence) :
    review check_c6c452e0011e_27 e = .missing ↔ gap check_c6c452e0011e_27 e :=
  gap_iff check_c6c452e0011e_27 e
example : tests check_c6c452e0011e_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第三十六条（节选）　省、设区的市测绘地理信息主管部门应当组织建设地理信息公共服务平台，
组织活动
-/
def check_c6c452e0011e_36 : Rule := ⟨"省、设区的市测绘地理信息主管部门", .organize, "建设地理信息公共服务平台"⟩
theorem rule_c6c452e0011e_36 (e : Evidence) :
    review check_c6c452e0011e_36 e = .missing ↔ gap check_c6c452e0011e_36 e :=
  gap_iff check_c6c452e0011e_36 e
example : tests check_c6c452e0011e_36 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二十七条（节选）　沿海县级以上地方人民政府应当加强海洋生态环境保护，
加强工作
-/
def check_4a1e892b9c1c_27 : Rule := ⟨"沿海县级以上地方人民政府", .strengthen, "海洋生态环境保护"⟩
theorem rule_4a1e892b9c1c_27 (e : Evidence) :
    review check_4a1e892b9c1c_27 e = .missing ↔ gap check_4a1e892b9c1c_27 e :=
  gap_iff check_4a1e892b9c1c_27 e
example : tests check_4a1e892b9c1c_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第二十八条（节选）　地方各级人民政府、水行政主管部门应当加强对本行政区域内河流、湖泊范围内湿地的管理和保护，
加强工作
-/
def check_76bd6ac33b75_28 : Rule := ⟨"地方各级人民政府、水行政主管部门", .strengthen, "对本行政区域内河流、湖泊范围内湿地的管理和保护"⟩
theorem rule_76bd6ac33b75_28 (e : Evidence) :
    review check_76bd6ac33b75_28 e = .missing ↔ gap check_76bd6ac33b75_28 e :=
  gap_iff check_76bd6ac33b75_28 e
example : tests check_76bd6ac33b75_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第五十三条（节选）　县级以上地方人民政府应当加强燃气经营、使用环节以及燃气设施建设的安全管理，
加强工作
-/
def check_bd58f25bb91e_53 : Rule := ⟨"县级以上地方人民政府", .strengthen, "燃气经营、使用环节以及燃气设施建设的安全管理"⟩
theorem rule_bd58f25bb91e_53 (e : Evidence) :
    review check_bd58f25bb91e_53 e = .missing ↔ gap check_bd58f25bb91e_53 e :=
  gap_iff check_bd58f25bb91e_53 e
example : tests check_bd58f25bb91e_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第二十三条（节选）　负有安全生产监督管理职责的部门应当加强对生产经营单位安全风险辨识、评估、管控和报告情况的监督检查，
加强工作
-/
def check_b926d136596c_23 : Rule := ⟨"负有安全生产监督管理职责的部门", .strengthen, "对生产经营单位安全风险辨识、评估、管控和报告情况的监督检查"⟩
theorem rule_b926d136596c_23 (e : Evidence) :
    review check_b926d136596c_23 e = .missing ↔ gap check_b926d136596c_23 e :=
  gap_iff check_b926d136596c_23 e
example : tests check_b926d136596c_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六十三条（节选）　地方各级人民政府应当加强农业农村生态环境监管能力建设，
加强工作
-/
def check_494db03361b4_63 : Rule := ⟨"地方各级人民政府", .strengthen, "农业农村生态环境监管能力建设"⟩
theorem rule_494db03361b4_63 (e : Evidence) :
    review check_494db03361b4_63 e = .missing ↔ gap check_494db03361b4_63 e :=
  gap_iff check_494db03361b4_63 e
example : tests check_494db03361b4_63 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第二十条（节选）　社会保险行政部门及其社会保险经办机构、税务机关和财政部门应当加强社会保险费征收管理信息系统的建设，
加强工作
-/
def check_5503d16dbad6_20 : Rule := ⟨"社会保险行政部门及其社会保险经办机构、税务机关和财政部门", .strengthen, "社会保险费征收管理信息系统的建设"⟩
theorem rule_5503d16dbad6_20 (e : Evidence) :
    review check_5503d16dbad6_20 e = .missing ↔ gap check_5503d16dbad6_20 e :=
  gap_iff check_5503d16dbad6_20 e
example : tests check_5503d16dbad6_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第二十四条（节选）　税务机关应当加强内部管理和稽查，
加强工作
-/
def check_5503d16dbad6_24 : Rule := ⟨"税务机关", .strengthen, "内部管理和稽查"⟩
theorem rule_5503d16dbad6_24 (e : Evidence) :
    review check_5503d16dbad6_24 e = .missing ↔ gap check_5503d16dbad6_24 e :=
  gap_iff check_5503d16dbad6_24 e
example : tests check_5503d16dbad6_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第十七条（节选）　图书和电子音像出版、影视制作及发行放映机构应当加强社会科学普及作品的出版、制作和发行、放映。
加强工作
-/
def check_7c737ddaa256_17 : Rule := ⟨"图书和电子音像出版、影视制作及发行放映机构", .strengthen, "社会科学普及作品的出版、制作和发行、放映"⟩
theorem rule_7c737ddaa256_17 (e : Evidence) :
    review check_7c737ddaa256_17 e = .missing ↔ gap check_7c737ddaa256_17 e :=
  gap_iff check_7c737ddaa256_17 e
example : tests check_7c737ddaa256_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第十八条（节选）　文艺团体及其他文化机构应当加强社会科学普及作品的创作和演出。
加强工作
-/
def check_7c737ddaa256_18 : Rule := ⟨"文艺团体及其他文化机构", .strengthen, "社会科学普及作品的创作和演出"⟩
theorem rule_7c737ddaa256_18 (e : Evidence) :
    review check_7c737ddaa256_18 e = .missing ↔ gap check_7c737ddaa256_18 e :=
  gap_iff check_7c737ddaa256_18 e
example : tests check_7c737ddaa256_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第八条（节选）　省人民政府农业、林业主管部门应当加强对种质资源的保护，
加强工作
-/
def check_29db3561825c_8 : Rule := ⟨"省人民政府农业、林业主管部门", .strengthen, "对种质资源的保护"⟩
theorem rule_29db3561825c_8 (e : Evidence) :
    review check_29db3561825c_8 e = .missing ↔ gap check_29db3561825c_8 e :=
  gap_iff check_29db3561825c_8 e
example : tests check_29db3561825c_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第九条（节选）　设区的市、县（市、区）人民政府应当加强地方特色种质资源的收集保护和开发利用，
加强工作
-/
def check_29db3561825c_9 : Rule := ⟨"设区的市、县（市、区）人民政府", .strengthen, "地方特色种质资源的收集保护和开发利用"⟩
theorem rule_29db3561825c_9 (e : Evidence) :
    review check_29db3561825c_9 e = .missing ↔ gap check_29db3561825c_9 e :=
  gap_iff check_29db3561825c_9 e
example : tests check_29db3561825c_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十九条（节选）　影视生产、发行和放映单位应当加强科普影视作品的制作、发行和放映；
加强工作
-/
def check_612dcd9a0340_19 : Rule := ⟨"影视生产、发行和放映单位", .strengthen, "科普影视作品的制作、发行和放映"⟩
theorem rule_612dcd9a0340_19 (e : Evidence) :
    review check_612dcd9a0340_19 e = .missing ↔ gap check_612dcd9a0340_19 e :=
  gap_iff check_612dcd9a0340_19 e
example : tests check_612dcd9a0340_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第七条（节选）　县级以上地方人民政府应当加强对科学技术进步工作的组织和管理，
加强工作
-/
def check_1ee820d50066_7 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对科学技术进步工作的组织和管理"⟩
theorem rule_1ee820d50066_7 (e : Evidence) :
    review check_1ee820d50066_7 e = .missing ↔ gap check_1ee820d50066_7 e :=
  gap_iff check_1ee820d50066_7 e
example : tests check_1ee820d50066_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第四十条（节选）　县级以上地方人民政府应当加强科学技术人才培养和投入力度，
加强工作
-/
def check_1ee820d50066_40 : Rule := ⟨"县级以上地方人民政府", .strengthen, "科学技术人才培养和投入力度"⟩
theorem rule_1ee820d50066_40 (e : Evidence) :
    review check_1ee820d50066_40 e = .missing ↔ gap check_1ee820d50066_40 e :=
  gap_iff check_1ee820d50066_40 e
example : tests check_1ee820d50066_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十六条（节选）　上级人民政府应当加强对下级人民政府之间区域合作的组织、指导、协调和监督。
加强工作
-/
def check_9058c6e11002_26 : Rule := ⟨"上级人民政府", .strengthen, "对下级人民政府之间区域合作的组织、指导、协调和监督"⟩
theorem rule_9058c6e11002_26 (e : Evidence) :
    review check_9058c6e11002_26 e = .missing ↔ gap check_9058c6e11002_26 e :=
  gap_iff check_9058c6e11002_26 e
example : tests check_9058c6e11002_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十三条（节选）　财政部门应当加强对重大财税政策贯彻落实、遵守财经纪律情况以及预算统筹、国有资产盘活利用、预算单位银行账户零余额化管理等情况的监督。
加强工作
-/
def check_4f7a9ca15ba2_13 : Rule := ⟨"财政部门", .strengthen, "对重大财税政策贯彻落实、遵守财经纪律情况以及预算统筹、国有资产盘活利用、预算单位银行账户零余额化管理等情况的监督"⟩
theorem rule_4f7a9ca15ba2_13 (e : Evidence) :
    review check_4f7a9ca15ba2_13 e = .missing ↔ gap check_4f7a9ca15ba2_13 e :=
  gap_iff check_4f7a9ca15ba2_13 e
example : tests check_4f7a9ca15ba2_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十条（节选）　生态环境等部门应当组织开展水污染防治法律、法规和科学防治知识的宣传教育，
组织开展活动
-/
def check_0da37261e464_10 : Rule := ⟨"生态环境等部门", .organizeConduct, "水污染防治法律、法规和科学防治知识的宣传教育"⟩
theorem rule_0da37261e464_10 (e : Evidence) :
    review check_0da37261e464_10 e = .missing ↔ gap check_0da37261e464_10 e :=
  gap_iff check_0da37261e464_10 e
example : tests check_0da37261e464_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第三十三条（节选）　交通运输主管部门、海事管理机构应当加强对船舶污染防治的监督检查，
加强工作
-/
def check_0da37261e464_33 : Rule := ⟨"交通运输主管部门、海事管理机构", .strengthen, "对船舶污染防治的监督检查"⟩
theorem rule_0da37261e464_33 (e : Evidence) :
    review check_0da37261e464_33 e = .missing ↔ gap check_0da37261e464_33 e :=
  gap_iff check_0da37261e464_33 e
example : tests check_0da37261e464_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第八条（节选）　地方各级人民政府、有关部门和单位应当加强铁路安全宣传教育，
加强工作
-/
def check_3dd2126df802_8 : Rule := ⟨"地方各级人民政府、有关部门和单位", .strengthen, "铁路安全宣传教育"⟩
theorem rule_3dd2126df802_8 (e : Evidence) :
    review check_3dd2126df802_8 e = .missing ↔ gap check_3dd2126df802_8 e :=
  gap_iff check_3dd2126df802_8 e
example : tests check_3dd2126df802_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第五十一条（节选）　铁路运输企业、地方铁路管理部门以及其他有关部门应当加强视频监控的安全信息共享，
加强工作
-/
def check_3dd2126df802_51 : Rule := ⟨"铁路运输企业、地方铁路管理部门以及其他有关部门", .strengthen, "视频监控的安全信息共享"⟩
theorem rule_3dd2126df802_51 (e : Evidence) :
    review check_3dd2126df802_51 e = .missing ↔ gap check_3dd2126df802_51 e :=
  gap_iff check_3dd2126df802_51 e
example : tests check_3dd2126df802_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第三十七条（节选）　省有关部门应当加强长江两岸排污通道的研究，
加强工作
-/
def check_d9f6219c5c9a_37 : Rule := ⟨"省有关部门", .strengthen, "长江两岸排污通道的研究"⟩
theorem rule_d9f6219c5c9a_37 (e : Evidence) :
    review check_d9f6219c5c9a_37 e = .missing ↔ gap check_d9f6219c5c9a_37 e :=
  gap_iff check_d9f6219c5c9a_37 e
example : tests check_d9f6219c5c9a_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第十五条（节选）　沿江县级以上地方人民政府应当加强对利用船舶非法转移和倾倒固体废物行为的联防联控。
加强工作
-/
def check_f7c43b52ef60_15 : Rule := ⟨"沿江县级以上地方人民政府", .strengthen, "对利用船舶非法转移和倾倒固体废物行为的联防联控"⟩
theorem rule_f7c43b52ef60_15 (e : Evidence) :
    review check_f7c43b52ef60_15 e = .missing ↔ gap check_f7c43b52ef60_15 e :=
  gap_iff check_f7c43b52ef60_15 e
example : tests check_f7c43b52ef60_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十五条（节选）　县级以上地方人民政府应当加强防洪工程设施建设，
加强工作
-/
def check_3744af96fb70_35 : Rule := ⟨"县级以上地方人民政府", .strengthen, "防洪工程设施建设"⟩
theorem rule_3744af96fb70_35 (e : Evidence) :
    review check_3744af96fb70_35 e = .missing ↔ gap check_3744af96fb70_35 e :=
  gap_iff check_3744af96fb70_35 e
example : tests check_3744af96fb70_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第四十五条（节选）　县级以上地方人民政府负责管理地震工作的部门应当加强对地震监测台网的建设、运行的监督管理。
加强工作
-/
def check_63d1cbdae674_45 : Rule := ⟨"县级以上地方人民政府负责管理地震工作的部门", .strengthen, "对地震监测台网的建设、运行的监督管理"⟩
theorem rule_63d1cbdae674_45 (e : Evidence) :
    review check_63d1cbdae674_45 e = .missing ↔ gap check_63d1cbdae674_45 e :=
  gap_iff check_63d1cbdae674_45 e
example : tests check_63d1cbdae674_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第十八条（节选）　省高速公路管理机构和高速交警机构应当加强对施工现场和交通组织情况的监督管理。
加强工作
-/
def check_c88e4faede7c_18 : Rule := ⟨"省高速公路管理机构和高速交警机构", .strengthen, "对施工现场和交通组织情况的监督管理"⟩
theorem rule_c88e4faede7c_18 (e : Evidence) :
    review check_c88e4faede7c_18 e = .missing ↔ gap check_c88e4faede7c_18 e :=
  gap_iff check_c88e4faede7c_18 e
example : tests check_c88e4faede7c_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
