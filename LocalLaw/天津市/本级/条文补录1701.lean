import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第六条（节选）　市人民政府应当加强对示范区建设的组织领导，
加强工作
-/
def check_3a3560ea55e1_6 : Rule := ⟨"市人民政府", .strengthen, "对示范区建设的组织领导"⟩
theorem rule_3a3560ea55e1_6 (e : Evidence) :
    review check_3a3560ea55e1_6 e = .missing ↔ gap check_3a3560ea55e1_6 e :=
  gap_iff check_3a3560ea55e1_6 e
example : tests check_3a3560ea55e1_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十四条（节选）　市知识产权部门应当加强专利审查服务能力建设，
加强工作
-/
def check_2e1a026705c4_14 : Rule := ⟨"市知识产权部门", .strengthen, "专利审查服务能力建设"⟩
theorem rule_2e1a026705c4_14 (e : Evidence) :
    review check_2e1a026705c4_14 e = .missing ↔ gap check_2e1a026705c4_14 e :=
  gap_iff check_2e1a026705c4_14 e
example : tests check_2e1a026705c4_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十六条（节选）　相关行业组织应当加强自律管理，
加强工作
-/
def check_2e1a026705c4_16 : Rule := ⟨"相关行业组织", .strengthen, "自律管理"⟩
theorem rule_2e1a026705c4_16 (e : Evidence) :
    review check_2e1a026705c4_16 e = .missing ↔ gap check_2e1a026705c4_16 e :=
  gap_iff check_2e1a026705c4_16 e
example : tests check_2e1a026705c4_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十八条（节选）　市知识产权部门应当加强专利信息公共服务能力建设，
加强工作
-/
def check_2e1a026705c4_28 : Rule := ⟨"市知识产权部门", .strengthen, "专利信息公共服务能力建设"⟩
theorem rule_2e1a026705c4_28 (e : Evidence) :
    review check_2e1a026705c4_28 e = .missing ↔ gap check_2e1a026705c4_28 e :=
  gap_iff check_2e1a026705c4_28 e
example : tests check_2e1a026705c4_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十五条（节选）　市和区中医药主管部门应当加强名老中医药专家、学术流派、基层名老中医专家等传承工作室建设，
加强工作
-/
def check_fe8bfe3d2452_35 : Rule := ⟨"市和区中医药主管部门", .strengthen, "名老中医药专家、学术流派、基层名老中医专家等传承工作室建设"⟩
theorem rule_fe8bfe3d2452_35 (e : Evidence) :
    review check_fe8bfe3d2452_35 e = .missing ↔ gap check_fe8bfe3d2452_35 e :=
  gap_iff check_fe8bfe3d2452_35 e
example : tests check_fe8bfe3d2452_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十五条（节选）　中医药主管部门、市场监管和药监等部门应当加强中医药领域信用监管，
加强工作
-/
def check_fe8bfe3d2452_55 : Rule := ⟨"中医药主管部门、市场监管和药监等部门", .strengthen, "中医药领域信用监管"⟩
theorem rule_fe8bfe3d2452_55 (e : Evidence) :
    review check_fe8bfe3d2452_55 e = .missing ↔ gap check_fe8bfe3d2452_55 e :=
  gap_iff check_fe8bfe3d2452_55 e
example : tests check_fe8bfe3d2452_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十七条（节选）　新闻出版、广播电视等单位应当加强对义务植树意义和常识的宣传，
加强工作
-/
def check_89eb8488d368_17 : Rule := ⟨"新闻出版、广播电视等单位", .strengthen, "对义务植树意义和常识的宣传"⟩
theorem rule_89eb8488d368_17 (e : Evidence) :
    review check_89eb8488d368_17 e = .missing ↔ gap check_89eb8488d368_17 e :=
  gap_iff check_89eb8488d368_17 e
example : tests check_89eb8488d368_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十三条（节选）　农业农村、科技等部门应当加强农业种质资源的保护利用，
加强工作
-/
def check_a8975c7c9aa4_13 : Rule := ⟨"农业农村、科技等部门", .strengthen, "农业种质资源的保护利用"⟩
theorem rule_a8975c7c9aa4_13 (e : Evidence) :
    review check_a8975c7c9aa4_13 e = .missing ↔ gap check_a8975c7c9aa4_13 e :=
  gap_iff check_a8975c7c9aa4_13 e
example : tests check_a8975c7c9aa4_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十四条（节选）　市和相关区人民政府应当加强农产品地理标志管理和农业品牌创建、培育、保护，
加强工作
-/
def check_a8975c7c9aa4_14 : Rule := ⟨"市和相关区人民政府", .strengthen, "农产品地理标志管理和农业品牌创建、培育、保护"⟩
theorem rule_a8975c7c9aa4_14 (e : Evidence) :
    review check_a8975c7c9aa4_14 e = .missing ↔ gap check_a8975c7c9aa4_14 e :=
  gap_iff check_a8975c7c9aa4_14 e
example : tests check_a8975c7c9aa4_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十三条（节选）　各级人民政府应当加强乡村生态保护和环境治理，
加强工作
-/
def check_a8975c7c9aa4_33 : Rule := ⟨"各级人民政府", .strengthen, "乡村生态保护和环境治理"⟩
theorem rule_a8975c7c9aa4_33 (e : Evidence) :
    review check_a8975c7c9aa4_33 e = .missing ↔ gap check_a8975c7c9aa4_33 e :=
  gap_iff check_a8975c7c9aa4_33 e
example : tests check_a8975c7c9aa4_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十五条（节选）　市和相关区人民政府应当加强绿色生态屏障管控地区的建设、保护和管理，
加强工作
-/
def check_a8975c7c9aa4_35 : Rule := ⟨"市和相关区人民政府", .strengthen, "绿色生态屏障管控地区的建设、保护和管理"⟩
theorem rule_a8975c7c9aa4_35 (e : Evidence) :
    review check_a8975c7c9aa4_35 e = .missing ↔ gap check_a8975c7c9aa4_35 e :=
  gap_iff check_a8975c7c9aa4_35 e
example : tests check_a8975c7c9aa4_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十三条（节选）　市和区人民政府应当加强数字乡村建设，
加强工作
-/
def check_a8975c7c9aa4_53 : Rule := ⟨"市和区人民政府", .strengthen, "数字乡村建设"⟩
theorem rule_a8975c7c9aa4_53 (e : Evidence) :
    review check_a8975c7c9aa4_53 e = .missing ↔ gap check_a8975c7c9aa4_53 e :=
  gap_iff check_a8975c7c9aa4_53 e
example : tests check_a8975c7c9aa4_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十四条（节选）　教育、科技、财政、人力资源和社会保障等部门应当加强对高等学校在学科建设、专业设置、大学生创业就业指导服务等方面的政策支持。
加强工作
-/
def check_78f151ec4977_14 : Rule := ⟨"教育、科技、财政、人力资源和社会保障等部门", .strengthen, "对高等学校在学科建设、专业设置、大学生创业就业指导服务等方面的政策支持"⟩
theorem rule_78f151ec4977_14 (e : Evidence) :
    review check_78f151ec4977_14 e = .missing ↔ gap check_78f151ec4977_14 e :=
  gap_iff check_78f151ec4977_14 e
example : tests check_78f151ec4977_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十八条（节选）　市和区人大常委会应当加强对备案登记的规范性文件的主动审查工作，
加强工作
-/
def check_0c36f6d1d318_18 : Rule := ⟨"市和区人大常委会", .strengthen, "对备案登记的规范性文件的主动审查工作"⟩
theorem rule_0c36f6d1d318_18 (e : Evidence) :
    review check_0c36f6d1d318_18 e = .missing ↔ gap check_0c36f6d1d318_18 e :=
  gap_iff check_0c36f6d1d318_18 e
example : tests check_0c36f6d1d318_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第二十二条（节选）　法制工作委员会、相关专委会、工作机构应当加强沟通协作，
加强工作
-/
def check_0c36f6d1d318_22 : Rule := ⟨"法制工作委员会、相关专委会、工作机构", .strengthen, "沟通协作"⟩
theorem rule_0c36f6d1d318_22 (e : Evidence) :
    review check_0c36f6d1d318_22 e = .missing ↔ gap check_0c36f6d1d318_22 e :=
  gap_iff check_0c36f6d1d318_22 e
example : tests check_0c36f6d1d318_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十三条（节选）　市和区人大常委会应当加强备案审查队伍建设，
加强工作
-/
def check_0c36f6d1d318_43 : Rule := ⟨"市和区人大常委会", .strengthen, "备案审查队伍建设"⟩
theorem rule_0c36f6d1d318_43 (e : Evidence) :
    review check_0c36f6d1d318_43 e = .missing ↔ gap check_0c36f6d1d318_43 e :=
  gap_iff check_0c36f6d1d318_43 e
example : tests check_0c36f6d1d318_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十四条（节选）　市和区人大常委会应当加强备案审查工作信息化建设。
加强工作
-/
def check_0c36f6d1d318_44 : Rule := ⟨"市和区人大常委会", .strengthen, "备案审查工作信息化建设"⟩
theorem rule_0c36f6d1d318_44 (e : Evidence) :
    review check_0c36f6d1d318_44 e = .missing ↔ gap check_0c36f6d1d318_44 e :=
  gap_iff check_0c36f6d1d318_44 e
example : tests check_0c36f6d1d318_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第九条（节选）　市人大常委会应当加强对执法检查工作的统筹，
加强工作
-/
def check_9b878f7b56ad_9 : Rule := ⟨"市人大常委会", .strengthen, "对执法检查工作的统筹"⟩
theorem rule_9b878f7b56ad_9 (e : Evidence) :
    review check_9b878f7b56ad_9 e = .missing ↔ gap check_9b878f7b56ad_9 e :=
  gap_iff check_9b878f7b56ad_9 e
example : tests check_9b878f7b56ad_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第八条（节选）　常务委员会代表工作委员会应当加强同代表的日常联系，
加强工作
-/
def check_a6680a482672_8 : Rule := ⟨"常务委员会代表工作委员会", .strengthen, "同代表的日常联系"⟩
theorem rule_a6680a482672_8 (e : Evidence) :
    review check_a6680a482672_8 e = .missing ↔ gap check_a6680a482672_8 e :=
  gap_iff check_a6680a482672_8 e
example : tests check_a6680a482672_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第九条（节选）　各级人民政府应当加强服务型政府建设，
加强工作
-/
def check_f1fa9058ea0b_9 : Rule := ⟨"各级人民政府", .strengthen, "服务型政府建设"⟩
theorem rule_f1fa9058ea0b_9 (e : Evidence) :
    review check_f1fa9058ea0b_9 e = .missing ↔ gap check_f1fa9058ea0b_9 e :=
  gap_iff check_f1fa9058ea0b_9 e
example : tests check_f1fa9058ea0b_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十九条（节选）　各级人民政府应当加强政务诚信建设，
加强工作
-/
def check_f1fa9058ea0b_29 : Rule := ⟨"各级人民政府", .strengthen, "政务诚信建设"⟩
theorem rule_f1fa9058ea0b_29 (e : Evidence) :
    review check_f1fa9058ea0b_29 e = .missing ↔ gap check_f1fa9058ea0b_29 e :=
  gap_iff check_f1fa9058ea0b_29 e
example : tests check_f1fa9058ea0b_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十二条（节选）　市和区人民政府及其有关部门应当组织开展金融机构与中小企业的融资服务对接活动。
组织开展活动
-/
def check_f1fa9058ea0b_32 : Rule := ⟨"市和区人民政府及其有关部门", .organizeConduct, "金融机构与中小企业的融资服务对接活动"⟩
theorem rule_f1fa9058ea0b_32 (e : Evidence) :
    review check_f1fa9058ea0b_32 e = .missing ↔ gap check_f1fa9058ea0b_32 e :=
  gap_iff check_f1fa9058ea0b_32 e
example : tests check_f1fa9058ea0b_32 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十八条（节选）　行业协会、商会等行业组织应当加强行业指导和自律管理，
加强工作
-/
def check_f1fa9058ea0b_38 : Rule := ⟨"行业协会、商会等行业组织", .strengthen, "行业指导和自律管理"⟩
theorem rule_f1fa9058ea0b_38 (e : Evidence) :
    review check_f1fa9058ea0b_38 e = .missing ↔ gap check_f1fa9058ea0b_38 e :=
  gap_iff check_f1fa9058ea0b_38 e
example : tests check_f1fa9058ea0b_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第十条（节选）　供电企业应当加强对供电设施的保护，
加强工作
-/
def check_1932c9dd51bc_10 : Rule := ⟨"供电企业", .strengthen, "对供电设施的保护"⟩
theorem rule_1932c9dd51bc_10 (e : Evidence) :
    review check_1932c9dd51bc_10 e = .missing ↔ gap check_1932c9dd51bc_10 e :=
  gap_iff check_1932c9dd51bc_10 e
example : tests check_1932c9dd51bc_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三条（节选）　市和区县人民政府应当加强对促进中小企业发展工作的领导，
加强工作
-/
def check_fd08311c2ccb_3 : Rule := ⟨"市和区县人民政府", .strengthen, "对促进中小企业发展工作的领导"⟩
theorem rule_fd08311c2ccb_3 (e : Evidence) :
    review check_fd08311c2ccb_3 e = .missing ↔ gap check_fd08311c2ccb_3 e :=
  gap_iff check_fd08311c2ccb_3 e
example : tests check_fd08311c2ccb_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第七条（节选）　行业协会、行业商会等行业组织应当加强行业指导和自律管理，
加强工作
-/
def check_fd08311c2ccb_7 : Rule := ⟨"行业协会、行业商会等行业组织", .strengthen, "行业指导和自律管理"⟩
theorem rule_fd08311c2ccb_7 (e : Evidence) :
    review check_fd08311c2ccb_7 e = .missing ↔ gap check_fd08311c2ccb_7 e :=
  gap_iff check_fd08311c2ccb_7 e
example : tests check_fd08311c2ccb_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十一条（节选）　市人民政府及其有关部门应当组织开展金融机构与中小企业的融资服务对接活动，
组织开展活动
-/
def check_fd08311c2ccb_21 : Rule := ⟨"市人民政府及其有关部门", .organizeConduct, "金融机构与中小企业的融资服务对接活动"⟩
theorem rule_fd08311c2ccb_21 (e : Evidence) :
    review check_fd08311c2ccb_21 e = .missing ↔ gap check_fd08311c2ccb_21 e :=
  gap_iff check_fd08311c2ccb_21 e
example : tests check_fd08311c2ccb_21 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第十九条（节选）　商务、外事、投资促进、文化和旅游等部门以及贸易促进机构应当加强国际交流合作，
加强工作
-/
def check_cadd6af4b158_19 : Rule := ⟨"商务、外事、投资促进、文化和旅游等部门以及贸易促进机构", .strengthen, "国际交流合作"⟩
theorem rule_cadd6af4b158_19 (e : Evidence) :
    review check_cadd6af4b158_19 e = .missing ↔ gap check_cadd6af4b158_19 e :=
  gap_iff check_cadd6af4b158_19 e
example : tests check_cadd6af4b158_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第三条（节选）　市和区县人民政府应当加强商业发展工作的组织领导，
加强工作
-/
def check_40171d116b14_3 : Rule := ⟨"市和区县人民政府", .strengthen, "商业发展工作的组织领导"⟩
theorem rule_40171d116b14_3 (e : Evidence) :
    review check_40171d116b14_3 e = .missing ↔ gap check_40171d116b14_3 e :=
  gap_iff check_40171d116b14_3 e
example : tests check_40171d116b14_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第四条（节选）　市和区人民政府应当加强对促进智能制造发展工作的领导，
加强工作
-/
def check_e318fffd971c_4 : Rule := ⟨"市和区人民政府", .strengthen, "对促进智能制造发展工作的领导"⟩
theorem rule_e318fffd971c_4 (e : Evidence) :
    review check_e318fffd971c_4 e = .missing ↔ gap check_e318fffd971c_4 e :=
  gap_iff check_e318fffd971c_4 e
example : tests check_e318fffd971c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十四条（节选）　人力资源社会保障、教育等部门应当加强智能制造人才的引进和培养，
加强工作
-/
def check_e318fffd971c_24 : Rule := ⟨"人力资源社会保障、教育等部门", .strengthen, "智能制造人才的引进和培养"⟩
theorem rule_e318fffd971c_24 (e : Evidence) :
    review check_e318fffd971c_24 e = .missing ↔ gap check_e318fffd971c_24 e :=
  gap_iff check_e318fffd971c_24 e
example : tests check_e318fffd971c_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三十六条（节选）　人力资源和社会保障、教育、工业和信息化等部门应当加强智能网联汽车人才的引进和培养，
加强工作
-/
def check_2deb94a4c7e5_36 : Rule := ⟨"人力资源和社会保障、教育、工业和信息化等部门", .strengthen, "智能网联汽车人才的引进和培养"⟩
theorem rule_2deb94a4c7e5_36 (e : Evidence) :
    review check_2deb94a4c7e5_36 e = .missing ↔ gap check_2deb94a4c7e5_36 e :=
  gap_iff check_2deb94a4c7e5_36 e
example : tests check_2deb94a4c7e5_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第四条（节选）　市和相关区人民政府应当加强对海水淡化产业发展工作的领导，
加强工作
-/
def check_7dd19bbaff8f_4 : Rule := ⟨"市和相关区人民政府", .strengthen, "对海水淡化产业发展工作的领导"⟩
theorem rule_7dd19bbaff8f_4 (e : Evidence) :
    review check_7dd19bbaff8f_4 e = .missing ↔ gap check_7dd19bbaff8f_4 e :=
  gap_iff check_7dd19bbaff8f_4 e
example : tests check_7dd19bbaff8f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第八条（节选）　市和相关区人民政府及有关部门应当加强海水淡化科技创新能力建设，
加强工作
-/
def check_7dd19bbaff8f_8 : Rule := ⟨"市和相关区人民政府及有关部门", .strengthen, "海水淡化科技创新能力建设"⟩
theorem rule_7dd19bbaff8f_8 (e : Evidence) :
    review check_7dd19bbaff8f_8 e = .missing ↔ gap check_7dd19bbaff8f_8 e :=
  gap_iff check_7dd19bbaff8f_8 e
example : tests check_7dd19bbaff8f_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十七条（节选）　司法行政部门应当加强精神文明领域政府立法审核工作；
加强工作
-/
def check_11b3d906f18f_17 : Rule := ⟨"司法行政部门", .strengthen, "精神文明领域政府立法审核工作"⟩
theorem rule_11b3d906f18f_17 (e : Evidence) :
    review check_11b3d906f18f_17 e = .missing ↔ gap check_11b3d906f18f_17 e :=
  gap_iff check_11b3d906f18f_17 e
example : tests check_11b3d906f18f_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十八条（节选）　规划和自然资源、住房和城乡建设、文化和旅游等部门应当加强城市历史文化和特色风貌建筑的保护和利用，
加强工作
-/
def check_11b3d906f18f_18 : Rule := ⟨"规划和自然资源、住房和城乡建设、文化和旅游等部门", .strengthen, "城市历史文化和特色风貌建筑的保护和利用"⟩
theorem rule_11b3d906f18f_18 (e : Evidence) :
    review check_11b3d906f18f_18 e = .missing ↔ gap check_11b3d906f18f_18 e :=
  gap_iff check_11b3d906f18f_18 e
example : tests check_11b3d906f18f_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十条（节选）　城市管理部门应当加强市容环境综合整治，
加强工作
-/
def check_11b3d906f18f_20 : Rule := ⟨"城市管理部门", .strengthen, "市容环境综合整治"⟩
theorem rule_11b3d906f18f_20 (e : Evidence) :
    review check_11b3d906f18f_20 e = .missing ↔ gap check_11b3d906f18f_20 e :=
  gap_iff check_11b3d906f18f_20 e
example : tests check_11b3d906f18f_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第八条（节选）　市和区人民政府及其体育、教育、卫生健康等部门应当加强全民健身的宣传教育，
加强工作
-/
def check_ccea61a72eec_8 : Rule := ⟨"市和区人民政府及其体育、教育、卫生健康等部门", .strengthen, "全民健身的宣传教育"⟩
theorem rule_ccea61a72eec_8 (e : Evidence) :
    review check_ccea61a72eec_8 e = .missing ↔ gap check_ccea61a72eec_8 e :=
  gap_iff check_ccea61a72eec_8 e
example : tests check_ccea61a72eec_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十一条（节选）　市和区人民政府及其体育、教育等部门应当组织开展全民健身展示、指导、竞赛、表演等主题活动，
组织开展活动
-/
def check_ccea61a72eec_11 : Rule := ⟨"市和区人民政府及其体育、教育等部门", .organizeConduct, "全民健身展示、指导、竞赛、表演等主题活动"⟩
theorem rule_ccea61a72eec_11 (e : Evidence) :
    review check_ccea61a72eec_11 e = .missing ↔ gap check_ccea61a72eec_11 e :=
  gap_iff check_ccea61a72eec_11 e
example : tests check_ccea61a72eec_11 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十一条（节选）　国家机关、企业事业单位和其他组织应当组织本单位人员开展工前操、工间操和其他形式的健身活动；
组织活动
-/
def check_ccea61a72eec_21 : Rule := ⟨"国家机关、企业事业单位和其他组织", .organize, "本单位人员开展工前操、工间操和其他形式的健身活动"⟩
theorem rule_ccea61a72eec_21 (e : Evidence) :
    review check_ccea61a72eec_21 e = .missing ↔ gap check_ccea61a72eec_21 e :=
  gap_iff check_ccea61a72eec_21 e
example : tests check_ccea61a72eec_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第十五条（节选）　市人民政府应当加强航空应急救援力量建设，
加强工作
-/
def check_dfe24e93943f_15 : Rule := ⟨"市人民政府", .strengthen, "航空应急救援力量建设"⟩
theorem rule_dfe24e93943f_15 (e : Evidence) :
    review check_dfe24e93943f_15 e = .missing ↔ gap check_dfe24e93943f_15 e :=
  gap_iff check_dfe24e93943f_15 e
example : tests check_dfe24e93943f_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三十七条（节选）　市和区民政、卫生健康、医保等部门应当加强对医养结合机构的管理，
加强工作
-/
def check_c1f051990a50_37 : Rule := ⟨"市和区民政、卫生健康、医保等部门", .strengthen, "对医养结合机构的管理"⟩
theorem rule_c1f051990a50_37 (e : Evidence) :
    review check_c1f051990a50_37 e = .missing ↔ gap check_c1f051990a50_37 e :=
  gap_iff check_c1f051990a50_37 e
example : tests check_c1f051990a50_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第二十三条（节选）　农业机械化主管部门应当加强对农业机械服务组织的指导和管理。
加强工作
-/
def check_140d55b85f46_23 : Rule := ⟨"农业机械化主管部门", .strengthen, "对农业机械服务组织的指导和管理"⟩
theorem rule_140d55b85f46_23 (e : Evidence) :
    review check_140d55b85f46_23 e = .missing ↔ gap check_140d55b85f46_23 e :=
  gap_iff check_140d55b85f46_23 e
example : tests check_140d55b85f46_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第二十条（节选）　区人大常委会应当加强人大代表之家、人大代表联络站等平台建设，
加强工作
-/
def check_ce5d489fbbe3_20 : Rule := ⟨"区人大常委会", .strengthen, "人大代表之家、人大代表联络站等平台建设"⟩
theorem rule_ce5d489fbbe3_20 (e : Evidence) :
    review check_ce5d489fbbe3_20 e = .missing ↔ gap check_ce5d489fbbe3_20 e :=
  gap_iff check_ce5d489fbbe3_20 e
example : tests check_ce5d489fbbe3_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第二十三条（节选）　区人大常委会应当加强人大街道工委干部专业化建设，
加强工作
-/
def check_ce5d489fbbe3_23 : Rule := ⟨"区人大常委会", .strengthen, "人大街道工委干部专业化建设"⟩
theorem rule_ce5d489fbbe3_23 (e : Evidence) :
    review check_ce5d489fbbe3_23 e = .missing ↔ gap check_ce5d489fbbe3_23 e :=
  gap_iff check_ce5d489fbbe3_23 e
example : tests check_ce5d489fbbe3_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第五条（节选）　市发展改革部门应当加强对全市反食品浪费工作的组织协调；
加强工作
-/
def check_6a6e1f1f0643_5 : Rule := ⟨"市发展改革部门", .strengthen, "对全市反食品浪费工作的组织协调"⟩
theorem rule_6a6e1f1f0643_5 (e : Evidence) :
    review check_6a6e1f1f0643_5 e = .missing ↔ gap check_6a6e1f1f0643_5 e :=
  gap_iff check_6a6e1f1f0643_5 e
example : tests check_6a6e1f1f0643_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十七条（节选）　商务、市场监督管理、文化和旅游、教育等部门应当加强对食品浪费行为的日常监督检查，
加强工作
-/
def check_6a6e1f1f0643_27 : Rule := ⟨"商务、市场监督管理、文化和旅游、教育等部门", .strengthen, "对食品浪费行为的日常监督检查"⟩
theorem rule_6a6e1f1f0643_27 (e : Evidence) :
    review check_6a6e1f1f0643_27 e = .missing ↔ gap check_6a6e1f1f0643_27 e :=
  gap_iff check_6a6e1f1f0643_27 e
example : tests check_6a6e1f1f0643_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十九条（节选）　市司法行政部门应当加强对区司法行政部门投诉处理工作的指导、监督和检查，
加强工作
-/
def check_ee98dc9bc782_39 : Rule := ⟨"市司法行政部门", .strengthen, "对区司法行政部门投诉处理工作的指导、监督和检查"⟩
theorem rule_ee98dc9bc782_39 (e : Evidence) :
    review check_ee98dc9bc782_39 e = .missing ↔ gap check_ee98dc9bc782_39 e :=
  gap_iff check_ee98dc9bc782_39 e
example : tests check_ee98dc9bc782_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第二十五条（节选）　区人民政府应当组织区规划资源部门、农业农村部门和乡镇人民政府、街道办事处加强对本行政区域内设施农业用地的管理。
组织活动
-/
def check_a4b35057b5bb_25 : Rule := ⟨"区人民政府", .organize, "区规划资源部门、农业农村部门和乡镇人民政府、街道办事处加强对本行政区域内设施农业用地的管理"⟩
theorem rule_a4b35057b5bb_25 (e : Evidence) :
    review check_a4b35057b5bb_25 e = .missing ↔ gap check_a4b35057b5bb_25 e :=
  gap_iff check_a4b35057b5bb_25 e
example : tests check_a4b35057b5bb_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十一条（节选）　水务、农业农村、生态环境部门应当加强对城乡污水处理所产生污泥处理处置的监督管理。
加强工作
-/
def check_3edf90c2581f_21 : Rule := ⟨"水务、农业农村、生态环境部门", .strengthen, "对城乡污水处理所产生污泥处理处置的监督管理"⟩
theorem rule_3edf90c2581f_21 (e : Evidence) :
    review check_3edf90c2581f_21 e = .missing ↔ gap check_3edf90c2581f_21 e :=
  gap_iff check_3edf90c2581f_21 e
example : tests check_3edf90c2581f_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十二条（节选）　市和区人民政府、有关部门应当加强对城市更新工作的宣传引导，
加强工作
-/
def check_b8083ba54a43_12 : Rule := ⟨"市和区人民政府、有关部门", .strengthen, "对城市更新工作的宣传引导"⟩
theorem rule_b8083ba54a43_12 (e : Evidence) :
    review check_b8083ba54a43_12 e = .missing ↔ gap check_b8083ba54a43_12 e :=
  gap_iff check_b8083ba54a43_12 e
example : tests check_b8083ba54a43_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十八条（节选）　市住房城乡建设等有关部门和区人民政府应当组织实施城市更新年度实施计划，
组织实施事项
-/
def check_b8083ba54a43_18 : Rule := ⟨"市住房城乡建设等有关部门和区人民政府", .organizeImplement, "城市更新年度实施计划"⟩
theorem rule_b8083ba54a43_18 (e : Evidence) :
    review check_b8083ba54a43_18 e = .missing ↔ gap check_b8083ba54a43_18 e :=
  gap_iff check_b8083ba54a43_18 e
example : tests check_b8083ba54a43_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十七条（节选）　市和区住房建设部门应当组织编制年度城市体检评估报告，
组织活动
-/
def check_b8083ba54a43_37 : Rule := ⟨"市和区住房建设部门", .organize, "编制年度城市体检评估报告"⟩
theorem rule_b8083ba54a43_37 (e : Evidence) :
    review check_b8083ba54a43_37 e = .missing ↔ gap check_b8083ba54a43_37 e :=
  gap_iff check_b8083ba54a43_37 e
example : tests check_b8083ba54a43_37 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二条（节选）　城市道路管理部门应当加强科学技术研究工作，
加强工作
-/
def check_8bb03f697d33_2 : Rule := ⟨"城市道路管理部门", .strengthen, "科学技术研究工作"⟩
theorem rule_8bb03f697d33_2 (e : Evidence) :
    review check_8bb03f697d33_2 e = .missing ↔ gap check_8bb03f697d33_2 e :=
  gap_iff check_8bb03f697d33_2 e
example : tests check_8bb03f697d33_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第三十五条（节选）　药品监管部门应当加强对药品和医疗器械生产企业的监管。
加强工作
-/
def check_1b004e01d568_35 : Rule := ⟨"药品监管部门", .strengthen, "对药品和医疗器械生产企业的监管"⟩
theorem rule_1b004e01d568_35 (e : Evidence) :
    review check_1b004e01d568_35 e = .missing ↔ gap check_1b004e01d568_35 e :=
  gap_iff check_1b004e01d568_35 e
example : tests check_1b004e01d568_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十三条（节选）　医疗保险费征收机构应当加强对用人单位缴纳基本医疗保险费情况的检查。
加强工作
-/
def check_83ad3ddb4c04_13 : Rule := ⟨"医疗保险费征收机构", .strengthen, "对用人单位缴纳基本医疗保险费情况的检查"⟩
theorem rule_83ad3ddb4c04_13 (e : Evidence) :
    review check_83ad3ddb4c04_13 e = .missing ↔ gap check_83ad3ddb4c04_13 e :=
  gap_iff check_83ad3ddb4c04_13 e
example : tests check_83ad3ddb4c04_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第七条（节选）　市和区人民政府及其有关部门应当加强大运河文化遗产保护、传承和利用数字化、信息化、智能化建设，
加强工作
-/
def check_3456a7933764_7 : Rule := ⟨"市和区人民政府及其有关部门", .strengthen, "大运河文化遗产保护、传承和利用数字化、信息化、智能化建设"⟩
theorem rule_3456a7933764_7 (e : Evidence) :
    review check_3456a7933764_7 e = .missing ↔ gap check_3456a7933764_7 e :=
  gap_iff check_3456a7933764_7 e
example : tests check_3456a7933764_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十六条（节选）　学校应当加强对锅炉、压力容器、电梯等特种设备和电力、防雷等设施设备的安全管理，
加强工作
-/
def check_3812ede41d41_16 : Rule := ⟨"学校", .strengthen, "对锅炉、压力容器、电梯等特种设备和电力、防雷等设施设备的安全管理"⟩
theorem rule_3812ede41d41_16 (e : Evidence) :
    review check_3812ede41d41_16 e = .missing ↔ gap check_3812ede41d41_16 e :=
  gap_iff check_3812ede41d41_16 e
example : tests check_3812ede41d41_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十四条（节选）　生态环境行政部门应当加强对学校及其周边污染源的监督管理，
加强工作
-/
def check_3812ede41d41_34 : Rule := ⟨"生态环境行政部门", .strengthen, "对学校及其周边污染源的监督管理"⟩
theorem rule_3812ede41d41_34 (e : Evidence) :
    review check_3812ede41d41_34 e = .missing ↔ gap check_3812ede41d41_34 e :=
  gap_iff check_3812ede41d41_34 e
example : tests check_3812ede41d41_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十七条（节选）　市和区、县教育行政部门、学校应当加强教育教学研究和教育科研工作，
加强工作
-/
def check_a5d0d9d206bc_37 : Rule := ⟨"市和区、县教育行政部门、学校", .strengthen, "教育教学研究和教育科研工作"⟩
theorem rule_a5d0d9d206bc_37 (e : Evidence) :
    review check_a5d0d9d206bc_37 e = .missing ↔ gap check_a5d0d9d206bc_37 e :=
  gap_iff check_a5d0d9d206bc_37 e
example : tests check_a5d0d9d206bc_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十二条（节选）　学校应当组织学生开展形式多样的课外活动和社会实践活动，
组织活动
-/
def check_a5d0d9d206bc_42 : Rule := ⟨"学校", .organize, "学生开展形式多样的课外活动和社会实践活动"⟩
theorem rule_a5d0d9d206bc_42 (e : Evidence) :
    review check_a5d0d9d206bc_42 e = .missing ↔ gap check_a5d0d9d206bc_42 e :=
  gap_iff check_a5d0d9d206bc_42 e
example : tests check_a5d0d9d206bc_42 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第四条（节选）　市和区人民政府应当加强对农业技术推广工作的领导，
加强工作
-/
def check_dbe5e9489fa4_4 : Rule := ⟨"市和区人民政府", .strengthen, "对农业技术推广工作的领导"⟩
theorem rule_dbe5e9489fa4_4 (e : Evidence) :
    review check_dbe5e9489fa4_4 e = .missing ↔ gap check_dbe5e9489fa4_4 e :=
  gap_iff check_dbe5e9489fa4_4 e
example : tests check_dbe5e9489fa4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十三条（节选）　市和区人民政府及其卫生健康、医保等部门应当加强医疗、医保智能化信息平台建设，
加强工作
-/
def check_6fb6a990c229_13 : Rule := ⟨"市和区人民政府及其卫生健康、医保等部门", .strengthen, "医疗、医保智能化信息平台建设"⟩
theorem rule_6fb6a990c229_13 (e : Evidence) :
    review check_6fb6a990c229_13 e = .missing ↔ gap check_6fb6a990c229_13 e :=
  gap_iff check_6fb6a990c229_13 e
example : tests check_6fb6a990c229_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十四条（节选）　市和区人民政府及其人力资源社会保障、卫生健康等部门应当加强家庭医生签约服务人才队伍建设，
加强工作
-/
def check_6fb6a990c229_14 : Rule := ⟨"市和区人民政府及其人力资源社会保障、卫生健康等部门", .strengthen, "家庭医生签约服务人才队伍建设"⟩
theorem rule_6fb6a990c229_14 (e : Evidence) :
    review check_6fb6a990c229_14 e = .missing ↔ gap check_6fb6a990c229_14 e :=
  gap_iff check_6fb6a990c229_14 e
example : tests check_6fb6a990c229_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第四条（节选）　市市场监督管理部门应当加强信息化建设，
加强工作
-/
def check_7ca75783b055_4 : Rule := ⟨"市市场监督管理部门", .strengthen, "信息化建设"⟩
theorem rule_7ca75783b055_4 (e : Evidence) :
    review check_7ca75783b055_4 e = .missing ↔ gap check_7ca75783b055_4 e :=
  gap_iff check_7ca75783b055_4 e
example : tests check_7ca75783b055_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第三十三条（节选）　城市管理部门应当加强对道路和其他公共场地清扫保洁质量的监督。
加强工作
-/
def check_d33e5e249ba3_33 : Rule := ⟨"城市管理部门", .strengthen, "对道路和其他公共场地清扫保洁质量的监督"⟩
theorem rule_d33e5e249ba3_33 (e : Evidence) :
    review check_d33e5e249ba3_33 e = .missing ↔ gap check_d33e5e249ba3_33 e :=
  gap_iff check_d33e5e249ba3_33 e
example : tests check_d33e5e249ba3_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十五条（节选）　卫生健康、公安、民政、医疗保障等部门应当组织做好信息采集、看护管理、医疗诊治、困难救助等服务，
组织活动
-/
def check_28bde0b0a6f8_35 : Rule := ⟨"卫生健康、公安、民政、医疗保障等部门", .organize, "做好信息采集、看护管理、医疗诊治、困难救助等服务"⟩
theorem rule_28bde0b0a6f8_35 (e : Evidence) :
    review check_28bde0b0a6f8_35 e = .missing ↔ gap check_28bde0b0a6f8_35 e :=
  gap_iff check_28bde0b0a6f8_35 e
example : tests check_28bde0b0a6f8_35 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十九条（节选）　市和区人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_28bde0b0a6f8_49 : Rule := ⟨"市和区人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_28bde0b0a6f8_49 (e : Evidence) :
    review check_28bde0b0a6f8_49 e = .missing ↔ gap check_28bde0b0a6f8_49 e :=
  gap_iff check_28bde0b0a6f8_49 e
example : tests check_28bde0b0a6f8_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十条（节选）　市场监管部门和其他有关部门应当加强沟通、密切配合，
加强工作
-/
def check_28bde0b0a6f8_50 : Rule := ⟨"市场监管部门和其他有关部门", .strengthen, "沟通、密切配合"⟩
theorem rule_28bde0b0a6f8_50 (e : Evidence) :
    review check_28bde0b0a6f8_50 e = .missing ↔ gap check_28bde0b0a6f8_50 e :=
  gap_iff check_28bde0b0a6f8_50 e
example : tests check_28bde0b0a6f8_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四条（节选）　市和区人民政府应当加强建筑节能工作的领导，
加强工作
-/
def check_733c1a1fa6bb_4 : Rule := ⟨"市和区人民政府", .strengthen, "建筑节能工作的领导"⟩
theorem rule_733c1a1fa6bb_4 (e : Evidence) :
    review check_733c1a1fa6bb_4 e = .missing ↔ gap check_733c1a1fa6bb_4 e :=
  gap_iff check_733c1a1fa6bb_4 e
example : tests check_733c1a1fa6bb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第五条（节选）　市人民政府应当加强对京津冀一卡通工作的领导，
加强工作
-/
def check_40bc20663135_5 : Rule := ⟨"市人民政府", .strengthen, "对京津冀一卡通工作的领导"⟩
theorem rule_40bc20663135_5 (e : Evidence) :
    review check_40bc20663135_5 e = .missing ↔ gap check_40bc20663135_5 e :=
  gap_iff check_40bc20663135_5 e
example : tests check_40bc20663135_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十三条（节选）　项目单位应当加强市级政府投资项目的前期工作，
加强工作
-/
def check_b1a2fea0e82d_13 : Rule := ⟨"项目单位", .strengthen, "市级政府投资项目的前期工作"⟩
theorem rule_b1a2fea0e82d_13 (e : Evidence) :
    review check_b1a2fea0e82d_13 e = .missing ↔ gap check_b1a2fea0e82d_13 e :=
  gap_iff check_b1a2fea0e82d_13 e
example : tests check_b1a2fea0e82d_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第三条（节选）　市教育督导委员会应当加强对区教育督导委员会的指导和管理。
加强工作
-/
def check_3335d2aa1361_3 : Rule := ⟨"市教育督导委员会", .strengthen, "对区教育督导委员会的指导和管理"⟩
theorem rule_3335d2aa1361_3 (e : Evidence) :
    review check_3335d2aa1361_3 e = .missing ↔ gap check_3335d2aa1361_3 e :=
  gap_iff check_3335d2aa1361_3 e
example : tests check_3335d2aa1361_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第五条（节选）　市、区人民政府应当加强对教育督导工作的领导，
加强工作
-/
def check_3335d2aa1361_5 : Rule := ⟨"市、区人民政府", .strengthen, "对教育督导工作的领导"⟩
theorem rule_3335d2aa1361_5 (e : Evidence) :
    review check_3335d2aa1361_5 e = .missing ↔ gap check_3335d2aa1361_5 e :=
  gap_iff check_3335d2aa1361_5 e
example : tests check_3335d2aa1361_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十二条（节选）　市和区人民政府应当加强旅游公共信息和咨询平台建设，
加强工作
-/
def check_5945dc7423fb_32 : Rule := ⟨"市和区人民政府", .strengthen, "旅游公共信息和咨询平台建设"⟩
theorem rule_5945dc7423fb_32 (e : Evidence) :
    review check_5945dc7423fb_32 e = .missing ↔ gap check_5945dc7423fb_32 e :=
  gap_iff check_5945dc7423fb_32 e
example : tests check_5945dc7423fb_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十三条（节选）　市和区人民政府及其有关部门应当加强保护旅游资源和环境的宣传，
加强工作
-/
def check_5945dc7423fb_43 : Rule := ⟨"市和区人民政府及其有关部门", .strengthen, "保护旅游资源和环境的宣传"⟩
theorem rule_5945dc7423fb_43 (e : Evidence) :
    review check_5945dc7423fb_43 e = .missing ↔ gap check_5945dc7423fb_43 e :=
  gap_iff check_5945dc7423fb_43 e
example : tests check_5945dc7423fb_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十条（节选）　无线电有关行业组织应当加强行业自律和诚信建设，
加强工作
-/
def check_a9f4e770646b_10 : Rule := ⟨"无线电有关行业组织", .strengthen, "行业自律和诚信建设"⟩
theorem rule_a9f4e770646b_10 (e : Evidence) :
    review check_a9f4e770646b_10 e = .missing ↔ gap check_a9f4e770646b_10 e :=
  gap_iff check_a9f4e770646b_10 e
example : tests check_a9f4e770646b_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第六条（节选）　市和区人民政府及其有关部门应当加强档案宣传教育工作，
加强工作
-/
def check_a01d2347a516_6 : Rule := ⟨"市和区人民政府及其有关部门", .strengthen, "档案宣传教育工作"⟩
theorem rule_a01d2347a516_6 (e : Evidence) :
    review check_a01d2347a516_6 e = .missing ↔ gap check_a01d2347a516_6 e :=
  gap_iff check_a01d2347a516_6 e
example : tests check_a01d2347a516_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第五条（节选）　市和区、县人民政府应当加强基层残疾人组织建设，
加强工作
-/
def check_f1feda06fcc4_5 : Rule := ⟨"市和区、县人民政府", .strengthen, "基层残疾人组织建设"⟩
theorem rule_f1feda06fcc4_5 (e : Evidence) :
    review check_f1feda06fcc4_5 e = .missing ↔ gap check_f1feda06fcc4_5 e :=
  gap_iff check_f1feda06fcc4_5 e
example : tests check_f1feda06fcc4_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第十条（节选）　各级人民政府、有关单位应当加强对民营经济组织及其经营者创新创造等先进事迹的宣传报道，
加强工作
-/
def check_faf73ea8e947_10 : Rule := ⟨"各级人民政府、有关单位", .strengthen, "对民营经济组织及其经营者创新创造等先进事迹的宣传报道"⟩
theorem rule_faf73ea8e947_10 (e : Evidence) :
    review check_faf73ea8e947_10 e = .missing ↔ gap check_faf73ea8e947_10 e :=
  gap_iff check_faf73ea8e947_10 e
example : tests check_faf73ea8e947_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第二十六条（节选）　市和区人民政府及其有关部门应当组织开展金融机构与民营经济组织的融资服务对接活动，
组织开展活动
-/
def check_faf73ea8e947_26 : Rule := ⟨"市和区人民政府及其有关部门", .organizeConduct, "金融机构与民营经济组织的融资服务对接活动"⟩
theorem rule_faf73ea8e947_26 (e : Evidence) :
    review check_faf73ea8e947_26 e = .missing ↔ gap check_faf73ea8e947_26 e :=
  gap_iff check_faf73ea8e947_26 e
example : tests check_faf73ea8e947_26 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第八条（节选）　市和区人民政府及有关部门、气象主管机构应当组织开展气候资源保护和开发利用基本知识、法律法规的普及和宣传教育，
组织开展活动
-/
def check_b1d0296d60e2_8 : Rule := ⟨"市和区人民政府及有关部门、气象主管机构", .organizeConduct, "气候资源保护和开发利用基本知识、法律法规的普及和宣传教育"⟩
theorem rule_b1d0296d60e2_8 (e : Evidence) :
    review check_b1d0296d60e2_8 e = .missing ↔ gap check_b1d0296d60e2_8 e :=
  gap_iff check_b1d0296d60e2_8 e
example : tests check_b1d0296d60e2_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第四条（节选）　市和区、县人民政府应当加强气象灾害防御工作的组织和领导，
加强工作
-/
def check_33053375771f_4 : Rule := ⟨"市和区、县人民政府", .strengthen, "气象灾害防御工作的组织和领导"⟩
theorem rule_33053375771f_4 (e : Evidence) :
    review check_33053375771f_4 e = .missing ↔ gap check_33053375771f_4 e :=
  gap_iff check_33053375771f_4 e
example : tests check_33053375771f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第九条（节选）　市和区、县人民政府应当组织气象主管机构和有关部门开展气象灾害普查，
组织活动
-/
def check_33053375771f_9 : Rule := ⟨"市和区、县人民政府", .organize, "气象主管机构和有关部门开展气象灾害普查"⟩
theorem rule_33053375771f_9 (e : Evidence) :
    review check_33053375771f_9 e = .missing ↔ gap check_33053375771f_9 e :=
  gap_iff check_33053375771f_9 e
example : tests check_33053375771f_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十八条（节选）　各级各类学校应当加强青少年法治教育，
加强工作
-/
def check_aac27703cae1_18 : Rule := ⟨"各级各类学校", .strengthen, "青少年法治教育"⟩
theorem rule_aac27703cae1_18 (e : Evidence) :
    review check_aac27703cae1_18 e = .missing ↔ gap check_aac27703cae1_18 e :=
  gap_iff check_aac27703cae1_18 e
example : tests check_aac27703cae1_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三条（节选）　市和区人民政府应当加强对测绘工作的领导，
加强工作
-/
def check_fdd73ddfb5d6_3 : Rule := ⟨"市和区人民政府", .strengthen, "对测绘工作的领导"⟩
theorem rule_fdd73ddfb5d6_3 (e : Evidence) :
    review check_fdd73ddfb5d6_3 e = .missing ↔ gap check_fdd73ddfb5d6_3 e :=
  gap_iff check_fdd73ddfb5d6_3 e
example : tests check_fdd73ddfb5d6_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十六条（节选）　规划资源部门应当加强对测绘活动的监督管理，
加强工作
-/
def check_fdd73ddfb5d6_36 : Rule := ⟨"规划资源部门", .strengthen, "对测绘活动的监督管理"⟩
theorem rule_fdd73ddfb5d6_36 (e : Evidence) :
    review check_fdd73ddfb5d6_36 e = .missing ↔ gap check_fdd73ddfb5d6_36 e :=
  gap_iff check_fdd73ddfb5d6_36 e
example : tests check_fdd73ddfb5d6_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第七条（节选）　市和区发展改革部门应当加强对公共信用管理机构的监督管理。
加强工作
-/
def check_3f085cebdfae_7 : Rule := ⟨"市和区发展改革部门", .strengthen, "对公共信用管理机构的监督管理"⟩
theorem rule_3f085cebdfae_7 (e : Evidence) :
    review check_3f085cebdfae_7 e = .missing ↔ gap check_3f085cebdfae_7 e :=
  gap_iff check_3f085cebdfae_7 e
example : tests check_3f085cebdfae_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第十八条（节选）　新闻出版、文化广播影视等部门应当组织有关单位面向社会开展禁毒宣传教育。
组织活动
-/
def check_059695ed251c_18 : Rule := ⟨"新闻出版、文化广播影视等部门", .organize, "有关单位面向社会开展禁毒宣传教育"⟩
theorem rule_059695ed251c_18 (e : Evidence) :
    review check_059695ed251c_18 e = .missing ↔ gap check_059695ed251c_18 e :=
  gap_iff check_059695ed251c_18 e
example : tests check_059695ed251c_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十八条（节选）　市和区人民政府及有关部门、单位应当加强科学技术人才队伍建设，
加强工作
-/
def check_31d3ab42cd18_38 : Rule := ⟨"市和区人民政府及有关部门、单位", .strengthen, "科学技术人才队伍建设"⟩
theorem rule_31d3ab42cd18_38 (e : Evidence) :
    review check_31d3ab42cd18_38 e = .missing ↔ gap check_31d3ab42cd18_38 e :=
  gap_iff check_31d3ab42cd18_38 e
example : tests check_31d3ab42cd18_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六条（节选）　市和区人民政府及其有关部门应当加强应急专业人才队伍建设，
加强工作
-/
def check_17aebc376d83_6 : Rule := ⟨"市和区人民政府及其有关部门", .strengthen, "应急专业人才队伍建设"⟩
theorem rule_17aebc376d83_6 (e : Evidence) :
    review check_17aebc376d83_6 e = .missing ↔ gap check_17aebc376d83_6 e :=
  gap_iff check_17aebc376d83_6 e
example : tests check_17aebc376d83_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四十八条（节选）　市和相关区人民政府应当加强农产品地理标志和商标专用权保护，
加强工作
-/
def check_23a30bbbffe6_48 : Rule := ⟨"市和相关区人民政府", .strengthen, "农产品地理标志和商标专用权保护"⟩
theorem rule_23a30bbbffe6_48 (e : Evidence) :
    review check_23a30bbbffe6_48 e = .missing ↔ gap check_23a30bbbffe6_48 e :=
  gap_iff check_23a30bbbffe6_48 e
example : tests check_23a30bbbffe6_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十四条（节选）　交通运输、粮食和储备等部门应当加强粮食应急运输能力建设，
加强工作
-/
def check_23a30bbbffe6_54 : Rule := ⟨"交通运输、粮食和储备等部门", .strengthen, "粮食应急运输能力建设"⟩
theorem rule_23a30bbbffe6_54 (e : Evidence) :
    review check_23a30bbbffe6_54 e = .missing ↔ gap check_23a30bbbffe6_54 e :=
  gap_iff check_23a30bbbffe6_54 e
example : tests check_23a30bbbffe6_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第六十九条（节选）　发展改革、农业农村、粮食和储备等部门应当加强粮食安全信用体系建设，
加强工作
-/
def check_23a30bbbffe6_69 : Rule := ⟨"发展改革、农业农村、粮食和储备等部门", .strengthen, "粮食安全信用体系建设"⟩
theorem rule_23a30bbbffe6_69 (e : Evidence) :
    review check_23a30bbbffe6_69 e = .missing ↔ gap check_23a30bbbffe6_69 e :=
  gap_iff check_23a30bbbffe6_69 e
example : tests check_23a30bbbffe6_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十三条（节选）　城市管理主管部门、林业行政主管部门应当组织专家对不同绿化用地适宜种植的树种和其它植物品种进行论证，
组织活动
-/
def check_99faa2112e8c_33 : Rule := ⟨"城市管理主管部门、林业行政主管部门", .organize, "专家对不同绿化用地适宜种植的树种和其它植物品种进行论证"⟩
theorem rule_99faa2112e8c_33 (e : Evidence) :
    review check_99faa2112e8c_33 e = .missing ↔ gap check_99faa2112e8c_33 e :=
  gap_iff check_99faa2112e8c_33 e
example : tests check_99faa2112e8c_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十二条（节选）　城市管理部门、林业主管部门应当加强对绿色生态屏障管控地区绿化工作的管理，
加强工作
-/
def check_61ba3e15cbbf_12 : Rule := ⟨"城市管理部门、林业主管部门", .strengthen, "对绿色生态屏障管控地区绿化工作的管理"⟩
theorem rule_61ba3e15cbbf_12 (e : Evidence) :
    review check_61ba3e15cbbf_12 e = .missing ↔ gap check_61ba3e15cbbf_12 e :=
  gap_iff check_61ba3e15cbbf_12 e
example : tests check_61ba3e15cbbf_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十三条（节选）　学校和其他教育机构应当开展节约用水教育。
开展活动
-/
def check_4d01c3ceb63c_43 : Rule := ⟨"学校和其他教育机构", .conduct, "节约用水教育"⟩
theorem rule_4d01c3ceb63c_43 (e : Evidence) :
    review check_4d01c3ceb63c_43 e = .missing ↔ gap check_4d01c3ceb63c_43 e :=
  gap_iff check_4d01c3ceb63c_43 e
example : tests check_4d01c3ceb63c_43 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十九条（节选）　市节能行政主管部门应当加强节能执法监督工作，
加强工作
-/
def check_bd5974a5473a_29 : Rule := ⟨"市节能行政主管部门", .strengthen, "节能执法监督工作"⟩
theorem rule_bd5974a5473a_29 (e : Evidence) :
    review check_bd5974a5473a_29 e = .missing ↔ gap check_bd5974a5473a_29 e :=
  gap_iff check_bd5974a5473a_29 e
example : tests check_bd5974a5473a_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十三条（节选）　企业、事业单位应当加强计量管理，
加强工作
-/
def check_7a93d9ae69e7_23 : Rule := ⟨"企业、事业单位", .strengthen, "计量管理"⟩
theorem rule_7a93d9ae69e7_23 (e : Evidence) :
    review check_7a93d9ae69e7_23 e = .missing ↔ gap check_7a93d9ae69e7_23 e :=
  gap_iff check_7a93d9ae69e7_23 e
example : tests check_7a93d9ae69e7_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第五条（节选）　市和区人民政府、有关部门应当组织实施道路交通安全责任制，
组织实施事项
-/
def check_a97898b6f428_5 : Rule := ⟨"市和区人民政府、有关部门", .organizeImplement, "道路交通安全责任制"⟩
theorem rule_a97898b6f428_5 (e : Evidence) :
    review check_a97898b6f428_5 e = .missing ↔ gap check_a97898b6f428_5 e :=
  gap_iff check_a97898b6f428_5 e
example : tests check_a97898b6f428_5 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第十六条（节选）　市场监管部门应当加强对机动车、电动自行车及其配件生产企业的监督检查；
加强工作
-/
def check_a97898b6f428_16 : Rule := ⟨"市场监管部门", .strengthen, "对机动车、电动自行车及其配件生产企业的监督检查"⟩
theorem rule_a97898b6f428_16 (e : Evidence) :
    review check_a97898b6f428_16 e = .missing ↔ gap check_a97898b6f428_16 e :=
  gap_iff check_a97898b6f428_16 e
example : tests check_a97898b6f428_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第十六条（节选）　蓟州区人民政府应当加强长城周边山体、水体和植被等生态环境的保护，
加强工作
-/
def check_64f87b800f49_16 : Rule := ⟨"蓟州区人民政府", .strengthen, "长城周边山体、水体和植被等生态环境的保护"⟩
theorem rule_64f87b800f49_16 (e : Evidence) :
    review check_64f87b800f49_16 e = .missing ↔ gap check_64f87b800f49_16 e :=
  gap_iff check_64f87b800f49_16 e
example : tests check_64f87b800f49_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十七条（节选）　院前医疗急救机构应当加强对驾驶员的安全教育。
加强工作
-/
def check_846e66bfed8a_17 : Rule := ⟨"院前医疗急救机构", .strengthen, "对驾驶员的安全教育"⟩
theorem rule_846e66bfed8a_17 (e : Evidence) :
    review check_846e66bfed8a_17 e = .missing ↔ gap check_846e66bfed8a_17 e :=
  gap_iff check_846e66bfed8a_17 e
example : tests check_846e66bfed8a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十七条（节选）　卫生健康主管部门应当加强院前医疗急救服务信息化、智能化建设，
加强工作
-/
def check_846e66bfed8a_27 : Rule := ⟨"卫生健康主管部门", .strengthen, "院前医疗急救服务信息化、智能化建设"⟩
theorem rule_846e66bfed8a_27 (e : Evidence) :
    review check_846e66bfed8a_27 e = .missing ↔ gap check_846e66bfed8a_27 e :=
  gap_iff check_846e66bfed8a_27 e
example : tests check_846e66bfed8a_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第四条（节选）　市、区人民政府应当加强对预防和治理校园欺凌工作的领导，
加强工作
-/
def check_7c815777aa26_4 : Rule := ⟨"市、区人民政府", .strengthen, "对预防和治理校园欺凌工作的领导"⟩
theorem rule_7c815777aa26_4 (e : Evidence) :
    review check_7c815777aa26_4 e = .missing ↔ gap check_7c815777aa26_4 e :=
  gap_iff check_7c815777aa26_4 e
example : tests check_7c815777aa26_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第四十三条（节选）　学校应当加强食品安全与营养健康的宣传教育。
加强工作
-/
def check_19272fb95564_43 : Rule := ⟨"学校", .strengthen, "食品安全与营养健康的宣传教育"⟩
theorem rule_19272fb95564_43 (e : Evidence) :
    review check_19272fb95564_43 e = .missing ↔ gap check_19272fb95564_43 e :=
  gap_iff check_19272fb95564_43 e
example : tests check_19272fb95564_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十八条（节选）　网信、食品安全监督管理、农业农村等有关部门应当加强食品安全信息化建设，
加强工作
-/
def check_19272fb95564_78 : Rule := ⟨"网信、食品安全监督管理、农业农村等有关部门", .strengthen, "食品安全信息化建设"⟩
theorem rule_19272fb95564_78 (e : Evidence) :
    review check_19272fb95564_78 e = .missing ↔ gap check_19272fb95564_78 e :=
  gap_iff check_19272fb95564_78 e
example : tests check_19272fb95564_78 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
