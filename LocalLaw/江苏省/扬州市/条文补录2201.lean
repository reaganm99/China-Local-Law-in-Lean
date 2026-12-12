import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十四条（节选）　店牌店招、户外广告管理办法由市人民政府制定。
制定编制主体
-/
def check_234192e19514_34 : Rule := ⟨"店牌店招、户外广告管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_234192e19514_34 (e : Evidence) :
    review check_234192e19514_34 e = .missing ↔ gap check_234192e19514_34 e :=
  gap_iff check_234192e19514_34 e
example : tests check_234192e19514_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十七条（节选）　不同部门的日常监督检查能够合并进行的，由属地政府组织有关部门实施联合检查。
组织实施主体
-/
def check_e58a39aaac9d_47 : Rule := ⟨"不同部门的日常监督检查能够合并进行的，", "属地政府", .organize, "组织有关部门实施联合检查", false, false⟩
theorem rule_e58a39aaac9d_47 (e : Evidence) :
    review check_e58a39aaac9d_47 e = .missing ↔ gap check_e58a39aaac9d_47 e :=
  gap_iff check_e58a39aaac9d_47 e
example : tests check_e58a39aaac9d_47 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第二十九条（节选）　具体配置标准由市人民政府制定。
制定编制主体
-/
def check_e2d6534afc19_29 : Rule := ⟨"具体配置标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e2d6534afc19_29 (e : Evidence) :
    review check_e2d6534afc19_29 e = .missing ↔ gap check_e2d6534afc19_29 e :=
  gap_iff check_e2d6534afc19_29 e
example : tests check_e2d6534afc19_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第四十五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_e2d6534afc19_45 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e2d6534afc19_45 (e : Evidence) :
    review check_e2d6534afc19_45 e = .missing ↔ gap check_e2d6534afc19_45 e :=
  gap_iff check_e2d6534afc19_45 e
example : tests check_e2d6534afc19_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第五条（节选）　公园名录编制、公布、调整的标准和程序由市人民政府确定。
决定审批主体
-/
def check_8f2a63b7cb35_5 : Rule := ⟨"公园名录编制、公布、调整的标准和程序", "市人民政府", .decide, "确定", false, false⟩
theorem rule_8f2a63b7cb35_5 (e : Evidence) :
    review check_8f2a63b7cb35_5 e = .missing ↔ gap check_8f2a63b7cb35_5 e :=
  gap_iff check_8f2a63b7cb35_5 e
example : tests check_8f2a63b7cb35_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三十七条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_3416fc61315e_37 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_3416fc61315e_37 (e : Evidence) :
    review check_3416fc61315e_37 e = .missing ↔ gap check_3416fc61315e_37 e :=
  gap_iff check_3416fc61315e_37 e
example : tests check_3416fc61315e_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十一条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_3416fc61315e_41 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_3416fc61315e_41 (e : Evidence) :
    review check_3416fc61315e_41 e = .missing ↔ gap check_3416fc61315e_41 e :=
  gap_iff check_3416fc61315e_41 e
example : tests check_3416fc61315e_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第六十三条（节选）　法制工作委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_3416fc61315e_63 : Rule := ⟨"法制工作委员会研究拟订地方性法规解释草案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_3416fc61315e_63 (e : Evidence) :
    review check_3416fc61315e_63 e = .missing ↔ gap check_3416fc61315e_63 e :=
  gap_iff check_3416fc61315e_63 e
example : tests check_3416fc61315e_63 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第二十五条（节选）　公共停车场收费管理规定由市人民政府制定。
制定编制主体
-/
def check_0512061ac914_25 : Rule := ⟨"公共停车场收费管理规定", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0512061ac914_25 (e : Evidence) :
    review check_0512061ac914_25 e = .missing ↔ gap check_0512061ac914_25 e :=
  gap_iff check_0512061ac914_25 e
example : tests check_0512061ac914_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第三十一条（节选）　收费停放的道路停车泊位实行委托管理，收费管理规定由市人民政府制定。
制定编制主体
-/
def check_0512061ac914_31 : Rule := ⟨"收费停放的道路停车泊位实行委托管理，收费管理规定", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0512061ac914_31 (e : Evidence) :
    review check_0512061ac914_31 e = .missing ↔ gap check_0512061ac914_31 e :=
  gap_iff check_0512061ac914_31 e
example : tests check_0512061ac914_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十一条（节选）　对管理中出现的责任争议协商不成的，由上一级水行政主管部门协调予以明确，
组织实施主体
-/
def check_dbd6dfd775c8_11 : Rule := ⟨"对管理中出现的责任争议协商不成的，", "上一级水行政主管部门", .organize, "协调予以明确", false, false⟩
theorem rule_dbd6dfd775c8_11 (e : Evidence) :
    review check_dbd6dfd775c8_11 e = .missing ↔ gap check_dbd6dfd775c8_11 e :=
  gap_iff check_dbd6dfd775c8_11 e
example : tests check_dbd6dfd775c8_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十八条（节选）　跨区域河道实行区域界上下游水体断面水质交接责任制，具体由市生态环境主管部门组织实施。
组织实施主体
-/
def check_dbd6dfd775c8_18 : Rule := ⟨"跨区域河道实行区域界上下游水体断面水质交接责任制，具体", "市生态环境主管部门", .organize, "组织实施", false, false⟩
theorem rule_dbd6dfd775c8_18 (e : Evidence) :
    review check_dbd6dfd775c8_18 e = .missing ↔ gap check_dbd6dfd775c8_18 e :=
  gap_iff check_dbd6dfd775c8_18 e
example : tests check_dbd6dfd775c8_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第二十六条（节选）　风景名胜区内未列入文物保护单位（点）的历史建筑以及遗迹（址）等，由市人民政府公布，
公告发布主体
-/
def check_d20a6d265fb1_26 : Rule := ⟨"风景名胜区内未列入文物保护单位（点）的历史建筑以及遗迹（址）等，", "市人民政府", .publish, "公布", false, false⟩
theorem rule_d20a6d265fb1_26 (e : Evidence) :
    review check_d20a6d265fb1_26 e = .missing ↔ gap check_d20a6d265fb1_26 e :=
  gap_iff check_d20a6d265fb1_26 e
example : tests check_d20a6d265fb1_26 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
