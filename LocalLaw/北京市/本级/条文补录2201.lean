import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8028d16fc
原文节选
第三条（节选）　本市国民经济和社会发展年度计划的部分变更，由市人民政府提出建议，
制定编制主体
-/
def check_dc80effd8c9b_3 : Rule := ⟨"本市国民经济和社会发展年度计划的部分变更，", "市人民政府", .prepare, "提出建议", false, false⟩
theorem rule_dc80effd8c9b_3 (e : Evidence) :
    review check_dc80effd8c9b_3 e = .missing ↔ gap check_dc80effd8c9b_3 e :=
  gap_iff check_dc80effd8c9b_3 e
example : tests check_dc80effd8c9b_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8028d16fc
原文节选
第四条（节选）　本市年度预算依法进行的调整，由市人民政府提出调整方案，
制定编制主体
-/
def check_dc80effd8c9b_4 : Rule := ⟨"本市年度预算依法进行的调整，", "市人民政府", .prepare, "提出调整方案", false, false⟩
theorem rule_dc80effd8c9b_4 (e : Evidence) :
    review check_dc80effd8c9b_4 e = .missing ↔ gap check_dc80effd8c9b_4 e :=
  gap_iff check_dc80effd8c9b_4 e
example : tests check_dc80effd8c9b_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六条（节选）　北京历史文化名城保护委员会的日常工作由市规划和自然资源主管部门承担。
办理管理主体
-/
def check_dfbd274d6aa0_6 : Rule := ⟨"北京历史文化名城保护委员会的日常工作", "市规划和自然资源主管部门", .administer, "承担", false, false⟩
theorem rule_dfbd274d6aa0_6 (e : Evidence) :
    review check_dfbd274d6aa0_6 e = .missing ↔ gap check_dfbd274d6aa0_6 e :=
  gap_iff check_dfbd274d6aa0_6 e
example : tests check_dfbd274d6aa0_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十六条（节选）　具体评议办法由市人民政府规定。
制定编制主体
-/
def check_a8bf81800eda_26 : Rule := ⟨"具体评议办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_a8bf81800eda_26 (e : Evidence) :
    review check_a8bf81800eda_26 e = .missing ↔ gap check_a8bf81800eda_26 e :=
  gap_iff check_a8bf81800eda_26 e
example : tests check_a8bf81800eda_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十二条（节选）　市长、市监察委员会主任、市高级人民法院院长、市人民检察院检察长、北京知识产权法院院长、北京金融法院院长提出的任免案，由市人大常委会主任会议决定提请市人大常委会会议审议。
决定审批主体
-/
def check_95b0e28bf0f0_12 : Rule := ⟨"市长、市监察委员会主任、市高级人民法院院长、市人民检察院检察长、北京知识产权法院院长、北京金融法院院长提出的任免案，", "市人大常委会主任会议", .decide, "决定提请市人大常委会会议审议", false, false⟩
theorem rule_95b0e28bf0f0_12 (e : Evidence) :
    review check_95b0e28bf0f0_12 e = .missing ↔ gap check_95b0e28bf0f0_12 e :=
  gap_iff check_95b0e28bf0f0_12 e
example : tests check_95b0e28bf0f0_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十八条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院、北京知识产权法院、北京金融法院提出的撤职案，由市人大常委会主任会议决定提请市人大常委会会议审议。
决定审批主体
-/
def check_95b0e28bf0f0_28 : Rule := ⟨"市人民政府、市监察委员会、市高级人民法院、市人民检察院、北京知识产权法院、北京金融法院提出的撤职案，", "市人大常委会主任会议", .decide, "决定提请市人大常委会会议审议", false, false⟩
theorem rule_95b0e28bf0f0_28 (e : Evidence) :
    review check_95b0e28bf0f0_28 e = .missing ↔ gap check_95b0e28bf0f0_28 e :=
  gap_iff check_95b0e28bf0f0_28 e
example : tests check_95b0e28bf0f0_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第七条（节选）　常务委员会会议的开会日期由主任会议决定。
决定审批主体
-/
def check_69b9fa6a7fff_7 : Rule := ⟨"常务委员会会议的开会日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_69b9fa6a7fff_7 (e : Evidence) :
    review check_69b9fa6a7fff_7 e = .missing ↔ gap check_69b9fa6a7fff_7 e :=
  gap_iff check_69b9fa6a7fff_7 e
example : tests check_69b9fa6a7fff_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十条（节选）　常务委员会通过的地方性法规、法规性决定、法规解释，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_69b9fa6a7fff_50 : Rule := ⟨"常务委员会通过的地方性法规、法规性决定、法规解释，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_69b9fa6a7fff_50 (e : Evidence) :
    review check_69b9fa6a7fff_50 e = .missing ↔ gap check_69b9fa6a7fff_50 e :=
  gap_iff check_69b9fa6a7fff_50 e
example : tests check_69b9fa6a7fff_50 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十二条（节选）　市人民代表大会代表资格事项，在市人民代表大会闭会期间，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_69b9fa6a7fff_52 : Rule := ⟨"市人民代表大会代表资格事项，在市人民代表大会闭会期间，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_69b9fa6a7fff_52 (e : Evidence) :
    review check_69b9fa6a7fff_52 e = .missing ↔ gap check_69b9fa6a7fff_52 e :=
  gap_iff check_69b9fa6a7fff_52 e
example : tests check_69b9fa6a7fff_52 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_0c0e9e376f6f_20 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_0c0e9e376f6f_20 (e : Evidence) :
    review check_0c0e9e376f6f_20 e = .missing ↔ gap check_0c0e9e376f6f_20 e :=
  gap_iff check_0c0e9e376f6f_20 e
example : tests check_0c0e9e376f6f_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十四条（节选）　不列入会议议程的议案，主席团交有关的专门委员会审议的，由有关的专门委员会在市人民代表大会会议闭会之日起六个月内向市人民代表大会常务委员会提出审议结果的报告。
制定编制主体
-/
def check_0c0e9e376f6f_34 : Rule := ⟨"不列入会议议程的议案，主席团交有关的专门委员会审议的，", "有关的专门委员会在市人民代表大会会议闭会之日起六个月内向市人民代表大会常务委员会", .prepare, "提出审议结果的报告", false, false⟩
theorem rule_0c0e9e376f6f_34 (e : Evidence) :
    review check_0c0e9e376f6f_34 e = .missing ↔ gap check_0c0e9e376f6f_34 e :=
  gap_iff check_0c0e9e376f6f_34 e
example : tests check_0c0e9e376f6f_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五十八条（节选）　具体办法由市政务服务和数据管理部门制定并向社会公布。
制定编制主体
-/
def check_00d0640f5c72_58 : Rule := ⟨"具体办法", "市政务服务和数据管理部门", .prepare, "制定并向社会公布", false, false⟩
theorem rule_00d0640f5c72_58 (e : Evidence) :
    review check_00d0640f5c72_58 e = .missing ↔ gap check_00d0640f5c72_58 e :=
  gap_iff check_00d0640f5c72_58 e
example : tests check_00d0640f5c72_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第八条（节选）　村道的命名和编号的确定办法，由市公路管理机构制定。
制定编制主体
-/
def check_45c91a7b44e6_8 : Rule := ⟨"村道的命名和编号的确定办法，", "市公路管理机构", .prepare, "制定", false, false⟩
theorem rule_45c91a7b44e6_8 (e : Evidence) :
    review check_45c91a7b44e6_8 e = .missing ↔ gap check_45c91a7b44e6_8 e :=
  gap_iff check_45c91a7b44e6_8 e
example : tests check_45c91a7b44e6_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第八条（节选）　主要道路名录由市人民政府确定，
决定审批主体
-/
def check_c6ae6edc5ea8_8 : Rule := ⟨"主要道路名录", "市人民政府", .decide, "确定", false, false⟩
theorem rule_c6ae6edc5ea8_8 (e : Evidence) :
    review check_c6ae6edc5ea8_8 e = .missing ↔ gap check_c6ae6edc5ea8_8 e :=
  gap_iff check_c6ae6edc5ea8_8 e
example : tests check_c6ae6edc5ea8_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第三十条（节选）　农村邻里互助养老服务点建设管理办法由市民政部门制定。
制定编制主体
-/
def check_a5d1e412c3da_30 : Rule := ⟨"农村邻里互助养老服务点建设管理办法", "市民政部门", .prepare, "制定", false, false⟩
theorem rule_a5d1e412c3da_30 (e : Evidence) :
    review check_a5d1e412c3da_30 e = .missing ↔ gap check_a5d1e412c3da_30 e :=
  gap_iff check_a5d1e412c3da_30 e
example : tests check_a5d1e412c3da_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第六十一条（节选）　利用分立、合并和解散、清算抽逃资产、隐匿财产、逃避债务的，由工商行政管理部门依法处理。
办理管理主体
-/
def check_60370634f57d_61 : Rule := ⟨"利用分立、合并和解散、清算抽逃资产、隐匿财产、逃避债务的，", "工商行政管理部门", .administer, "处理", true, false⟩
theorem rule_60370634f57d_61 (e : Evidence) :
    review check_60370634f57d_61 e = .missing ↔ gap check_60370634f57d_61 e :=
  gap_iff check_60370634f57d_61 e
example : tests check_60370634f57d_61 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十八条（节选）　乡联社、村合作社的土地被国家全部征收、征用、行政建制被撤销的，其集体资产处置办法由市人民政府规定。
制定编制主体
-/
def check_e89f1cef2b5d_28 : Rule := ⟨"乡联社、村合作社的土地被国家全部征收、征用、行政建制被撤销的，其集体资产处置办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_e89f1cef2b5d_28 (e : Evidence) :
    review check_e89f1cef2b5d_28 e = .missing ↔ gap check_e89f1cef2b5d_28 e :=
  gap_iff check_e89f1cef2b5d_28 e
example : tests check_e89f1cef2b5d_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第十八条（节选）　立项论证工作由常务委员会主任会议负责。
办理管理主体
-/
def check_8d2ac0144783_18 : Rule := ⟨"立项论证工作", "常务委员会主任会议", .administer, "负责", false, false⟩
theorem rule_8d2ac0144783_18 (e : Evidence) :
    review check_8d2ac0144783_18 e = .missing ↔ gap check_8d2ac0144783_18 e :=
  gap_iff check_8d2ac0144783_18 e
example : tests check_8d2ac0144783_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第十九条（节选）　预案研究工作由常务委员会主任会议负责。
办理管理主体
-/
def check_8d2ac0144783_19 : Rule := ⟨"预案研究工作", "常务委员会主任会议", .administer, "负责", false, false⟩
theorem rule_8d2ac0144783_19 (e : Evidence) :
    review check_8d2ac0144783_19 e = .missing ↔ gap check_8d2ac0144783_19 e :=
  gap_iff check_8d2ac0144783_19 e
example : tests check_8d2ac0144783_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十条（节选）　市人民政府提出立法项目的，由市人民政府统一组织起草法规案，
组织实施主体
-/
def check_8d2ac0144783_20 : Rule := ⟨"市人民政府提出立法项目的，", "市人民政府", .organize, "统一组织起草法规案", false, false⟩
theorem rule_8d2ac0144783_20 (e : Evidence) :
    review check_8d2ac0144783_20 e = .missing ↔ gap check_8d2ac0144783_20 e :=
  gap_iff check_8d2ac0144783_20 e
example : tests check_8d2ac0144783_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第三十四条（节选）　市人民代表大会通过的法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_8d2ac0144783_34 : Rule := ⟨"市人民代表大会通过的法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_8d2ac0144783_34 (e : Evidence) :
    review check_8d2ac0144783_34 e = .missing ↔ gap check_8d2ac0144783_34 e :=
  gap_iff check_8d2ac0144783_34 e
example : tests check_8d2ac0144783_34 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十九条（节选）　经常务委员会三次会议审议后的法规案，仍有重大问题需要进一步研究的，由主任会议决定提请以后的常务委员会会议继续审议。
决定审批主体
-/
def check_8d2ac0144783_49 : Rule := ⟨"经常务委员会三次会议审议后的法规案，仍有重大问题需要进一步研究的，", "主任会议", .decide, "决定提请以后的常务委员会会议继续审议", false, false⟩
theorem rule_8d2ac0144783_49 (e : Evidence) :
    review check_8d2ac0144783_49 e = .missing ↔ gap check_8d2ac0144783_49 e :=
  gap_iff check_8d2ac0144783_49 e
example : tests check_8d2ac0144783_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十三条（节选）　常务委员会通过的法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_8d2ac0144783_53 : Rule := ⟨"常务委员会通过的法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_8d2ac0144783_53 (e : Evidence) :
    review check_8d2ac0144783_53 e = .missing ↔ gap check_8d2ac0144783_53 e :=
  gap_iff check_8d2ac0144783_53 e
example : tests check_8d2ac0144783_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十六条（节选）　常务委员会有关工作机构根据主任会议决定，研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_8d2ac0144783_56 : Rule := ⟨"常务委员会有关工作机构根据主任会议决定，研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_8d2ac0144783_56 (e : Evidence) :
    review check_8d2ac0144783_56 e = .missing ↔ gap check_8d2ac0144783_56 e :=
  gap_iff check_8d2ac0144783_56 e
example : tests check_8d2ac0144783_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十四条（节选）　选举委员会分会的职责由选举委员会确定。
决定审批主体
-/
def check_ca5e1d356da0_14 : Rule := ⟨"选举委员会分会的职责", "选举委员会", .decide, "确定", false, false⟩
theorem rule_ca5e1d356da0_14 (e : Evidence) :
    review check_ca5e1d356da0_14 e = .missing ↔ gap check_ca5e1d356da0_14 e :=
  gap_iff check_ca5e1d356da0_14 e
example : tests check_ca5e1d356da0_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六十条（节选）　补选区、乡、民族乡、镇人民代表大会代表，由区人民代表大会常务委员会决定，
决定审批主体
-/
def check_ca5e1d356da0_60 : Rule := ⟨"补选区、乡、民族乡、镇人民代表大会代表，", "区人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_ca5e1d356da0_60 (e : Evidence) :
    review check_ca5e1d356da0_60 e = .missing ↔ gap check_ca5e1d356da0_60 e :=
  gap_iff check_ca5e1d356da0_60 e
example : tests check_ca5e1d356da0_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二十条（节选）　具体规模、备案要求，由市行业主管部门确定，
决定审批主体
-/
def check_490acade2619_20 : Rule := ⟨"具体规模、备案要求，", "市行业主管部门", .decide, "确定", false, false⟩
theorem rule_490acade2619_20 (e : Evidence) :
    review check_490acade2619_20 e = .missing ↔ gap check_490acade2619_20 e :=
  gap_iff check_490acade2619_20 e
example : tests check_490acade2619_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二十一条（节选）　具体办法由市市场监督管理部门制定。
制定编制主体
-/
def check_490acade2619_21 : Rule := ⟨"具体办法", "市市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_490acade2619_21 (e : Evidence) :
    review check_490acade2619_21 e = .missing ↔ gap check_490acade2619_21 e :=
  gap_iff check_490acade2619_21 e
example : tests check_490acade2619_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第二十七条（节选）　尾矿库污染防治和安全运营责任由运营、管理单位承担；
办理管理主体
-/
def check_d51425112e1d_27 : Rule := ⟨"尾矿库污染防治和安全运营责任", "运营、管理单位", .administer, "承担", false, false⟩
theorem rule_d51425112e1d_27 (e : Evidence) :
    review check_d51425112e1d_27 e = .missing ↔ gap check_d51425112e1d_27 e :=
  gap_iff check_d51425112e1d_27 e
example : tests check_d51425112e1d_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十四条（节选）　具体办法由市规划自然资源主管部门制定。
制定编制主体
-/
def check_6265f046b122_14 : Rule := ⟨"具体办法", "市规划自然资源主管部门", .prepare, "制定", false, false⟩
theorem rule_6265f046b122_14 (e : Evidence) :
    review check_6265f046b122_14 e = .missing ↔ gap check_6265f046b122_14 e :=
  gap_iff check_6265f046b122_14 e
example : tests check_6265f046b122_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二十五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_6265f046b122_25 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6265f046b122_25 (e : Evidence) :
    review check_6265f046b122_25 e = .missing ↔ gap check_6265f046b122_25 e :=
  gap_iff check_6265f046b122_25 e
example : tests check_6265f046b122_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二十八条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_6265f046b122_28 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6265f046b122_28 (e : Evidence) :
    review check_6265f046b122_28 e = .missing ↔ gap check_6265f046b122_28 e :=
  gap_iff check_6265f046b122_28 e
example : tests check_6265f046b122_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第十条（节选）　区、县城市基础设施特许经营项目的实施方案由区、县人民政府确定。
决定审批主体
-/
def check_fa34ceb6e8d4_10 : Rule := ⟨"区、县城市基础设施特许经营项目的实施方案", "区、县人民政府", .decide, "确定", false, false⟩
theorem rule_fa34ceb6e8d4_10 (e : Evidence) :
    review check_fa34ceb6e8d4_10 e = .missing ↔ gap check_fa34ceb6e8d4_10 e :=
  gap_iff check_fa34ceb6e8d4_10 e
example : tests check_fa34ceb6e8d4_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十四条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_070b03337fb1_44 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_070b03337fb1_44 (e : Evidence) :
    review check_070b03337fb1_44 e = .missing ↔ gap check_070b03337fb1_44 e :=
  gap_iff check_070b03337fb1_44 e
example : tests check_070b03337fb1_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十五条（节选）　现有排污单位的大气污染物排放总量指标，由环境保护行政主管部门核定取得。
决定审批主体
-/
def check_070b03337fb1_45 : Rule := ⟨"现有排污单位的大气污染物排放总量指标，", "环境保护行政主管部门", .decide, "核定取得", false, false⟩
theorem rule_070b03337fb1_45 (e : Evidence) :
    review check_070b03337fb1_45 e = .missing ↔ gap check_070b03337fb1_45 e :=
  gap_iff check_070b03337fb1_45 e
example : tests check_070b03337fb1_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第十九条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_92bcc0147d61_19 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_92bcc0147d61_19 (e : Evidence) :
    review check_92bcc0147d61_19 e = .missing ↔ gap check_92bcc0147d61_19 e :=
  gap_iff check_92bcc0147d61_19 e
example : tests check_92bcc0147d61_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第四十八条（节选）　义务教育经费保障的具体办法由市人民政府制定。
制定编制主体
-/
def check_92bcc0147d61_48 : Rule := ⟨"义务教育经费保障的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_92bcc0147d61_48 (e : Evidence) :
    review check_92bcc0147d61_48 e = .missing ↔ gap check_92bcc0147d61_48 e :=
  gap_iff check_92bcc0147d61_48 e
example : tests check_92bcc0147d61_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第二十九条（节选）　本办法具体应用中的问题，由市人民政府农林办公室负责解释。
办理管理主体
-/
def check_d0c79d6bb059_29 : Rule := ⟨"本办法具体应用中的问题，", "市人民政府农林办公室", .administer, "负责解释", false, false⟩
theorem rule_d0c79d6bb059_29 (e : Evidence) :
    review check_d0c79d6bb059_29 e = .missing ↔ gap check_d0c79d6bb059_29 e :=
  gap_iff check_d0c79d6bb059_29 e
example : tests check_d0c79d6bb059_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第四十八条（节选）　农民专业合作社违法开展生产经营活动的，由农业农村、市场监督管理等有关部门依法处理。
办理管理主体
-/
def check_964a54902e2e_48 : Rule := ⟨"农民专业合作社违法开展生产经营活动的，", "农业农村、市场监督管理等有关部门", .administer, "处理", true, false⟩
theorem rule_964a54902e2e_48 (e : Evidence) :
    review check_964a54902e2e_48 e = .missing ↔ gap check_964a54902e2e_48 e :=
  gap_iff check_964a54902e2e_48 e
example : tests check_964a54902e2e_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第四条（节选）　本市语言文字工作规划的制定以及普通话水平测试和培训工作，由市语言文字工作部门负责。
办理管理主体
-/
def check_99d9be40e227_4 : Rule := ⟨"本市语言文字工作规划的制定以及普通话水平测试和培训工作，", "市语言文字工作部门", .administer, "负责", false, false⟩
theorem rule_99d9be40e227_4 (e : Evidence) :
    review check_99d9be40e227_4 e = .missing ↔ gap check_99d9be40e227_4 e :=
  gap_iff check_99d9be40e227_4 e
example : tests check_99d9be40e227_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三十一条（节选）　居民委员会主任的任期和离任经济责任审计，由区人民政府财政部门、审计部门指导，
办理管理主体
-/
def check_d951e40849cc_31 : Rule := ⟨"居民委员会主任的任期和离任经济责任审计，", "区人民政府财政部门、审计部门", .administer, "指导", false, false⟩
theorem rule_d951e40849cc_31 (e : Evidence) :
    review check_d951e40849cc_31 e = .missing ↔ gap check_d951e40849cc_31 e :=
  gap_iff check_d951e40849cc_31 e
example : tests check_d951e40849cc_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二十四条（节选）　不属于单位职工的妇女的检查费用，由区、县人民政府统筹安排。
组织实施主体
-/
def check_608c67bfe4b5_24 : Rule := ⟨"不属于单位职工的妇女的检查费用，", "区、县人民政府", .organize, "统筹安排", false, false⟩
theorem rule_608c67bfe4b5_24 (e : Evidence) :
    review check_608c67bfe4b5_24 e = .missing ↔ gap check_608c67bfe4b5_24 e :=
  gap_iff check_608c67bfe4b5_24 e
example : tests check_608c67bfe4b5_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十条（节选）　水资源保护、供水、排水、节约用水、污水处理、再生水利用、雨水利用、灌溉等专业规划由市和区水务部门编制，
制定编制主体
-/
def check_2799126a165f_10 : Rule := ⟨"水资源保护、供水、排水、节约用水、污水处理、再生水利用、雨水利用、灌溉等专业规划", "市和区水务部门", .prepare, "编制", false, false⟩
theorem rule_2799126a165f_10 (e : Evidence) :
    review check_2799126a165f_10 e = .missing ↔ gap check_2799126a165f_10 e :=
  gap_iff check_2799126a165f_10 e
example : tests check_2799126a165f_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十三条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_2799126a165f_23 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_2799126a165f_23 (e : Evidence) :
    review check_2799126a165f_23 e = .missing ↔ gap check_2799126a165f_23 e :=
  gap_iff check_2799126a165f_23 e
example : tests check_2799126a165f_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二十五条（节选）　本办法具体应用中的问题，由市人民政府负责解释。
办理管理主体
-/
def check_6a7f1ac0321c_25 : Rule := ⟨"本办法具体应用中的问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_6a7f1ac0321c_25 (e : Evidence) :
    review check_6a7f1ac0321c_25 e = .missing ↔ gap check_6a7f1ac0321c_25 e :=
  gap_iff check_6a7f1ac0321c_25 e
example : tests check_6a7f1ac0321c_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十三条（节选）　培训费标准，由市教育行政部门、市物价管理部门、市财政部门制定。
制定编制主体
-/
def check_27499f068498_23 : Rule := ⟨"培训费标准，", "市教育行政部门、市物价管理部门、市财政部门", .prepare, "制定", false, false⟩
theorem rule_27499f068498_23 (e : Evidence) :
    review check_27499f068498_23 e = .missing ↔ gap check_27499f068498_23 e :=
  gap_iff check_27499f068498_23 e
example : tests check_27499f068498_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第三十一条（节选）　本办法具体应用中的问题，由市人民政府负责解释。
办理管理主体
-/
def check_27499f068498_31 : Rule := ⟨"本办法具体应用中的问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_27499f068498_31 (e : Evidence) :
    review check_27499f068498_31 e = .missing ↔ gap check_27499f068498_31 e :=
  gap_iff check_27499f068498_31 e
example : tests check_27499f068498_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第三十六条（节选）　逾期不清除的，由有关防汛指挥机构组织强行清除，
组织实施主体
-/
def check_48a8b1488034_36 : Rule := ⟨"逾期不清除的，", "有关防汛指挥机构", .organize, "组织强行清除", false, false⟩
theorem rule_48a8b1488034_36 (e : Evidence) :
    review check_48a8b1488034_36 e = .missing ↔ gap check_48a8b1488034_36 e :=
  gap_iff check_48a8b1488034_36 e
example : tests check_48a8b1488034_36 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第九条（节选）　相关管理工作由地震工作主管部门负责。
办理管理主体
-/
def check_a031177a6e8e_9 : Rule := ⟨"相关管理工作", "地震工作主管部门", .administer, "负责", false, false⟩
theorem rule_a031177a6e8e_9 (e : Evidence) :
    review check_a031177a6e8e_9 e = .missing ↔ gap check_a031177a6e8e_9 e :=
  gap_iff check_a031177a6e8e_9 e
example : tests check_a031177a6e8e_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十九条（节选）　本办法具体应用中的问题，由北京市人民政府负责解释。
办理管理主体
-/
def check_9b2965b41970_19 : Rule := ⟨"本办法具体应用中的问题，", "北京市人民政府", .administer, "负责解释", false, false⟩
theorem rule_9b2965b41970_19 (e : Evidence) :
    review check_9b2965b41970_19 e = .missing ↔ gap check_9b2965b41970_19 e :=
  gap_iff check_9b2965b41970_19 e
example : tests check_9b2965b41970_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第八条（节选）　小作坊、小餐饮店和小食杂店的许可备案具体管理办法由市市场监督管理部门制定，
制定编制主体
-/
def check_02061cc0a627_8 : Rule := ⟨"小作坊、小餐饮店和小食杂店的许可备案具体管理办法", "市市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_02061cc0a627_8 (e : Evidence) :
    review check_02061cc0a627_8 e = .missing ↔ gap check_02061cc0a627_8 e :=
  gap_iff check_02061cc0a627_8 e
example : tests check_02061cc0a627_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第二十二条（节选）　实行物业管理的，由物业管理单位负责。
办理管理主体
-/
def check_eece1816ecf7_22 : Rule := ⟨"实行物业管理的，", "物业管理单位", .administer, "负责", false, false⟩
theorem rule_eece1816ecf7_22 (e : Evidence) :
    review check_eece1816ecf7_22 e = .missing ↔ gap check_eece1816ecf7_22 e :=
  gap_iff check_eece1816ecf7_22 e
example : tests check_eece1816ecf7_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第五十六条（节选）　城乡接壤地区的公共厕所、密闭式垃圾收集站和其他环境卫生设施，由区人民政府组织建设。
组织实施主体
-/
def check_eece1816ecf7_56 : Rule := ⟨"城乡接壤地区的公共厕所、密闭式垃圾收集站和其他环境卫生设施，", "区人民政府", .organize, "组织建设", false, false⟩
theorem rule_eece1816ecf7_56 (e : Evidence) :
    review check_eece1816ecf7_56 e = .missing ↔ gap check_eece1816ecf7_56 e :=
  gap_iff check_eece1816ecf7_56 e
example : tests check_eece1816ecf7_56 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十五条（节选）　房屋建筑质量保证书和使用说明书示范文本由市住房城乡建设行政主管部门制定。
制定编制主体
-/
def check_635dcb8af2d1_55 : Rule := ⟨"房屋建筑质量保证书和使用说明书示范文本", "市住房城乡建设行政主管部门", .prepare, "制定", false, false⟩
theorem rule_635dcb8af2d1_55 (e : Evidence) :
    review check_635dcb8af2d1_55 e = .missing ↔ gap check_635dcb8af2d1_55 e :=
  gap_iff check_635dcb8af2d1_55 e
example : tests check_635dcb8af2d1_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十七条（节选）　应征公民体格检查工作，由区、县人民政府征兵办公室统一组织，
组织实施主体
-/
def check_c8e0383d6045_17 : Rule := ⟨"应征公民体格检查工作，", "区、县人民政府征兵办公室", .organize, "统一组织", false, false⟩
theorem rule_c8e0383d6045_17 (e : Evidence) :
    review check_c8e0383d6045_17 e = .missing ↔ gap check_c8e0383d6045_17 e :=
  gap_iff check_c8e0383d6045_17 e
example : tests check_c8e0383d6045_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三十一条（节选）　备案管理的具体办法由市住房城乡建设部门制定。
制定编制主体
-/
def check_0358d2cfdd3e_31 : Rule := ⟨"备案管理的具体办法", "市住房城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_0358d2cfdd3e_31 (e : Evidence) :
    review check_0358d2cfdd3e_31 e = .missing ↔ gap check_0358d2cfdd3e_31 e :=
  gap_iff check_0358d2cfdd3e_31 e
example : tests check_0358d2cfdd3e_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十条（节选）　公共文明引导员队伍的培训、管理、保障等具体办法，由首都精神文明建设委员会办事机构制定。
制定编制主体
-/
def check_f169fc7964b5_40 : Rule := ⟨"公共文明引导员队伍的培训、管理、保障等具体办法，", "首都精神文明建设委员会办事机构", .prepare, "制定", false, false⟩
theorem rule_f169fc7964b5_40 (e : Evidence) :
    review check_f169fc7964b5_40 e = .missing ↔ gap check_f169fc7964b5_40 e :=
  gap_iff check_f169fc7964b5_40 e
example : tests check_f169fc7964b5_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第十六条（节选）　统筹的具体办法以及经费的使用、管理等，由市人民政府另行规定。
制定编制主体
-/
def check_c5e5fcb31220_16 : Rule := ⟨"统筹的具体办法以及经费的使用、管理等，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_c5e5fcb31220_16 (e : Evidence) :
    review check_c5e5fcb31220_16 e = .missing ↔ gap check_c5e5fcb31220_16 e :=
  gap_iff check_c5e5fcb31220_16 e
example : tests check_c5e5fcb31220_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第十六条（节选）　补偿和奖励的具体办法由市人民政府制定。
制定编制主体
-/
def check_c07088b7d566_16 : Rule := ⟨"补偿和奖励的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c07088b7d566_16 (e : Evidence) :
    review check_c07088b7d566_16 e = .missing ↔ gap check_c07088b7d566_16 e :=
  gap_iff check_c07088b7d566_16 e
example : tests check_c07088b7d566_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十五条（节选）　申报乙级、丙级、丁级测绘资质的，由市测绘行政主管部门依法审查核发资质证书。
决定审批主体
-/
def check_c48ba73bd3a9_25 : Rule := ⟨"申报乙级、丙级、丁级测绘资质的，", "市测绘行政主管部门", .decide, "审查核发资质证书", true, false⟩
theorem rule_c48ba73bd3a9_25 (e : Evidence) :
    review check_c48ba73bd3a9_25 e = .missing ↔ gap check_c48ba73bd3a9_25 e :=
  gap_iff check_c48ba73bd3a9_25 e
example : tests check_c48ba73bd3a9_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第五十二条（节选）　属于国家测绘行政主管部门核发的甲级测绘资质证书的，由市测绘行政主管部门报告国家测绘行政主管部门依法处理；
办理管理主体
-/
def check_c48ba73bd3a9_52 : Rule := ⟨"属于国家测绘行政主管部门核发的甲级测绘资质证书的，", "市测绘行政主管部门报告国家测绘行政主管部门", .administer, "处理", true, false⟩
theorem rule_c48ba73bd3a9_52 (e : Evidence) :
    review check_c48ba73bd3a9_52 e = .missing ↔ gap check_c48ba73bd3a9_52 e :=
  gap_iff check_c48ba73bd3a9_52 e
example : tests check_c48ba73bd3a9_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十二条（节选）　前期物业服务合同生效之日至出售房屋交付之日的当月发生的物业费，由建设单位承担。
办理管理主体
-/
def check_f6387d871123_22 : Rule := ⟨"前期物业服务合同生效之日至出售房屋交付之日的当月发生的物业费，", "建设单位", .administer, "承担", false, false⟩
theorem rule_f6387d871123_22 (e : Evidence) :
    review check_f6387d871123_22 e = .missing ↔ gap check_f6387d871123_22 e :=
  gap_iff check_f6387d871123_22 e
example : tests check_f6387d871123_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六十条（节选）　物业管理委员会组建的具体办法，由市住房和城乡建设主管部门制定。
制定编制主体
-/
def check_f6387d871123_60 : Rule := ⟨"物业管理委员会组建的具体办法，", "市住房和城乡建设主管部门", .prepare, "制定", false, false⟩
theorem rule_f6387d871123_60 (e : Evidence) :
    review check_f6387d871123_60 e = .missing ↔ gap check_f6387d871123_60 e :=
  gap_iff check_f6387d871123_60 e
example : tests check_f6387d871123_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十五条（节选）　单位自管的，由自管的单位负责。
办理管理主体
-/
def check_1cbc7a1b3f49_35 : Rule := ⟨"单位自管的，", "自管的单位", .administer, "负责", false, false⟩
theorem rule_1cbc7a1b3f49_35 (e : Evidence) :
    review check_1cbc7a1b3f49_35 e = .missing ↔ gap check_1cbc7a1b3f49_35 e :=
  gap_iff check_1cbc7a1b3f49_35 e
example : tests check_1cbc7a1b3f49_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第三十一条（节选）　重大的矿区范围的争议，由市地质矿产行政主管部门提出意见，
制定编制主体
-/
def check_d3a0e77d33e0_31 : Rule := ⟨"重大的矿区范围的争议，", "市地质矿产行政主管部门", .prepare, "提出意见", false, false⟩
theorem rule_d3a0e77d33e0_31 (e : Evidence) :
    review check_d3a0e77d33e0_31 e = .missing ↔ gap check_d3a0e77d33e0_31 e :=
  gap_iff check_d3a0e77d33e0_31 e
example : tests check_d3a0e77d33e0_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十四条（节选）　区绿地系统规划由区人民政府组织编定，
组织实施主体
-/
def check_0073d439641f_14 : Rule := ⟨"区绿地系统规划", "区人民政府", .organize, "组织编定", false, false⟩
theorem rule_0073d439641f_14 (e : Evidence) :
    review check_0073d439641f_14 e = .missing ↔ gap check_0073d439641f_14 e :=
  gap_iff check_0073d439641f_14 e
example : tests check_0073d439641f_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十九条（节选）　公共绿地由市和区人民政府确定并公布。
决定审批主体
-/
def check_0073d439641f_19 : Rule := ⟨"公共绿地", "市和区人民政府", .decide, "确定并公布", false, false⟩
theorem rule_0073d439641f_19 (e : Evidence) :
    review check_0073d439641f_19 e = .missing ↔ gap check_0073d439641f_19 e :=
  gap_iff check_0073d439641f_19 e
example : tests check_0073d439641f_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十七条（节选）　本市对七十周岁以上的高龄老年人实行社会敬老优待服务，具体办法由市人民政府制定。
制定编制主体
-/
def check_e5aafec255f5_37 : Rule := ⟨"本市对七十周岁以上的高龄老年人实行社会敬老优待服务，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e5aafec255f5_37 (e : Evidence) :
    review check_e5aafec255f5_37 e = .missing ↔ gap check_e5aafec255f5_37 e :=
  gap_iff check_e5aafec255f5_37 e
example : tests check_e5aafec255f5_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第六条（节选）　奖励和保护见义勇为人员的工作由市和区人民政府负责，
办理管理主体
-/
def check_3a47361a5cba_6 : Rule := ⟨"奖励和保护见义勇为人员的工作", "市和区人民政府", .administer, "负责", false, false⟩
theorem rule_3a47361a5cba_6 (e : Evidence) :
    review check_3a47361a5cba_6 e = .missing ↔ gap check_3a47361a5cba_6 e :=
  gap_iff check_3a47361a5cba_6 e
example : tests check_3a47361a5cba_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十五条（节选）　因见义勇为致残的，其伤残等级由有关部门依法评定，
决定审批主体
-/
def check_3a47361a5cba_15 : Rule := ⟨"因见义勇为致残的，其伤残等级", "有关部门", .decide, "评定", true, false⟩
theorem rule_3a47361a5cba_15 (e : Evidence) :
    review check_3a47361a5cba_15 e = .missing ↔ gap check_3a47361a5cba_15 e :=
  gap_iff check_3a47361a5cba_15 e
example : tests check_3a47361a5cba_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第十八条（节选）　安全保护区范围由市交通行政主管部门依法公告。
公告发布主体
-/
def check_74c873796ae2_18 : Rule := ⟨"安全保护区范围", "市交通行政主管部门", .publish, "公告", true, false⟩
theorem rule_74c873796ae2_18 (e : Evidence) :
    review check_74c873796ae2_18 e = .missing ↔ gap check_74c873796ae2_18 e :=
  gap_iff check_74c873796ae2_18 e
example : tests check_74c873796ae2_18 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第二十三条（节选）　高架线路桥下空间具体使用管理办法由市交通行政主管部门制定。
制定编制主体
-/
def check_74c873796ae2_23 : Rule := ⟨"高架线路桥下空间具体使用管理办法", "市交通行政主管部门", .prepare, "制定", false, false⟩
theorem rule_74c873796ae2_23 (e : Evidence) :
    review check_74c873796ae2_23 e = .missing ↔ gap check_74c873796ae2_23 e :=
  gap_iff check_74c873796ae2_23 e
example : tests check_74c873796ae2_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二十五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_80728dd05c7f_25 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_80728dd05c7f_25 (e : Evidence) :
    review check_80728dd05c7f_25 e = .missing ↔ gap check_80728dd05c7f_25 e :=
  gap_iff check_80728dd05c7f_25 e
example : tests check_80728dd05c7f_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三十一条（节选）　道路运输场站专项规划经市规划自然资源部门审查后报请市人民政府批准，由区人民政府或市政府相关部门组织实施。
组织实施主体
-/
def check_80728dd05c7f_31 : Rule := ⟨"道路运输场站专项规划经市规划自然资源部门审查后报请市人民政府批准，", "区人民政府或市政府相关部门", .organize, "组织实施", false, false⟩
theorem rule_80728dd05c7f_31 (e : Evidence) :
    review check_80728dd05c7f_31 e = .missing ↔ gap check_80728dd05c7f_31 e :=
  gap_iff check_80728dd05c7f_31 e
example : tests check_80728dd05c7f_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第二十八条（节选）　长城点段属于全国重点文物保护单位的，由市文物部门向国务院文物部门备案。
办理管理主体
-/
def check_d89de885c8e2_28 : Rule := ⟨"长城点段属于全国重点文物保护单位的，", "市文物部门向国务院文物部门", .administer, "备案", false, false⟩
theorem rule_d89de885c8e2_28 (e : Evidence) :
    review check_d89de885c8e2_28 e = .missing ↔ gap check_d89de885c8e2_28 e :=
  gap_iff check_d89de885c8e2_28 e
example : tests check_d89de885c8e2_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第六十四条（节选）　非急救医疗转运服务的管理办法由市人民政府另行制定。
制定编制主体
-/
def check_07bdbb0617bb_64 : Rule := ⟨"非急救医疗转运服务的管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_07bdbb0617bb_64 (e : Evidence) :
    review check_07bdbb0617bb_64 e = .missing ↔ gap check_07bdbb0617bb_64 e :=
  gap_iff check_07bdbb0617bb_64 e
example : tests check_07bdbb0617bb_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十四条（节选）　记录的标准和工作程序，由市文化和旅游主管部门组织制定。
组织实施主体
-/
def check_b5d83e6244aa_14 : Rule := ⟨"记录的标准和工作程序，", "市文化和旅游主管部门", .organize, "组织制定", false, false⟩
theorem rule_b5d83e6244aa_14 (e : Evidence) :
    review check_b5d83e6244aa_14 e = .missing ↔ gap check_b5d83e6244aa_14 e :=
  gap_iff check_b5d83e6244aa_14 e
example : tests check_b5d83e6244aa_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十三条（节选）　急需保护的非物质文化遗产项目认定和保护的具体办法，由市文化和旅游主管部门制定。
制定编制主体
-/
def check_b5d83e6244aa_33 : Rule := ⟨"急需保护的非物质文化遗产项目认定和保护的具体办法，", "市文化和旅游主管部门", .prepare, "制定", false, false⟩
theorem rule_b5d83e6244aa_33 (e : Evidence) :
    review check_b5d83e6244aa_33 e = .missing ↔ gap check_b5d83e6244aa_33 e :=
  gap_iff check_b5d83e6244aa_33 e
example : tests check_b5d83e6244aa_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十四条（节选）　认定生产性保护示范基地的具体办法，由市文化和旅游主管部门制定。
制定编制主体
-/
def check_b5d83e6244aa_34 : Rule := ⟨"认定生产性保护示范基地的具体办法，", "市文化和旅游主管部门", .prepare, "制定", false, false⟩
theorem rule_b5d83e6244aa_34 (e : Evidence) :
    review check_b5d83e6244aa_34 e = .missing ↔ gap check_b5d83e6244aa_34 e :=
  gap_iff check_b5d83e6244aa_34 e
example : tests check_b5d83e6244aa_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
