import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第六条（节选）　保护范围经省人民政府划定公布后，由省文物行政部门报国务院文物行政部门备案。
办理管理主体
-/
def check_7e3216d586dd_6 : Rule := ⟨"保护范围经省人民政府划定公布后，", "省文物行政部门报国务院文物行政部门", .administer, "备案", false, false⟩
theorem rule_7e3216d586dd_6 (e : Evidence) :
    review check_7e3216d586dd_6 e = .missing ↔ gap check_7e3216d586dd_6 e :=
  gap_iff check_7e3216d586dd_6 e
example : tests check_7e3216d586dd_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第五十二条（节选）　乡镇人民代表大会代表的具体名额，由县级人民代表大会常务委员会依法确定，
决定审批主体
-/
def check_1c91a4cc3275_52 : Rule := ⟨"乡镇人民代表大会代表的具体名额，", "县级人民代表大会常务委员会", .decide, "确定", true, false⟩
theorem rule_1c91a4cc3275_52 (e : Evidence) :
    review check_1c91a4cc3275_52 e = .missing ↔ gap check_1c91a4cc3275_52 e :=
  gap_iff check_1c91a4cc3275_52 e
example : tests check_1c91a4cc3275_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第四条（节选）　决定省人民检察院代理检察长，由省人民检察院报最高人民检察院和全国人大常委会备案。
办理管理主体
-/
def check_ca15c11ff6fa_4 : Rule := ⟨"决定省人民检察院代理检察长，", "省人民检察院报最高人民检察院和全国人大常委会", .administer, "备案", false, false⟩
theorem rule_ca15c11ff6fa_4 (e : Evidence) :
    review check_ca15c11ff6fa_4 e = .missing ↔ gap check_ca15c11ff6fa_4 e :=
  gap_iff check_ca15c11ff6fa_4 e
example : tests check_ca15c11ff6fa_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第七条（节选）　人事任免案由主任会议决定提请省人大常委会会议审议。
决定审批主体
-/
def check_ca15c11ff6fa_7 : Rule := ⟨"人事任免案", "主任会议", .decide, "决定提请省人大常委会会议审议", false, false⟩
theorem rule_ca15c11ff6fa_7 (e : Evidence) :
    review check_ca15c11ff6fa_7 e = .missing ↔ gap check_ca15c11ff6fa_7 e :=
  gap_iff check_ca15c11ff6fa_7 e
example : tests check_ca15c11ff6fa_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第五条（节选）　具体听证问题由听证机构确定。
决定审批主体
-/
def check_a407cbedce81_5 : Rule := ⟨"具体听证问题", "听证机构", .decide, "确定", false, false⟩
theorem rule_a407cbedce81_5 (e : Evidence) :
    review check_a407cbedce81_5 e = .missing ↔ gap check_a407cbedce81_5 e :=
  gap_iff check_a407cbedce81_5 e
example : tests check_a407cbedce81_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第八条（节选）　常务委员会会议的会期、日程由主任会议决定。
决定审批主体
-/
def check_98e040e8498d_8 : Rule := ⟨"常务委员会会议的会期、日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_98e040e8498d_8 (e : Evidence) :
    review check_98e040e8498d_8 e = .missing ↔ gap check_98e040e8498d_8 e :=
  gap_iff check_98e040e8498d_8 e
example : tests check_98e040e8498d_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十条（节选）　省人民代表大会主席团交付有关专门委员会办理的议案，由有关专门委员会提出审议结果报告，
制定编制主体
-/
def check_98e040e8498d_20 : Rule := ⟨"省人民代表大会主席团交付有关专门委员会办理的议案，", "有关专门委员会", .prepare, "提出审议结果报告", false, false⟩
theorem rule_98e040e8498d_20 (e : Evidence) :
    review check_98e040e8498d_20 e = .missing ↔ gap check_98e040e8498d_20 e :=
  gap_iff check_98e040e8498d_20 e
example : tests check_98e040e8498d_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十七条（节选）　列入常务委员会会议议程的议案经审议后，需要交付表决的，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_98e040e8498d_47 : Rule := ⟨"列入常务委员会会议议程的议案经审议后，需要交付表决的，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_98e040e8498d_47 (e : Evidence) :
    review check_98e040e8498d_47 e = .missing ↔ gap check_98e040e8498d_47 e :=
  gap_iff check_98e040e8498d_47 e
example : tests check_98e040e8498d_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第五十二条（节选）　常务委员会通过的地方性法规及其解释，关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_98e040e8498d_52 : Rule := ⟨"常务委员会通过的地方性法规及其解释，关于省人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_98e040e8498d_52 (e : Evidence) :
    review check_98e040e8498d_52 e = .missing ↔ gap check_98e040e8498d_52 e :=
  gap_iff check_98e040e8498d_52 e
example : tests check_98e040e8498d_52 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四条（节选）　会议召开的日期、地点，由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_12b985e4e692_4 : Rule := ⟨"会议召开的日期、地点，", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_12b985e4e692_4 (e : Evidence) :
    review check_12b985e4e692_4 e = .missing ↔ gap check_12b985e4e692_4 e :=
  gap_iff check_12b985e4e692_4 e
example : tests check_12b985e4e692_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十九条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_12b985e4e692_19 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_12b985e4e692_19 (e : Evidence) :
    review check_12b985e4e692_19 e = .missing ↔ gap check_12b985e4e692_19 e :=
  gap_iff check_12b985e4e692_19 e
example : tests check_12b985e4e692_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十五条（节选）　省人民代表大会通过的决议、决定和地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_12b985e4e692_65 : Rule := ⟨"省人民代表大会通过的决议、决定和地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_12b985e4e692_65 (e : Evidence) :
    review check_12b985e4e692_65 e = .missing ↔ gap check_12b985e4e692_65 e :=
  gap_iff check_12b985e4e692_65 e
example : tests check_12b985e4e692_65 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第九条（节选）　需要在公共区域增加配电设施布点的，由供电企业报规划主管部门批准。
决定审批主体
-/
def check_ceb74e470c72_9 : Rule := ⟨"需要在公共区域增加配电设施布点的，", "供电企业报规划主管部门", .decide, "批准", false, false⟩
theorem rule_ceb74e470c72_9 (e : Evidence) :
    review check_ceb74e470c72_9 e = .missing ↔ gap check_ceb74e470c72_9 e :=
  gap_iff check_ceb74e470c72_9 e
example : tests check_ceb74e470c72_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第十七条（节选）　重要电力用户名单由县级以上人民政府电力管理部门确定并向社会公布。
决定审批主体
-/
def check_ceb74e470c72_17 : Rule := ⟨"重要电力用户名单", "县级以上人民政府电力管理部门", .decide, "确定并向社会公布", false, false⟩
theorem rule_ceb74e470c72_17 (e : Evidence) :
    review check_ceb74e470c72_17 e = .missing ↔ gap check_ceb74e470c72_17 e :=
  gap_iff check_ceb74e470c72_17 e
example : tests check_ceb74e470c72_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第三十条（节选）　没有管理单位的，由乡（镇）人民政府、街道办事处负责日常管理与维护。
办理管理主体
-/
def check_646e60b1800d_30 : Rule := ⟨"没有管理单位的，", "乡（镇）人民政府、街道办事处", .administer, "负责日常管理与维护", false, false⟩
theorem rule_646e60b1800d_30 (e : Evidence) :
    review check_646e60b1800d_30 e = .missing ↔ gap check_646e60b1800d_30 e :=
  gap_iff check_646e60b1800d_30 e
example : tests check_646e60b1800d_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十条（节选）　村道规划由县（市、区）人民政府交通运输主管部门指导乡（镇）人民政府编制，
办理管理主体
-/
def check_85b302223cfa_10 : Rule := ⟨"村道规划", "县（市、区）人民政府交通运输主管部门", .administer, "指导乡（镇）人民政府编制", false, false⟩
theorem rule_85b302223cfa_10 (e : Evidence) :
    review check_85b302223cfa_10 e = .missing ↔ gap check_85b302223cfa_10 e :=
  gap_iff check_85b302223cfa_10 e
example : tests check_85b302223cfa_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第十三条（节选）　贫困村的确定，由村民委员会提出申请，
制定编制主体
-/
def check_d2f1038df957_13 : Rule := ⟨"贫困村的确定，", "村民委员会", .prepare, "提出申请", false, false⟩
theorem rule_d2f1038df957_13 (e : Evidence) :
    review check_d2f1038df957_13 e = .missing ↔ gap check_d2f1038df957_13 e :=
  gap_iff check_d2f1038df957_13 e
example : tests check_d2f1038df957_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第三十四条（节选）　国家投资为主建设的农村饮用水供水设施，供水价格由县级人民政府核定，
决定审批主体
-/
def check_8a8a1fd97796_34 : Rule := ⟨"国家投资为主建设的农村饮用水供水设施，供水价格", "县级人民政府", .decide, "核定", false, false⟩
theorem rule_8a8a1fd97796_34 (e : Evidence) :
    review check_8a8a1fd97796_34 e = .missing ↔ gap check_8a8a1fd97796_34 e :=
  gap_iff check_8a8a1fd97796_34 e
example : tests check_8a8a1fd97796_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第十条（节选）　具体备案要求，由省级行业主管部门制定，
制定编制主体
-/
def check_15dd48d27e6a_10 : Rule := ⟨"具体备案要求，", "省级行业主管部门", .prepare, "制定", false, false⟩
theorem rule_15dd48d27e6a_10 (e : Evidence) :
    review check_15dd48d27e6a_10 e = .missing ↔ gap check_15dd48d27e6a_10 e :=
  gap_iff check_15dd48d27e6a_10 e
example : tests check_15dd48d27e6a_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十五条（节选）　具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_32091514bb1a_15 : Rule := ⟨"具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_32091514bb1a_15 (e : Evidence) :
    review check_32091514bb1a_15 e = .missing ↔ gap check_32091514bb1a_15 e :=
  gap_iff check_32091514bb1a_15 e
example : tests check_32091514bb1a_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十四条（节选）　报请批准的设区的市、自治州、嘉峪关市的地方性法规，提请表决前由省人民代表大会法制委员会向会议提出审查结果报告和批准决定草案；
制定编制主体
-/
def check_32091514bb1a_74 : Rule := ⟨"报请批准的设区的市、自治州、嘉峪关市的地方性法规，提请表决前", "省人民代表大会法制委员会向会议", .prepare, "提出审查结果报告和批准决定草案", false, false⟩
theorem rule_32091514bb1a_74 (e : Evidence) :
    review check_32091514bb1a_74 e = .missing ↔ gap check_32091514bb1a_74 e :=
  gap_iff check_32091514bb1a_74 e
example : tests check_32091514bb1a_74 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第十三条（节选）　区域性地震安全性评价由区域管理机构统一组织，
组织实施主体
-/
def check_d934c067feff_13 : Rule := ⟨"区域性地震安全性评价", "区域管理机构", .organize, "统一组织", false, false⟩
theorem rule_d934c067feff_13 (e : Evidence) :
    review check_d934c067feff_13 e = .missing ↔ gap check_d934c067feff_13 e :=
  gap_iff check_d934c067feff_13 e
example : tests check_d934c067feff_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三条（节选）　实施九年制义务教育的具体规划，由省人民政府制定。
制定编制主体
-/
def check_8ea3a0226edc_3 : Rule := ⟨"实施九年制义务教育的具体规划，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8ea3a0226edc_3 (e : Evidence) :
    review check_8ea3a0226edc_3 e = .missing ↔ gap check_8ea3a0226edc_3 e :=
  gap_iff check_8ea3a0226edc_3 e
example : tests check_8ea3a0226edc_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十四条（节选）　杂费的收取办法由省人民政府教育行政主管部门制定。
制定编制主体
-/
def check_8ea3a0226edc_14 : Rule := ⟨"杂费的收取办法", "省人民政府教育行政主管部门", .prepare, "制定", false, false⟩
theorem rule_8ea3a0226edc_14 (e : Evidence) :
    review check_8ea3a0226edc_14 e = .missing ↔ gap check_8ea3a0226edc_14 e :=
  gap_iff check_8ea3a0226edc_14 e
example : tests check_8ea3a0226edc_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十八条（节选）　建立教师考核、进修制度，对考核合格的，由教育行政主管部门颁发资格证书。
办理管理主体
-/
def check_8ea3a0226edc_18 : Rule := ⟨"建立教师考核、进修制度，对考核合格的，", "教育行政主管部门", .administer, "颁发资格证书", false, false⟩
theorem rule_8ea3a0226edc_18 (e : Evidence) :
    review check_8ea3a0226edc_18 e = .missing ↔ gap check_8ea3a0226edc_18 e :=
  gap_iff check_8ea3a0226edc_18 e
example : tests check_8ea3a0226edc_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十条（节选）　中小学教师的管理、调配，由各级教育行政主管部门负责。
办理管理主体
-/
def check_8ea3a0226edc_20 : Rule := ⟨"中小学教师的管理、调配，", "各级教育行政主管部门", .administer, "负责", false, false⟩
theorem rule_8ea3a0226edc_20 (e : Evidence) :
    review check_8ea3a0226edc_20 e = .missing ↔ gap check_8ea3a0226edc_20 e :=
  gap_iff check_8ea3a0226edc_20 e
example : tests check_8ea3a0226edc_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十三条（节选）　农村的初级小学、简易小学、教学点（班）的设置、撤并，由乡（镇）人民政府审批，
决定审批主体
-/
def check_8ea3a0226edc_23 : Rule := ⟨"农村的初级小学、简易小学、教学点（班）的设置、撤并，", "乡（镇）人民政府", .decide, "审批", false, false⟩
theorem rule_8ea3a0226edc_23 (e : Evidence) :
    review check_8ea3a0226edc_23 e = .missing ↔ gap check_8ea3a0226edc_23 e :=
  gap_iff check_8ea3a0226edc_23 e
example : tests check_8ea3a0226edc_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十四条（节选）　由当地教育行政主管部门统一管理义务教育事业发展规划，
办理管理主体
-/
def check_8ea3a0226edc_24 : Rule := ⟨"", "当地教育行政主管部门", .administer, "统一管理义务教育事业发展规划", false, false⟩
theorem rule_8ea3a0226edc_24 (e : Evidence) :
    review check_8ea3a0226edc_24 e = .missing ↔ gap check_8ea3a0226edc_24 e :=
  gap_iff check_8ea3a0226edc_24 e
example : tests check_8ea3a0226edc_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十九条（节选）　实施义务教育事业费、设备购置费和基本建设投资，由各级人民政府及办学单位负责筹措，
办理管理主体
-/
def check_8ea3a0226edc_29 : Rule := ⟨"实施义务教育事业费、设备购置费和基本建设投资，", "各级人民政府及办学单位", .administer, "负责筹措", false, false⟩
theorem rule_8ea3a0226edc_29 (e : Evidence) :
    review check_8ea3a0226edc_29 e = .missing ↔ gap check_8ea3a0226edc_29 e :=
  gap_iff check_8ea3a0226edc_29 e
example : tests check_8ea3a0226edc_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十八条（节选）　本办法实施中的具体应用问题，由省教育行政主管部门负责解释。
办理管理主体
-/
def check_8ea3a0226edc_48 : Rule := ⟨"本办法实施中的具体应用问题，", "省教育行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_8ea3a0226edc_48 (e : Evidence) :
    review check_8ea3a0226edc_48 e = .missing ↔ gap check_8ea3a0226edc_48 e :=
  gap_iff check_8ea3a0226edc_48 e
example : tests check_8ea3a0226edc_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第十二条（节选）　医疗救护、物资储备等专用工程由有关部门负责组织修建；
办理管理主体
-/
def check_02d3bc83e797_12 : Rule := ⟨"医疗救护、物资储备等专用工程", "有关部门", .administer, "负责组织修建", false, false⟩
theorem rule_02d3bc83e797_12 (e : Evidence) :
    review check_02d3bc83e797_12 e = .missing ↔ gap check_02d3bc83e797_12 e :=
  gap_iff check_02d3bc83e797_12 e
example : tests check_02d3bc83e797_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十一条（节选）　街道办事处设立选举工作联络组，作为不设区的市、市辖区、县、自治县选举委员会的派出工作机构，人选由县级选举委员会决定。
决定审批主体
-/
def check_c41837ddbaee_11 : Rule := ⟨"街道办事处设立选举工作联络组，作为不设区的市、市辖区、县、自治县选举委员会的派出工作机构，人选", "县级选举委员会", .decide, "决定", false, false⟩
theorem rule_c41837ddbaee_11 (e : Evidence) :
    review check_c41837ddbaee_11 e = .missing ↔ gap check_c41837ddbaee_11 e :=
  gap_iff check_c41837ddbaee_11 e
example : tests check_c41837ddbaee_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十七条（节选）　省人民代表大会代表的具体名额，依照选举法由全国人民代表大会常务委员会确定。
决定审批主体
-/
def check_c41837ddbaee_17 : Rule := ⟨"省人民代表大会代表的具体名额，依照选举法", "全国人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_c41837ddbaee_17 (e : Evidence) :
    review check_c41837ddbaee_17 e = .missing ↔ gap check_c41837ddbaee_17 e :=
  gap_iff check_c41837ddbaee_17 e
example : tests check_c41837ddbaee_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十条（节选）　乡、民族乡、镇的人民代表大会代表的具体名额，由县级人民代表大会常务委员会确定，
决定审批主体
-/
def check_c41837ddbaee_20 : Rule := ⟨"乡、民族乡、镇的人民代表大会代表的具体名额，", "县级人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_c41837ddbaee_20 (e : Evidence) :
    review check_c41837ddbaee_20 e = .missing ↔ gap check_c41837ddbaee_20 e :=
  gap_iff check_c41837ddbaee_20 e
example : tests check_c41837ddbaee_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十八条（节选）　原选区选民对县级以下人民代表大会代表提出罢免要求的，由县级人民代表大会常务委员会受理，
办理管理主体
-/
def check_c41837ddbaee_48 : Rule := ⟨"原选区选民对县级以下人民代表大会代表提出罢免要求的，", "县级人民代表大会常务委员会", .administer, "受理", false, false⟩
theorem rule_c41837ddbaee_48 (e : Evidence) :
    review check_c41837ddbaee_48 e = .missing ↔ gap check_c41837ddbaee_48 e :=
  gap_iff check_c41837ddbaee_48 e
example : tests check_c41837ddbaee_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十一条（节选）　土地整理项目由立项主管部门审批。
决定审批主体
-/
def check_b31370d62281_21 : Rule := ⟨"土地整理项目", "立项主管部门", .decide, "审批", false, false⟩
theorem rule_b31370d62281_21 (e : Evidence) :
    review check_b31370d62281_21 e = .missing ↔ gap check_b31370d62281_21 e :=
  gap_iff check_b31370d62281_21 e
example : tests check_b31370d62281_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十条（节选）　归侨、侨眷申请自费出国学习，按照国家规定由省有关部门审核办理。
决定审批主体
-/
def check_0bada2df6129_20 : Rule := ⟨"归侨、侨眷申请自费出国学习，按照国家规定", "省有关部门", .decide, "审核办理", false, false⟩
theorem rule_0bada2df6129_20 (e : Evidence) :
    review check_0bada2df6129_20 e = .missing ↔ gap check_0bada2df6129_20 e :=
  gap_iff check_0bada2df6129_20 e
example : tests check_0bada2df6129_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十条（节选）　逐步实行教师聘任制度，具体办法由省人民政府制定。
制定编制主体
-/
def check_3ffcf0a7a46a_10 : Rule := ⟨"逐步实行教师聘任制度，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_3ffcf0a7a46a_10 (e : Evidence) :
    review check_3ffcf0a7a46a_10 e = .missing ↔ gap check_3ffcf0a7a46a_10 e :=
  gap_iff check_3ffcf0a7a46a_10 e
example : tests check_3ffcf0a7a46a_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十六条（节选）　具体考核办法及标准，由省教育行政主管部门制定。
制定编制主体
-/
def check_3ffcf0a7a46a_16 : Rule := ⟨"具体考核办法及标准，", "省教育行政主管部门", .prepare, "制定", false, false⟩
theorem rule_3ffcf0a7a46a_16 (e : Evidence) :
    review check_3ffcf0a7a46a_16 e = .missing ↔ gap check_3ffcf0a7a46a_16 e :=
  gap_iff check_3ffcf0a7a46a_16 e
example : tests check_3ffcf0a7a46a_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第二十四条（节选）　本办法实施中的具体应用问题，由省教育行政主管部门负责解释。
办理管理主体
-/
def check_3ffcf0a7a46a_24 : Rule := ⟨"本办法实施中的具体应用问题，", "省教育行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_3ffcf0a7a46a_24 (e : Evidence) :
    review check_3ffcf0a7a46a_24 e = .missing ↔ gap check_3ffcf0a7a46a_24 e :=
  gap_iff check_3ffcf0a7a46a_24 e
example : tests check_3ffcf0a7a46a_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七条（节选）　协调机制具体工作由县级以上人民政府民政部门承担。
办理管理主体
-/
def check_48f5db816f89_7 : Rule := ⟨"协调机制具体工作", "县级以上人民政府民政部门", .administer, "承担", false, false⟩
theorem rule_48f5db816f89_7 (e : Evidence) :
    review check_48f5db816f89_7 e = .missing ↔ gap check_48f5db816f89_7 e :=
  gap_iff check_48f5db816f89_7 e
example : tests check_48f5db816f89_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第二十一条（节选）　村民委员会日常运转经费、成员基本报酬标准由县级以上人民政府规定，
制定编制主体
-/
def check_1363eea8ec3d_21 : Rule := ⟨"村民委员会日常运转经费、成员基本报酬标准", "县级以上人民政府", .prepare, "规定", false, false⟩
theorem rule_1363eea8ec3d_21 (e : Evidence) :
    review check_1363eea8ec3d_21 e = .missing ↔ gap check_1363eea8ec3d_21 e :=
  gap_iff check_1363eea8ec3d_21 e
example : tests check_1363eea8ec3d_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_27584b7c4922_4 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_27584b7c4922_4 (e : Evidence) :
    review check_27584b7c4922_4 e = .missing ↔ gap check_27584b7c4922_4 e :=
  gap_iff check_27584b7c4922_4 e
example : tests check_27584b7c4922_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第七条（节选）　对边远山区、少数民族地区由省、州、市（地区）、县（市、区）三级卫生行政部门组织开展巡回婚前保健服务。
组织实施主体
-/
def check_27584b7c4922_7 : Rule := ⟨"对边远山区、少数民族地区", "省、州、市（地区）、县（市、区）三级卫生行政部门", .organize, "组织开展巡回婚前保健服务", false, false⟩
theorem rule_27584b7c4922_7 (e : Evidence) :
    review check_27584b7c4922_7 e = .missing ↔ gap check_27584b7c4922_7 e :=
  gap_iff check_27584b7c4922_7 e
example : tests check_27584b7c4922_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第八条（节选）　婚前医学检查制度实施办法，由省人民政府制定。
制定编制主体
-/
def check_27584b7c4922_8 : Rule := ⟨"婚前医学检查制度实施办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_27584b7c4922_8 (e : Evidence) :
    review check_27584b7c4922_8 e = .missing ↔ gap check_27584b7c4922_8 e :=
  gap_iff check_27584b7c4922_8 e
example : tests check_27584b7c4922_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三十六条（节选）　本办法实施中的具体应用问题，由省卫生行政部门负责解释。
办理管理主体
-/
def check_27584b7c4922_36 : Rule := ⟨"本办法实施中的具体应用问题，", "省卫生行政部门", .administer, "负责解释", false, false⟩
theorem rule_27584b7c4922_36 (e : Evidence) :
    review check_27584b7c4922_36 e = .missing ↔ gap check_27584b7c4922_36 e :=
  gap_iff check_27584b7c4922_36 e
example : tests check_27584b7c4922_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第十一条（节选）　专业规划由县级以上人民政府有关部门编制，
制定编制主体
-/
def check_0c3c655e3f95_11 : Rule := ⟨"专业规划", "县级以上人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_0c3c655e3f95_11 (e : Evidence) :
    review check_0c3c655e3f95_11 e = .missing ↔ gap check_0c3c655e3f95_11 e :=
  gap_iff check_0c3c655e3f95_11 e
example : tests check_0c3c655e3f95_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十五条（节选）　用水实行计量收费和超定额累进加价制度，具体办法由县级以上人民政府规定。
制定编制主体
-/
def check_0c3c655e3f95_35 : Rule := ⟨"用水实行计量收费和超定额累进加价制度，具体办法", "县级以上人民政府", .prepare, "规定", false, false⟩
theorem rule_0c3c655e3f95_35 (e : Evidence) :
    review check_0c3c655e3f95_35 e = .missing ↔ gap check_0c3c655e3f95_35 e :=
  gap_iff check_0c3c655e3f95_35 e
example : tests check_0c3c655e3f95_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第八条（节选）　跨界水域的水域滩涂养殖证由跨界水域所在地上一级人民政府核发。
办理管理主体
-/
def check_390c586843c6_8 : Rule := ⟨"跨界水域的水域滩涂养殖证", "跨界水域所在地上一级人民政府", .administer, "核发", false, false⟩
theorem rule_390c586843c6_8 (e : Evidence) :
    review check_390c586843c6_8 e = .missing ↔ gap check_390c586843c6_8 e :=
  gap_iff check_390c586843c6_8 e
example : tests check_390c586843c6_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十二条（节选）　事故调查组在查明事故情况以后，如果对事故的分析和事故责任者的处理不能取得一致意见的，由劳动行政主管部门提出结论性意见；
制定编制主体
-/
def check_921601252106_22 : Rule := ⟨"事故调查组在查明事故情况以后，如果对事故的分析和事故责任者的处理不能取得一致意见的，", "劳动行政主管部门", .prepare, "提出结论性意见", false, false⟩
theorem rule_921601252106_22 (e : Evidence) :
    review check_921601252106_22 e = .missing ↔ gap check_921601252106_22 e :=
  gap_iff check_921601252106_22 e
example : tests check_921601252106_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第三十条（节选）　本办法执行中的具体应用问题由省人民政府劳动行政主管部门负责解释。
办理管理主体
-/
def check_921601252106_30 : Rule := ⟨"本办法执行中的具体应用问题", "省人民政府劳动行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_921601252106_30 (e : Evidence) :
    review check_921601252106_30 e = .missing ↔ gap check_921601252106_30 e :=
  gap_iff check_921601252106_30 e
example : tests check_921601252106_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第七条（节选）　省重点保护野生动物名录由省人民政府野生动物保护主管部门拟定，
制定编制主体
-/
def check_32cd9c7b7453_7 : Rule := ⟨"省重点保护野生动物名录", "省人民政府野生动物保护主管部门", .prepare, "拟定", false, false⟩
theorem rule_32cd9c7b7453_7 (e : Evidence) :
    review check_32cd9c7b7453_7 e = .missing ↔ gap check_32cd9c7b7453_7 e :=
  gap_iff check_32cd9c7b7453_7 e
example : tests check_32cd9c7b7453_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十七条（节选）　城市防洪工程设施的建设和维护所需资金，由城市人民政府承担。
办理管理主体
-/
def check_1f2c3ed51a00_37 : Rule := ⟨"城市防洪工程设施的建设和维护所需资金，", "城市人民政府", .administer, "承担", false, false⟩
theorem rule_1f2c3ed51a00_37 (e : Evidence) :
    review check_1f2c3ed51a00_37 e = .missing ↔ gap check_1f2c3ed51a00_37 e :=
  gap_iff check_1f2c3ed51a00_37 e
example : tests check_1f2c3ed51a00_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第三十七条（节选）　广播电视新闻报道失实造成不良后果的，由县级以上广播电视行政部门责令改正，
责令改正主体
-/
def check_f2d1f22e0c42_37 : Rule := ⟨"广播电视新闻报道失实造成不良后果的，", "县级以上广播电视行政部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_f2d1f22e0c42_37 (e : Evidence) :
    review check_f2d1f22e0c42_37 e = .missing ↔ gap check_f2d1f22e0c42_37 e :=
  gap_iff check_f2d1f22e0c42_37 e
example : tests check_f2d1f22e0c42_37 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第十六条（节选）　具体代建办法由省人民政府制定。
制定编制主体
-/
def check_29f5b95a65f5_16 : Rule := ⟨"具体代建办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_29f5b95a65f5_16 (e : Evidence) :
    review check_29f5b95a65f5_16 e = .missing ↔ gap check_29f5b95a65f5_16 e :=
  gap_iff check_29f5b95a65f5_16 e
example : tests check_29f5b95a65f5_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第三十一条（节选）　竣工结算文件由发包单位报建设工程所在地县级以上人民政府住房和城乡建设主管部门备案。
办理管理主体
-/
def check_e2086a87a87f_31 : Rule := ⟨"竣工结算文件", "发包单位报建设工程所在地县级以上人民政府住房和城乡建设主管部门", .administer, "备案", false, false⟩
theorem rule_e2086a87a87f_31 (e : Evidence) :
    review check_e2086a87a87f_31 e = .missing ↔ gap check_e2086a87a87f_31 e :=
  gap_iff check_e2086a87a87f_31 e
example : tests check_e2086a87a87f_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二十五条（节选）　具体组建方案和管理办法由省人民政府另行制定。
制定编制主体
-/
def check_bbe0c75b8c95_25 : Rule := ⟨"具体组建方案和管理办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_bbe0c75b8c95_25 (e : Evidence) :
    review check_bbe0c75b8c95_25 e = .missing ↔ gap check_bbe0c75b8c95_25 e :=
  gap_iff check_bbe0c75b8c95_25 e
example : tests check_bbe0c75b8c95_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十六条（节选）　林木种子的采收期由当地林业主管部门公布。
公告发布主体
-/
def check_72699bfb0296_16 : Rule := ⟨"林木种子的采收期", "当地林业主管部门", .publish, "公布", false, false⟩
theorem rule_72699bfb0296_16 (e : Evidence) :
    review check_72699bfb0296_16 e = .missing ↔ gap check_72699bfb0296_16 e :=
  gap_iff check_72699bfb0296_16 e
example : tests check_72699bfb0296_16 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第三十五条（节选）　有关行政主管部门在标准制定、实施过程中发生争议的，由同级人民政府标准化行政主管部门组织协商；
组织实施主体
-/
def check_b3cc62ac21d0_35 : Rule := ⟨"有关行政主管部门在标准制定、实施过程中发生争议的，", "同级人民政府标准化行政主管部门", .organize, "组织协商", false, false⟩
theorem rule_b3cc62ac21d0_35 (e : Evidence) :
    review check_b3cc62ac21d0_35 e = .missing ↔ gap check_b3cc62ac21d0_35 e :=
  gap_iff check_b3cc62ac21d0_35 e
example : tests check_b3cc62ac21d0_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第十三条（节选）　重要港口的总体规划，由港口所在地市（州）人民政府组织编制，
组织实施主体
-/
def check_644bd831af48_13 : Rule := ⟨"重要港口的总体规划，", "港口所在地市（州）人民政府", .organize, "组织编制", false, false⟩
theorem rule_644bd831af48_13 (e : Evidence) :
    review check_644bd831af48_13 e = .missing ↔ gap check_644bd831af48_13 e :=
  gap_iff check_644bd831af48_13 e
example : tests check_644bd831af48_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第十四条（节选）　在港口总体规划区内建设港口设施，使用港口岸线的，由交通运输主管部门批准。
决定审批主体
-/
def check_644bd831af48_14 : Rule := ⟨"在港口总体规划区内建设港口设施，使用港口岸线的，", "交通运输主管部门", .decide, "批准", false, false⟩
theorem rule_644bd831af48_14 (e : Evidence) :
    review check_644bd831af48_14 e = .missing ↔ gap check_644bd831af48_14 e :=
  gap_iff check_644bd831af48_14 e
example : tests check_644bd831af48_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第十二条（节选）　河道的管理范围和堤防安全保护区，由县级以上人民政府向社会公告并设立标志。
公告发布主体
-/
def check_e2029201b2bb_12 : Rule := ⟨"河道的管理范围和堤防安全保护区，", "县级以上人民政府", .publish, "向社会公告并设立标志", false, false⟩
theorem rule_e2029201b2bb_12 (e : Evidence) :
    review check_e2029201b2bb_12 e = .missing ↔ gap check_e2029201b2bb_12 e :=
  gap_iff check_e2029201b2bb_12 e
example : tests check_e2029201b2bb_12 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第十五条（节选）　燃气经营实行许可证制度，燃气经营许可证由燃气设施所在地市（州）人民政府燃气主管部门核发，
办理管理主体
-/
def check_35cd305b4b5f_15 : Rule := ⟨"燃气经营实行许可证制度，燃气经营许可证", "燃气设施所在地市（州）人民政府燃气主管部门", .administer, "核发", false, false⟩
theorem rule_35cd305b4b5f_15 (e : Evidence) :
    review check_35cd305b4b5f_15 e = .missing ↔ gap check_35cd305b4b5f_15 e :=
  gap_iff check_35cd305b4b5f_15 e
example : tests check_35cd305b4b5f_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第四条（节选）　宣誓仪式由省人民代表大会会议主席团组织。
组织实施主体
-/
def check_0ef96a9ef18e_4 : Rule := ⟨"宣誓仪式", "省人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_0ef96a9ef18e_4 (e : Evidence) :
    review check_0ef96a9ef18e_4 e = .missing ↔ gap check_0ef96a9ef18e_4 e :=
  gap_iff check_0ef96a9ef18e_4 e
example : tests check_0ef96a9ef18e_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第五条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_0ef96a9ef18e_5 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_0ef96a9ef18e_5 (e : Evidence) :
    review check_0ef96a9ef18e_5 e = .missing ↔ gap check_0ef96a9ef18e_5 e :=
  gap_iff check_0ef96a9ef18e_5 e
example : tests check_0ef96a9ef18e_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第六条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_0ef96a9ef18e_6 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_0ef96a9ef18e_6 (e : Evidence) :
    review check_0ef96a9ef18e_6 e = .missing ↔ gap check_0ef96a9ef18e_6 e :=
  gap_iff check_0ef96a9ef18e_6 e
example : tests check_0ef96a9ef18e_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_0ef96a9ef18e_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_0ef96a9ef18e_8 (e : Evidence) :
    review check_0ef96a9ef18e_8 e = .missing ↔ gap check_0ef96a9ef18e_8 e :=
  gap_iff check_0ef96a9ef18e_8 e
example : tests check_0ef96a9ef18e_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第五十一条（节选）　不按照规定履行优待老年人义务的，由有关主管部门责令改正。
责令改正主体
-/
def check_7f384622ee36_51 : Rule := ⟨"不按照规定履行优待老年人义务的，", "有关主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_7f384622ee36_51 (e : Evidence) :
    review check_7f384622ee36_51 e = .missing ↔ gap check_7f384622ee36_51 e :=
  gap_iff check_7f384622ee36_51 e
example : tests check_7f384622ee36_51 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第九条（节选）　县（市、区）级自然保护区的建立，由自然保护区所在地县（市、区）人民政府提出申请，
制定编制主体
-/
def check_a20a495ffee9_9 : Rule := ⟨"县（市、区）级自然保护区的建立，", "自然保护区所在地县（市、区）人民政府", .prepare, "提出申请", false, false⟩
theorem rule_a20a495ffee9_9 (e : Evidence) :
    review check_a20a495ffee9_9 e = .missing ↔ gap check_a20a495ffee9_9 e :=
  gap_iff check_a20a495ffee9_9 e
example : tests check_a20a495ffee9_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第二十四条（节选）　具体交易办法由省人民政府制定。
制定编制主体
-/
def check_458f84237c09_24 : Rule := ⟨"具体交易办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_458f84237c09_24 (e : Evidence) :
    review check_458f84237c09_24 e = .missing ↔ gap check_458f84237c09_24 e :=
  gap_iff check_458f84237c09_24 e
example : tests check_458f84237c09_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十五条（节选）　在草原上修建直接为草原保护和畜牧业生产服务的工程设施，需要使用草原的，由县级以上人民政府草原行政主管部门批准；
决定审批主体
-/
def check_5b8b8f54d7cc_35 : Rule := ⟨"在草原上修建直接为草原保护和畜牧业生产服务的工程设施，需要使用草原的，", "县级以上人民政府草原行政主管部门", .decide, "批准", false, false⟩
theorem rule_5b8b8f54d7cc_35 (e : Evidence) :
    review check_5b8b8f54d7cc_35 e = .missing ↔ gap check_5b8b8f54d7cc_35 e :=
  gap_iff check_5b8b8f54d7cc_35 e
example : tests check_5b8b8f54d7cc_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第五条（节选）　县级以上人民政府抗震救灾指挥机构统一领导、指挥和协调本行政区域内的抗震救灾工作，其日常工作由本级人民政府应急管理部门承担。
办理管理主体
-/
def check_6f8d478bc6cb_5 : Rule := ⟨"县级以上人民政府抗震救灾指挥机构统一领导、指挥和协调本行政区域内的抗震救灾工作，其日常工作", "本级人民政府应急管理部门", .administer, "承担", false, false⟩
theorem rule_6f8d478bc6cb_5 (e : Evidence) :
    review check_6f8d478bc6cb_5 e = .missing ↔ gap check_6f8d478bc6cb_5 e :=
  gap_iff check_6f8d478bc6cb_5 e
example : tests check_6f8d478bc6cb_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十六条（节选）　协商达不成一致意见的，由有管辖权的县级以上人民政府人力资源和社会保障行政主管部门协调处理。
组织实施主体
-/
def check_b260650b176f_46 : Rule := ⟨"协商达不成一致意见的，", "有管辖权的县级以上人民政府人力资源和社会保障行政主管部门", .organize, "协调处理", false, false⟩
theorem rule_b260650b176f_46 (e : Evidence) :
    review check_b260650b176f_46 e = .missing ↔ gap check_b260650b176f_46 e :=
  gap_iff check_b260650b176f_46 e
example : tests check_b260650b176f_46 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第四十一条（节选）　因设立文化生态保护区影响当地居民生产、生活的，由文化生态保护区所在地人民政府给予补偿。
办理管理主体
-/
def check_3ff8b573fae6_41 : Rule := ⟨"因设立文化生态保护区影响当地居民生产、生活的，", "文化生态保护区所在地人民政府", .administer, "给予补偿", false, false⟩
theorem rule_3ff8b573fae6_41 (e : Evidence) :
    review check_3ff8b573fae6_41 e = .missing ↔ gap check_3ff8b573fae6_41 e :=
  gap_iff check_3ff8b573fae6_41 e
example : tests check_3ff8b573fae6_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第二十九条（节选）　省级风景名胜区符合风景名胜区总体规划的其他建设项目，其选址方案由风景名胜区管理机构与当地县（市、区）人民政府提出初审意见，
制定编制主体
-/
def check_32153ea0e1b6_29 : Rule := ⟨"省级风景名胜区符合风景名胜区总体规划的其他建设项目，其选址方案", "风景名胜区管理机构与当地县（市、区）人民政府", .prepare, "提出初审意见", false, false⟩
theorem rule_32153ea0e1b6_29 (e : Evidence) :
    review check_32153ea0e1b6_29 e = .missing ↔ gap check_32153ea0e1b6_29 e :=
  gap_iff check_32153ea0e1b6_29 e
example : tests check_32153ea0e1b6_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第三十四条（节选）　风景名胜区的门票收费标准由价格主管部门制定并公布。
制定编制主体
-/
def check_32153ea0e1b6_34 : Rule := ⟨"风景名胜区的门票收费标准", "价格主管部门", .prepare, "制定并公布", false, false⟩
theorem rule_32153ea0e1b6_34 (e : Evidence) :
    review check_32153ea0e1b6_34 e = .missing ↔ gap check_32153ea0e1b6_34 e :=
  gap_iff check_32153ea0e1b6_34 e
example : tests check_32153ea0e1b6_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第二十条（节选）　建立保护区水源涵养林补偿制度和生态补偿机制，具体补偿办法由省人民政府制定，
制定编制主体
-/
def check_1e1f4e18ed9e_20 : Rule := ⟨"建立保护区水源涵养林补偿制度和生态补偿机制，具体补偿办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_1e1f4e18ed9e_20 (e : Evidence) :
    review check_1e1f4e18ed9e_20 e = .missing ↔ gap check_1e1f4e18ed9e_20 e :=
  gap_iff check_1e1f4e18ed9e_20 e
example : tests check_1e1f4e18ed9e_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
