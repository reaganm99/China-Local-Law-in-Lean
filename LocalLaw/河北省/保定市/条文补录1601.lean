import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十四条（节选）　高新区应当设立科技专项资金，
建立或设立事项
-/
def check_06886133f445_24 : Rule := ⟨.establish, "高新区", "科技专项资金"⟩
theorem rule_06886133f445_24 (e : Evidence) :
    review check_06886133f445_24 e = .missing ↔ gap check_06886133f445_24 e :=
  gap_iff check_06886133f445_24 e
example : tests check_06886133f445_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十五条（节选）　管委会应当制定人才发展规划，
制定文件
-/
def check_06886133f445_25 : Rule := ⟨.formulate, "管委会", "人才发展规划"⟩
theorem rule_06886133f445_25 (e : Evidence) :
    review check_06886133f445_25 e = .missing ↔ gap check_06886133f445_25 e :=
  gap_iff check_06886133f445_25 e
example : tests check_06886133f445_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十一条（节选）　高新区应当设立发展政府产业引导基金，
建立或设立事项
-/
def check_06886133f445_31 : Rule := ⟨.establish, "高新区", "发展政府产业引导基金"⟩
theorem rule_06886133f445_31 (e : Evidence) :
    review check_06886133f445_31 e = .missing ↔ gap check_06886133f445_31 e :=
  gap_iff check_06886133f445_31 e
example : tests check_06886133f445_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十五条（节选）　高新区应当建立民商事纠纷多元预防调处化解机制，
建立或设立事项
-/
def check_06886133f445_35 : Rule := ⟨.establish, "高新区", "民商事纠纷多元预防调处化解机制"⟩
theorem rule_06886133f445_35 (e : Evidence) :
    review check_06886133f445_35 e = .missing ↔ gap check_06886133f445_35 e :=
  gap_iff check_06886133f445_35 e
example : tests check_06886133f445_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第二十一条（节选）　市、县级人民政府应当将公共体育设施建设用地纳入国土空间规划和年度用地计划，
纳入或列入事项
-/
def check_1191758c33a3_21 : Rule := ⟨.includeIn "国土空间规划和年度用地计划", "市、县级人民政府", "公共体育设施建设用地"⟩
theorem rule_1191758c33a3_21 (e : Evidence) :
    review check_1191758c33a3_21 e = .missing ↔ gap check_1191758c33a3_21 e :=
  gap_iff check_1191758c33a3_21 e
example : tests check_1191758c33a3_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三十一条（节选）　市、县级人民政府应当将全民健身工作所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_1191758c33a3_31 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "全民健身工作所需经费"⟩
theorem rule_1191758c33a3_31 (e : Evidence) :
    review check_1191758c33a3_31 e = .missing ↔ gap check_1191758c33a3_31 e :=
  gap_iff check_1191758c33a3_31 e
example : tests check_1191758c33a3_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三十四条（节选）　市、县级人民政府及其体育、民政等有关部门应当建立健全全民健身社会动员和组织机制，
建立与健全事项
-/
def check_1191758c33a3_34 : Rule := ⟨.both, "市、县级人民政府及其体育、民政等有关部门", "全民健身社会动员和组织机制"⟩
theorem rule_1191758c33a3_34 (e : Evidence) :
    review check_1191758c33a3_34 e = .missing ↔ gap check_1191758c33a3_34 e :=
  gap_iff check_1191758c33a3_34 e
example : tests check_1191758c33a3_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三十八条（节选）　市、县级人民政府及其有关部门应当建立健全全民健身赛事活动安全保障机制。
建立与健全事项
-/
def check_1191758c33a3_38 : Rule := ⟨.both, "市、县级人民政府及其有关部门", "全民健身赛事活动安全保障机制"⟩
theorem rule_1191758c33a3_38 (e : Evidence) :
    review check_1191758c33a3_38 e = .missing ↔ gap check_1191758c33a3_38 e :=
  gap_iff check_1191758c33a3_38 e
example : tests check_1191758c33a3_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五条（节选）　市、县级人民政府应当设立历史文化名城保护委员会，
建立或设立事项
-/
def check_58cdca8ade8f_5 : Rule := ⟨.establish, "市、县级人民政府", "历史文化名城保护委员会"⟩
theorem rule_58cdca8ade8f_5 (e : Evidence) :
    review check_58cdca8ade8f_5 e = .missing ↔ gap check_58cdca8ade8f_5 e :=
  gap_iff check_58cdca8ade8f_5 e
example : tests check_58cdca8ade8f_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三十条（节选）　市、县级人民政府财政主管部门应当建立运营企业的运营成本核算制度和补偿、补贴制度。
建立或设立事项
-/
def check_5d78b5f33c4b_30 : Rule := ⟨.establish, "市、县级人民政府财政主管部门", "运营企业的运营成本核算制度和补偿、补贴制度"⟩
theorem rule_5d78b5f33c4b_30 (e : Evidence) :
    review check_5d78b5f33c4b_30 e = .missing ↔ gap check_5d78b5f33c4b_30 e :=
  gap_iff check_5d78b5f33c4b_30 e
example : tests check_5d78b5f33c4b_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第五十一条（节选）　市、县级人民政府交通运输主管部门应当建立检查制度，
建立或设立事项
-/
def check_5d78b5f33c4b_51 : Rule := ⟨.establish, "市、县级人民政府交通运输主管部门", "检查制度"⟩
theorem rule_5d78b5f33c4b_51 (e : Evidence) :
    review check_5d78b5f33c4b_51 e = .missing ↔ gap check_5d78b5f33c4b_51 e :=
  gap_iff check_5d78b5f33c4b_51 e
example : tests check_5d78b5f33c4b_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第五十三条（节选）　市、县级人民政府交通运输主管部门应当建立城市公共汽车客运企业服务质量评价制度，
建立或设立事项
-/
def check_5d78b5f33c4b_53 : Rule := ⟨.establish, "市、县级人民政府交通运输主管部门", "城市公共汽车客运企业服务质量评价制度"⟩
theorem rule_5d78b5f33c4b_53 (e : Evidence) :
    review check_5d78b5f33c4b_53 e = .missing ↔ gap check_5d78b5f33c4b_53 e :=
  gap_iff check_5d78b5f33c4b_53 e
example : tests check_5d78b5f33c4b_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市园林绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c0c1300d0bb2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市园林绿化建设"⟩
theorem rule_c0c1300d0bb2_4 (e : Evidence) :
    review check_c0c1300d0bb2_4 e = .missing ↔ gap check_c0c1300d0bb2_4 e :=
  gap_iff check_c0c1300d0bb2_4 e
example : tests check_c0c1300d0bb2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第五条（节选）　市、县级人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_85481e54e05b_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "城市市容和环境卫生事业"⟩
theorem rule_85481e54e05b_5 (e : Evidence) :
    review check_85481e54e05b_5 e = .missing ↔ gap check_85481e54e05b_5 e :=
  gap_iff check_85481e54e05b_5 e
example : tests check_85481e54e05b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十三条（节选）　在食品加工、餐饮服务、集体供餐等活动中产生食物残余和废弃食用油脂等餐厨废弃物的单位和个人，应当建立餐厨废弃物产生台账，
建立或设立事项
-/
def check_85481e54e05b_33 : Rule := ⟨.establish, "在食品加工、餐饮服务、集体供餐等活动中产生食物残余和废弃食用油脂等餐厨废弃物的单位和个人，", "餐厨废弃物产生台账"⟩
theorem rule_85481e54e05b_33 (e : Evidence) :
    review check_85481e54e05b_33 e = .missing ↔ gap check_85481e54e05b_33 e :=
  gap_iff check_85481e54e05b_33 e
example : tests check_85481e54e05b_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第七条（节选）　市、县级人民政府应当建立城市更新信息系统，
建立或设立事项
-/
def check_37a0abc9ece6_7 : Rule := ⟨.establish, "市、县级人民政府", "城市更新信息系统"⟩
theorem rule_37a0abc9ece6_7 (e : Evidence) :
    review check_37a0abc9ece6_7 e = .missing ↔ gap check_37a0abc9ece6_7 e :=
  gap_iff check_37a0abc9ece6_7 e
example : tests check_37a0abc9ece6_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第八条（节选）　市、县级人民政府应当建立健全城市更新公众参与机制，
建立与健全事项
-/
def check_37a0abc9ece6_8 : Rule := ⟨.both, "市、县级人民政府", "城市更新公众参与机制"⟩
theorem rule_37a0abc9ece6_8 (e : Evidence) :
    review check_37a0abc9ece6_8 e = .missing ↔ gap check_37a0abc9ece6_8 e :=
  gap_iff check_37a0abc9ece6_8 e
example : tests check_37a0abc9ece6_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第八条（节选）　市、县级人民政府应当将工业遗产保护经费列入本级财政预算。
纳入或列入事项
-/
def check_0f896e9abd33_8 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "工业遗产保护经费"⟩
theorem rule_0f896e9abd33_8 (e : Evidence) :
    review check_0f896e9abd33_8 e = .missing ↔ gap check_0f896e9abd33_8 e :=
  gap_iff check_0f896e9abd33_8 e
example : tests check_0f896e9abd33_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第四条（节选）　经营快递业务的企业应当建立健全快件收寄和运递安全保障体系，
建立与健全事项
-/
def check_21a3c99fbc5d_4 : Rule := ⟨.both, "经营快递业务的企业", "快件收寄和运递安全保障体系"⟩
theorem rule_21a3c99fbc5d_4 (e : Evidence) :
    review check_21a3c99fbc5d_4 e = .missing ↔ gap check_21a3c99fbc5d_4 e :=
  gap_iff check_21a3c99fbc5d_4 e
example : tests check_21a3c99fbc5d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十三条（节选）　经营快递业务的企业应当建立用户投诉处理制度，
建立或设立事项
-/
def check_21a3c99fbc5d_23 : Rule := ⟨.establish, "经营快递业务的企业", "用户投诉处理制度"⟩
theorem rule_21a3c99fbc5d_23 (e : Evidence) :
    review check_21a3c99fbc5d_23 e = .missing ↔ gap check_21a3c99fbc5d_23 e :=
  gap_iff check_21a3c99fbc5d_23 e
example : tests check_21a3c99fbc5d_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十四条（节选）　经营快递业务的企业应当建立合理的考核奖惩制度，
建立或设立事项
-/
def check_21a3c99fbc5d_24 : Rule := ⟨.establish, "经营快递业务的企业", "合理的考核奖惩制度"⟩
theorem rule_21a3c99fbc5d_24 (e : Evidence) :
    review check_21a3c99fbc5d_24 e = .missing ↔ gap check_21a3c99fbc5d_24 e :=
  gap_iff check_21a3c99fbc5d_24 e
example : tests check_21a3c99fbc5d_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第四十一条（节选）　经营快递业务的企业应当建立健全突发事件应急工作责任制和管理制度，
建立与健全事项
-/
def check_21a3c99fbc5d_41 : Rule := ⟨.both, "经营快递业务的企业", "突发事件应急工作责任制和管理制度"⟩
theorem rule_21a3c99fbc5d_41 (e : Evidence) :
    review check_21a3c99fbc5d_41 e = .missing ↔ gap check_21a3c99fbc5d_41 e :=
  gap_iff check_21a3c99fbc5d_41 e
example : tests check_21a3c99fbc5d_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十一条（节选）　教育行政主管部门、学校和其他教育机构应当将文明行为教育纳入教学内容，
纳入或列入事项
-/
def check_2d968b67fcb9_31 : Rule := ⟨.includeIn "教学内容", "教育行政主管部门、学校和其他教育机构", "文明行为教育"⟩
theorem rule_2d968b67fcb9_31 (e : Evidence) :
    review check_2d968b67fcb9_31 e = .missing ↔ gap check_2d968b67fcb9_31 e :=
  gap_iff check_2d968b67fcb9_31 e
example : tests check_2d968b67fcb9_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十五条（节选）　市、县级精神文明建设委员会和人民政府应当建立统一的投诉举报平台和投诉举报制度，
建立或设立事项
-/
def check_2d968b67fcb9_35 : Rule := ⟨.establish, "市、县级精神文明建设委员会和人民政府", "统一的投诉举报平台和投诉举报制度"⟩
theorem rule_2d968b67fcb9_35 (e : Evidence) :
    review check_2d968b67fcb9_35 e = .missing ↔ gap check_2d968b67fcb9_35 e :=
  gap_iff check_2d968b67fcb9_35 e
example : tests check_2d968b67fcb9_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十六条（节选）　市、县级人民政府应当建立农村生活垃圾处理体系。
建立或设立事项
-/
def check_78435a9a53f3_36 : Rule := ⟨.establish, "市、县级人民政府", "农村生活垃圾处理体系"⟩
theorem rule_78435a9a53f3_36 (e : Evidence) :
    review check_78435a9a53f3_36 e = .missing ↔ gap check_78435a9a53f3_36 e :=
  gap_iff check_78435a9a53f3_36 e
example : tests check_78435a9a53f3_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第二十二条（节选）　白石山景区应当制定景区游览的各项具体规定，
制定文件
-/
def check_0fd1376cb0b7_22 : Rule := ⟨.formulate, "白石山景区", "景区游览的各项具体规定"⟩
theorem rule_0fd1376cb0b7_22 (e : Evidence) :
    review check_0fd1376cb0b7_22 e = .missing ↔ gap check_0fd1376cb0b7_22 e :=
  gap_iff check_0fd1376cb0b7_22 e
example : tests check_0fd1376cb0b7_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第十一条（节选）　市人民政府自然资源主管部门应当制定禁牧标识设立的基本指导规范，
制定文件
-/
def check_c6b513582776_11 : Rule := ⟨.formulate, "市人民政府自然资源主管部门", "禁牧标识设立的基本指导规范"⟩
theorem rule_c6b513582776_11 (e : Evidence) :
    review check_c6b513582776_11 e = .missing ↔ gap check_c6b513582776_11 e :=
  gap_iff check_c6b513582776_11 e
example : tests check_c6b513582776_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
