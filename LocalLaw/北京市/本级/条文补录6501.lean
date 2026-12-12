import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第六十六条（节选）　行政机关未履行本条例规定职责的，由上级机关责令改正；
明示承办与办理环节
-/
def check_735b9808b856_66 : Rule :=
  ⟨"行政机关未履行本条例规定职责的，", false, .body, "上级机关", .order, "责令改正"⟩
theorem rule_735b9808b856_66 (e : Evidence) :
    review check_735b9808b856_66 e = .matched ↔ confirmed check_735b9808b856_66 e :=
  matched_iff check_735b9808b856_66 e
example : tests check_735b9808b856_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8028d16fc
原文节选
第六条（节选）　本规定第五条所列事项的报告，应当分送市人大常委会组成人员，必要时由市人大常委会审议，
明示承办与办理环节
-/
def check_dc80effd8c9b_6 : Rule :=
  ⟨"本规定第五条所列事项的报告，应当分送市人大常委会组成人员，必要时", false, .standing, "市人大常委会", .approval, "审议"⟩
theorem rule_dc80effd8c9b_6 (e : Evidence) :
    review check_dc80effd8c9b_6 e = .matched ↔ confirmed check_dc80effd8c9b_6 e :=
  matched_iff check_dc80effd8c9b_6 e
example : tests check_dc80effd8c9b_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十五条（节选）　具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_dfbd274d6aa0_45 : Rule :=
  ⟨"具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_dfbd274d6aa0_45 (e : Evidence) :
    review check_dfbd274d6aa0_45 e = .matched ↔ confirmed check_dfbd274d6aa0_45 e :=
  matched_iff check_dfbd274d6aa0_45 e
example : tests check_dfbd274d6aa0_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第十五条（节选）　乡、民族乡、镇人民代表大会会议，由主席团召集并主持。
明示承办与办理环节
-/
def check_e99c62bae113_15 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会会议，", false, .presidium, "主席团", .operation, "召集并主持"⟩
theorem rule_e99c62bae113_15 (e : Evidence) :
    review check_e99c62bae113_15 e = .matched ↔ confirmed check_e99c62bae113_15 e :=
  matched_iff check_e99c62bae113_15 e
example : tests check_e99c62bae113_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第十八条（节选）　每届人民代表大会第一次会议的预备会议，由上次人民代表大会主席团主持。
明示承办与办理环节
-/
def check_e99c62bae113_18 : Rule :=
  ⟨"每届人民代表大会第一次会议的预备会议，", false, .presidium, "上次人民代表大会主席团", .operation, "主持"⟩
theorem rule_e99c62bae113_18 (e : Evidence) :
    review check_e99c62bae113_18 e = .matched ↔ confirmed check_e99c62bae113_18 e :=
  matched_iff check_e99c62bae113_18 e
example : tests check_e99c62bae113_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十五条（节选）　市人大常委会组成人员和市人民代表大会专门委员会组成人员的市人大代表资格终止的，其担任的市人大常委会和专门委员会的职务相应撤销或者相应终止，由市人大常委会予以公告。
明示承办与办理环节
-/
def check_95b0e28bf0f0_25 : Rule :=
  ⟨"市人大常委会组成人员和市人民代表大会专门委员会组成人员的市人大代表资格终止的，其担任的市人大常委会和专门委员会的职务相应撤销或者相应终止，", false, .standing, "市人大常委会", .publication, "予以公告"⟩
theorem rule_95b0e28bf0f0_25 (e : Evidence) :
    review check_95b0e28bf0f0_25 e = .matched ↔ confirmed check_95b0e28bf0f0_25 e :=
  matched_iff check_95b0e28bf0f0_25 e
example : tests check_95b0e28bf0f0_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十九条（节选）　撤职案在提请表决前，被提出撤职的人员有权在市人大常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发市人大常委会会议。
明示承办与办理环节
-/
def check_95b0e28bf0f0_29 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在市人大常委会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发市人大常委会会议"⟩
theorem rule_95b0e28bf0f0_29 (e : Evidence) :
    review check_95b0e28bf0f0_29 e = .matched ↔ confirmed check_95b0e28bf0f0_29 e :=
  matched_iff check_95b0e28bf0f0_29 e
example : tests check_95b0e28bf0f0_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第十条（节选）　市人民政府、市高级人民法院、市人民检察院、市人民代表大会各专门委员会提出的重大事项的议案或者报告，由市人大常委会主任会议决定提请市人大常委会会议讨论、决定；
明示承办与办理环节
-/
def check_e3ac9ceea7c0_10 : Rule :=
  ⟨"市人民政府、市高级人民法院、市人民检察院、市人民代表大会各专门委员会提出的重大事项的议案或者报告，", false, .meeting, "市人大常委会主任会议", .decision, "决定提请市人大常委会会议讨论、决定"⟩
theorem rule_e3ac9ceea7c0_10 (e : Evidence) :
    review check_e3ac9ceea7c0_10 e = .matched ↔ confirmed check_e3ac9ceea7c0_10 e :=
  matched_iff check_e3ac9ceea7c0_10 e
example : tests check_e3ac9ceea7c0_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十一条（节选）　被提出罢免的代表，有权在主任会议和常务委员会全体会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议；
明示承办与办理环节
-/
def check_69b9fa6a7fff_21 : Rule :=
  ⟨"被提出罢免的代表，有权在主任会议和常务委员会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发常务委员会会议"⟩
theorem rule_69b9fa6a7fff_21 (e : Evidence) :
    review check_69b9fa6a7fff_21 e = .matched ↔ confirmed check_69b9fa6a7fff_21 e :=
  matched_iff check_69b9fa6a7fff_21 e
example : tests check_69b9fa6a7fff_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第六条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_0c0e9e376f6f_6 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_0c0e9e376f6f_6 (e : Evidence) :
    review check_0c0e9e376f6f_6 e = .matched ↔ confirmed check_0c0e9e376f6f_6 e :=
  matched_iff check_0c0e9e376f6f_6 e
example : tests check_0c0e9e376f6f_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第十三条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_0c0e9e376f6f_13 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_0c0e9e376f6f_13 (e : Evidence) :
    review check_0c0e9e376f6f_13 e = .matched ↔ confirmed check_0c0e9e376f6f_13 e :=
  matched_iff check_0c0e9e376f6f_13 e
example : tests check_0c0e9e376f6f_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十八条（节选）　大会秘书处根据各代表团的意见，起草关于有关工作报告、国民经济和社会发展计划、预算的决议草案，提请主席团会议审议，由主席团决定提请市人民代表大会全体会议表决。
明示承办与办理环节
-/
def check_0c0e9e376f6f_38 : Rule :=
  ⟨"大会秘书处根据各代表团的意见，起草关于有关工作报告、国民经济和社会发展计划、预算的决议草案，提请主席团会议审议，", false, .presidium, "主席团", .decision, "决定提请市人民代表大会全体会议表决"⟩
theorem rule_0c0e9e376f6f_38 (e : Evidence) :
    review check_0c0e9e376f6f_38 e = .matched ↔ confirmed check_0c0e9e376f6f_38 e :=
  matched_iff check_0c0e9e376f6f_38 e
example : tests check_0c0e9e376f6f_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第二十五条（节选）　对擅自改变公共体育设施、居住区配套体育设施或者学校体育设施建设用地用途的，以及不按照批准的规划设计方案建设居住区配套体育设施的，由规划和自然资源部门依法予以处理。
明示承办与办理环节
-/
def check_4ef847ad2add_25 : Rule :=
  ⟨"对擅自改变公共体育设施、居住区配套体育设施或者学校体育设施建设用地用途的，以及不按照批准的规划设计方案建设居住区配套体育设施的，", false, .department, "规划和自然资源部门", .response, "依法予以处理"⟩
theorem rule_4ef847ad2add_25 (e : Evidence) :
    review check_4ef847ad2add_25 e = .matched ↔ confirmed check_4ef847ad2add_25 e :=
  matched_iff check_4ef847ad2add_25 e
example : tests check_4ef847ad2add_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三十七条（节选）　行政机关及其工作人员违反本条例第十条规定，在法律、法规之外设置针对私营企业和个体工商户登记注册前置审批事项的，其行政行为无效，由上级机关责令改正；
明示承办与办理环节
-/
def check_30c186e41709_37 : Rule :=
  ⟨"行政机关及其工作人员违反本条例第十条规定，在法律、法规之外设置针对私营企业和个体工商户登记注册前置审批事项的，其行政行为无效，", false, .body, "上级机关", .order, "责令改正"⟩
theorem rule_30c186e41709_37 (e : Evidence) :
    review check_30c186e41709_37 e = .matched ↔ confirmed check_30c186e41709_37 e :=
  matched_iff check_30c186e41709_37 e
example : tests check_30c186e41709_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第六十三条（节选）　各级人民政府及其有关部门未依照本条例规定履行公共文化服务保障职责的，由有权机关责令限期改正；
明示承办与办理环节
-/
def check_70b7445c1a91_63 : Rule :=
  ⟨"各级人民政府及其有关部门未依照本条例规定履行公共文化服务保障职责的，", false, .body, "有权机关", .order, "责令限期改正"⟩
theorem rule_70b7445c1a91_63 (e : Evidence) :
    review check_70b7445c1a91_63 e = .matched ↔ confirmed check_70b7445c1a91_63 e :=
  matched_iff check_70b7445c1a91_63 e
example : tests check_70b7445c1a91_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第六十一条（节选）　违反本条例规定的其他行为，按照相关法律、法规应当予以处理的，由有关部门依法处理。
明示承办与办理环节
-/
def check_45c91a7b44e6_61 : Rule :=
  ⟨"违反本条例规定的其他行为，按照相关法律、法规应当予以处理的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_45c91a7b44e6_61 (e : Evidence) :
    review check_45c91a7b44e6_61 e = .matched ↔ confirmed check_45c91a7b44e6_61 e :=
  matched_iff check_45c91a7b44e6_61 e
example : tests check_45c91a7b44e6_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十条（节选）　企业的合并或者分立，应当由工商行政管理部门办理注册登记。
明示承办与办理环节
-/
def check_60370634f57d_50 : Rule :=
  ⟨"企业的合并或者分立，应当", false, .department, "工商行政管理部门", .operation, "办理注册登记"⟩
theorem rule_60370634f57d_50 (e : Evidence) :
    review check_60370634f57d_50 e = .matched ↔ confirmed check_60370634f57d_50 e :=
  matched_iff check_60370634f57d_50 e
example : tests check_60370634f57d_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十九条（节选）　本条例具体应用中的问题，由市人民政府农村工作主管部门负责解释。
明示承办与办理环节
-/
def check_e89f1cef2b5d_39 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "市人民政府农村工作主管部门", .response, "负责解释"⟩
theorem rule_e89f1cef2b5d_39 (e : Evidence) :
    review check_e89f1cef2b5d_39 e = .matched ↔ confirmed check_e89f1cef2b5d_39 e :=
  matched_iff check_e89f1cef2b5d_39 e
example : tests check_e89f1cef2b5d_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十三条（节选）　法规案经过常务委员会会议审议后，法制委员会根据常务委员会组成人员和各方面提出的意见进行审议，提出表决稿，由主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_8d2ac0144783_43 : Rule :=
  ⟨"法规案经过常务委员会会议审议后，法制委员会根据常务委员会组成人员和各方面提出的意见进行审议，提出表决稿，", false, .meeting, "主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_8d2ac0144783_43 (e : Evidence) :
    review check_8d2ac0144783_43 e = .matched ↔ confirmed check_8d2ac0144783_43 e :=
  matched_iff check_8d2ac0144783_43 e
example : tests check_8d2ac0144783_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十四条（节选）　经常务委员会会议审议后，法制委员会进行审议，提出表决稿，由主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_8d2ac0144783_44 : Rule :=
  ⟨"经常务委员会会议审议后，法制委员会进行审议，提出表决稿，", false, .meeting, "主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_8d2ac0144783_44 (e : Evidence) :
    review check_8d2ac0144783_44 e = .matched ↔ confirmed check_8d2ac0144783_44 e :=
  matched_iff check_8d2ac0144783_44 e
example : tests check_8d2ac0144783_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十五条（节选）　法规案经过常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见和各方面提出的意见进行统一审议，提出表决稿和审议结果的报告，由主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_8d2ac0144783_45 : Rule :=
  ⟨"法规案经过常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见和各方面提出的意见进行统一审议，提出表决稿和审议结果的报告，", false, .meeting, "主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_8d2ac0144783_45 (e : Evidence) :
    review check_8d2ac0144783_45 e = .matched ↔ confirmed check_8d2ac0144783_45 e :=
  matched_iff check_8d2ac0144783_45 e
example : tests check_8d2ac0144783_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第十三条（节选）　对影响和危害古树名木生长的生产、生活设施，由园林绿化部门责令有关单位或者个人限期采取措施，
明示承办与办理环节
-/
def check_f821c3e47422_13 : Rule :=
  ⟨"对影响和危害古树名木生长的生产、生活设施，", false, .department, "园林绿化部门", .order, "责令有关单位或者个人限期采取措施"⟩
theorem rule_f821c3e47422_13 (e : Evidence) :
    review check_f821c3e47422_13 e = .matched ↔ confirmed check_f821c3e47422_13 e :=
  matched_iff check_f821c3e47422_13 e
example : tests check_f821c3e47422_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第十七条（节选）　违反本条例第八条规定，损坏古树名木标志和其他附属设施的，由城市管理综合执法部门责令恢复原貌，
明示承办与办理环节
-/
def check_f821c3e47422_17 : Rule :=
  ⟨"违反本条例第八条规定，损坏古树名木标志和其他附属设施的，", false, .department, "城市管理综合执法部门", .order, "责令恢复原貌"⟩
theorem rule_f821c3e47422_17 (e : Evidence) :
    review check_f821c3e47422_17 e = .matched ↔ confirmed check_f821c3e47422_17 e :=
  matched_iff check_f821c3e47422_17 e
example : tests check_f821c3e47422_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第十九条（节选）　违反本条例第十二条第(一)项、第(二)项、第(三)项、第(四)项规定，损害古树名木的，由城市管理综合执法部门责令改正，
明示承办与办理环节
-/
def check_f821c3e47422_19 : Rule :=
  ⟨"违反本条例第十二条第(一)项、第(二)项、第(三)项、第(四)项规定，损害古树名木的，", false, .department, "城市管理综合执法部门", .order, "责令改正"⟩
theorem rule_f821c3e47422_19 (e : Evidence) :
    review check_f821c3e47422_19 e = .matched ↔ confirmed check_f821c3e47422_19 e :=
  matched_iff check_f821c3e47422_19 e
example : tests check_f821c3e47422_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第二十三条（节选）　古树名木损失鉴定办法由市城市管理综合执法部门制定。
明示承办与办理环节
-/
def check_f821c3e47422_23 : Rule :=
  ⟨"古树名木损失鉴定办法", false, .department, "市城市管理综合执法部门", .drafting, "制定"⟩
theorem rule_f821c3e47422_23 (e : Evidence) :
    review check_f821c3e47422_23 e = .matched ↔ confirmed check_f821c3e47422_23 e :=
  matched_iff check_f821c3e47422_23 e
example : tests check_f821c3e47422_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七十六条（节选）　城镇临时建设工程未取得临时建设工程规划许可证或者未按照临时建设工程规划许可证许可内容进行建设或者逾期未拆除的，由规划自然资源主管部门责令限期拆除，
明示承办与办理环节
-/
def check_6265f046b122_76 : Rule :=
  ⟨"城镇临时建设工程未取得临时建设工程规划许可证或者未按照临时建设工程规划许可证许可内容进行建设或者逾期未拆除的，", false, .department, "规划自然资源主管部门", .order, "责令限期拆除"⟩
theorem rule_6265f046b122_76 (e : Evidence) :
    review check_6265f046b122_76 e = .matched ↔ confirmed check_6265f046b122_76 e :=
  matched_iff check_6265f046b122_76 e
example : tests check_6265f046b122_76 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十四条（节选）　违反本条例规定非法占用、破坏基本农田的，按《中华人民共和国土地管理法》的规定，由土地行政主管部门责令退还非法占用的土地，
明示承办与办理环节
-/
def check_afff081e271e_24 : Rule :=
  ⟨"违反本条例规定非法占用、破坏基本农田的，按《中华人民共和国土地管理法》的规定，", false, .department, "土地行政主管部门", .order, "责令退还非法占用的土地"⟩
theorem rule_afff081e271e_24 (e : Evidence) :
    review check_afff081e271e_24 e = .matched ↔ confirmed check_afff081e271e_24 e :=
  matched_iff check_afff081e271e_24 e
example : tests check_afff081e271e_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十六条（节选）　违反本条例第十九条第二款规定，将配套学前教育设施擅自挪作他用的，由区教育行政部门收回被挪用的学前教育设施。
明示承办与办理环节
-/
def check_6d5ae69b36cc_26 : Rule :=
  ⟨"违反本条例第十九条第二款规定，将配套学前教育设施擅自挪作他用的，", false, .department, "区教育行政部门", .response, "收回被挪用的学前教育设施"⟩
theorem rule_6d5ae69b36cc_26 (e : Evidence) :
    review check_6d5ae69b36cc_26 e = .matched ↔ confirmed check_6d5ae69b36cc_26 e :=
  matched_iff check_6d5ae69b36cc_26 e
example : tests check_6d5ae69b36cc_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第四条（节选）　必要时，可以由市人民政府侨务工作机构认定。
可选承办与办理环节
-/
def check_5a30ec14cc75_4 : Rule :=
  ⟨"必要时，可以", true, .agency, "市人民政府侨务工作机构", .decision, "认定"⟩
theorem rule_5a30ec14cc75_4 (e : Evidence) :
    review check_5a30ec14cc75_4 e = .matched ↔ confirmed check_5a30ec14cc75_4 e :=
  matched_iff check_5a30ec14cc75_4 e
example : tests check_5a30ec14cc75_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十二条（节选）　无法实施原址保护，必须迁移异地保护或者拆除的，建设单位应当报市文物部门，由市人民政府批准；
明示承办与办理环节
-/
def check_d7fd767c9e16_12 : Rule :=
  ⟨"无法实施原址保护，必须迁移异地保护或者拆除的，建设单位应当报市文物部门，", false, .government, "市人民政府", .approval, "批准"⟩
theorem rule_d7fd767c9e16_12 (e : Evidence) :
    review check_d7fd767c9e16_12 e = .matched ↔ confirmed check_d7fd767c9e16_12 e :=
  matched_iff check_d7fd767c9e16_12 e
example : tests check_d7fd767c9e16_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十六条（节选）　专门档案馆收集档案的范围，由市有关主管部门制订，
明示承办与办理环节
-/
def check_0a6927abf77a_16 : Rule :=
  ⟨"专门档案馆收集档案的范围，", false, .department, "市有关主管部门", .drafting, "制订"⟩
theorem rule_0a6927abf77a_16 (e : Evidence) :
    review check_0a6927abf77a_16 e = .matched ↔ confirmed check_0a6927abf77a_16 e :=
  matched_iff check_0a6927abf77a_16 e
example : tests check_0a6927abf77a_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十七条（节选）　民办学校违反本办法第十四条的规定，在筹备设立期内招收学生的，由审批机关责令停止招生，
明示承办与办理环节
-/
def check_637859406bb9_37 : Rule :=
  ⟨"民办学校违反本办法第十四条的规定，在筹备设立期内招收学生的，", false, .body, "审批机关", .order, "责令停止招生"⟩
theorem rule_637859406bb9_37 (e : Evidence) :
    review check_637859406bb9_37 e = .matched ↔ confirmed check_637859406bb9_37 e :=
  matched_iff check_637859406bb9_37 e
example : tests check_637859406bb9_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第三十五条（节选）　在河流、湖泊新建、改建或者扩大排污口的，由生态环境部门负责对建设项目的环境影响报告书进行审批。
明示承办与办理环节
-/
def check_2799126a165f_35 : Rule :=
  ⟨"在河流、湖泊新建、改建或者扩大排污口的，", false, .department, "生态环境部门", .operation, "负责对建设项目的环境影响报告书进行审批"⟩
theorem rule_2799126a165f_35 (e : Evidence) :
    review check_2799126a165f_35 e = .matched ↔ confirmed check_2799126a165f_35 e :=
  matched_iff check_2799126a165f_35 e
example : tests check_2799126a165f_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第八条（节选）　对任用不具备安全专业知识的矿长的矿山企业，由区矿山安全主管部门责令限期改正；
明示承办与办理环节
-/
def check_290ebfbcc630_8 : Rule :=
  ⟨"对任用不具备安全专业知识的矿长的矿山企业，", false, .department, "区矿山安全主管部门", .order, "责令限期改正"⟩
theorem rule_290ebfbcc630_8 (e : Evidence) :
    review check_290ebfbcc630_8 e = .matched ↔ confirmed check_290ebfbcc630_8 e :=
  matched_iff check_290ebfbcc630_8 e
example : tests check_290ebfbcc630_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六十五条（节选）　使用国家明令淘汰的用能设备或者生产工艺的，由发展改革部门责令停止使用，
明示承办与办理环节
-/
def check_5f0023bddd78_65 : Rule :=
  ⟨"使用国家明令淘汰的用能设备或者生产工艺的，", false, .department, "发展改革部门", .order, "责令停止使用"⟩
theorem rule_5f0023bddd78_65 (e : Evidence) :
    review check_5f0023bddd78_65 e = .matched ↔ confirmed check_5f0023bddd78_65 e :=
  matched_iff check_5f0023bddd78_65 e
example : tests check_5f0023bddd78_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第十五条（节选）　跨区河道的规划治导线由市水行政主管部门组织河道所在地的区水行政主管部门拟定，
明示承办与办理环节
-/
def check_48a8b1488034_15 : Rule :=
  ⟨"跨区河道的规划治导线", false, .department, "市水行政主管部门", .operation, "组织河道所在地的区水行政主管部门拟定"⟩
theorem rule_48a8b1488034_15 (e : Evidence) :
    review check_48a8b1488034_15 e = .matched ↔ confirmed check_48a8b1488034_15 e :=
  matched_iff check_48a8b1488034_15 e
example : tests check_48a8b1488034_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十条（节选）　长安街及其延长线、高速公路、快速路以及机场地区的街区户外广告设施设置规划由市城市管理部门组织编制，
明示承办与办理环节
-/
def check_a7be32fafc73_10 : Rule :=
  ⟨"长安街及其延长线、高速公路、快速路以及机场地区的街区户外广告设施设置规划", false, .department, "市城市管理部门", .operation, "组织编制"⟩
theorem rule_a7be32fafc73_10 (e : Evidence) :
    review check_a7be32fafc73_10 e = .matched ↔ confirmed check_a7be32fafc73_10 e :=
  matched_iff check_a7be32fafc73_10 e
example : tests check_a7be32fafc73_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第七十条（节选）　景区违反本条例第三十三条第三款规定，对未在旅游公共信息和咨询平台进行备案的团队旅游给予门票折扣的，由旅游行政部门责令改正，
明示承办与办理环节
-/
def check_4c578a87a59e_70 : Rule :=
  ⟨"景区违反本条例第三十三条第三款规定，对未在旅游公共信息和咨询平台进行备案的团队旅游给予门票折扣的，", false, .department, "旅游行政部门", .order, "责令改正"⟩
theorem rule_4c578a87a59e_70 (e : Evidence) :
    review check_4c578a87a59e_70 e = .matched ↔ confirmed check_4c578a87a59e_70 e :=
  matched_iff check_4c578a87a59e_70 e
example : tests check_4c578a87a59e_70 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第三十六条（节选）　违反本条例，属于违反工商行政、物价、规划国土、卫生计生、城市管理、环境保护等方面法律、法规和规章的，由有关主管部门依法处理。
明示承办与办理环节
-/
def check_fcc798a40ffb_36 : Rule :=
  ⟨"违反本条例，属于违反工商行政、物价、规划国土、卫生计生、城市管理、环境保护等方面法律、法规和规章的，", false, .department, "有关主管部门", .response, "依法处理"⟩
theorem rule_fcc798a40ffb_36 (e : Evidence) :
    review check_fcc798a40ffb_36 e = .matched ↔ confirmed check_fcc798a40ffb_36 e :=
  matched_iff check_fcc798a40ffb_36 e
example : tests check_fcc798a40ffb_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第二十一条（节选）　本条例具体应用中的问题，由市人民政府负责解释。
明示承办与办理环节
-/
def check_c5e5fcb31220_21 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_c5e5fcb31220_21 (e : Evidence) :
    review check_c5e5fcb31220_21 e = .matched ↔ confirmed check_c5e5fcb31220_21 e :=
  matched_iff check_c5e5fcb31220_21 e
example : tests check_c5e5fcb31220_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十二条（节选）　水环境质量信息由市生态环境部门统一发布。
明示承办与办理环节
-/
def check_c07088b7d566_22 : Rule :=
  ⟨"水环境质量信息", false, .department, "市生态环境部门", .publication, "统一发布"⟩
theorem rule_c07088b7d566_22 (e : Evidence) :
    review check_c07088b7d566_22 e = .matched ↔ confirmed check_c07088b7d566_22 e :=
  matched_iff check_c07088b7d566_22 e
example : tests check_c07088b7d566_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十三条（节选）　湿地自然保护小区的设立，由所在地区园林绿化部门提出申请，
明示承办与办理环节
-/
def check_89753a224609_23 : Rule :=
  ⟨"湿地自然保护小区的设立，", false, .department, "所在地区园林绿化部门", .drafting, "提出申请"⟩
theorem rule_89753a224609_23 (e : Evidence) :
    review check_89753a224609_23 e = .matched ↔ confirmed check_89753a224609_23 e :=
  matched_iff check_89753a224609_23 e
example : tests check_89753a224609_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第五十八条（节选）　违反本条例第二十一条第二款规定，在燃气中掺杂、掺假的，由市场监督管理部门责令停止生产、销售，
明示承办与办理环节
-/
def check_5f15951357a5_58 : Rule :=
  ⟨"违反本条例第二十一条第二款规定，在燃气中掺杂、掺假的，", false, .department, "市场监督管理部门", .order, "责令停止生产、销售"⟩
theorem rule_5f15951357a5_58 (e : Evidence) :
    review check_5f15951357a5_58 e = .matched ↔ confirmed check_5f15951357a5_58 e :=
  matched_iff check_5f15951357a5_58 e
example : tests check_5f15951357a5_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第六十七条（节选）　违反本条例第四十二条第一款规定，在本市生产或者销售不符合国家和本市有关标准和规定的用气设备及其配件的，由市场监督管理部门责令停止生产、销售，
明示承办与办理环节
-/
def check_5f15951357a5_67 : Rule :=
  ⟨"违反本条例第四十二条第一款规定，在本市生产或者销售不符合国家和本市有关标准和规定的用气设备及其配件的，", false, .department, "市场监督管理部门", .order, "责令停止生产、销售"⟩
theorem rule_5f15951357a5_67 (e : Evidence) :
    review check_5f15951357a5_67 e = .matched ↔ confirmed check_5f15951357a5_67 e :=
  matched_iff check_5f15951357a5_67 e
example : tests check_5f15951357a5_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第四十二条（节选）　本条例具体应用中的问题，由市科学技术行政部门负责解释。
明示承办与办理环节
-/
def check_d02355c26278_42 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "市科学技术行政部门", .response, "负责解释"⟩
theorem rule_d02355c26278_42 (e : Evidence) :
    review check_d02355c26278_42 e = .matched ↔ confirmed check_d02355c26278_42 e :=
  matched_iff check_d02355c26278_42 e
example : tests check_d02355c26278_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第四十四条（节选）　本条例具体应用中的问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_e5aafec255f5_44 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_e5aafec255f5_44 (e : Evidence) :
    review check_e5aafec255f5_44 e = .matched ↔ confirmed check_e5aafec255f5_44 e :=
  matched_iff check_e5aafec255f5_44 e
example : tests check_e5aafec255f5_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第二十五条（节选）　施工影响公共供水管网安全的，建设单位或者施工单位应当与公共供水单位商定并采取相应的保护措施，由施工单位负责实施。
明示承办与办理环节
-/
def check_a06122e15e49_25 : Rule :=
  ⟨"施工影响公共供水管网安全的，建设单位或者施工单位应当与公共供水单位商定并采取相应的保护措施，", false, .unit, "施工单位", .operation, "负责实施"⟩
theorem rule_a06122e15e49_25 (e : Evidence) :
    review check_a06122e15e49_25 e = .matched ↔ confirmed check_a06122e15e49_25 e :=
  matched_iff check_a06122e15e49_25 e
example : tests check_a06122e15e49_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十七条（节选）　区人民政府工作部门、街道办事处及其工作人员违反本条例规定，未依法依规履行职责的，由区人民政府责令改正、通报批评；
明示承办与办理环节
-/
def check_bb64a57ec8c1_47 : Rule :=
  ⟨"区人民政府工作部门、街道办事处及其工作人员违反本条例规定，未依法依规履行职责的，", false, .government, "区人民政府", .order, "责令改正、通报批评"⟩
theorem rule_bb64a57ec8c1_47 (e : Evidence) :
    review check_bb64a57ec8c1_47 e = .matched ↔ confirmed check_bb64a57ec8c1_47 e :=
  matched_iff check_bb64a57ec8c1_47 e
example : tests check_bb64a57ec8c1_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第二十四条（节选）　本条例实施办法由市人民政府制定。
明示承办与办理环节
-/
def check_3a47361a5cba_24 : Rule :=
  ⟨"本条例实施办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_3a47361a5cba_24 (e : Evidence) :
    review check_3a47361a5cba_24 e = .matched ↔ confirmed check_3a47361a5cba_24 e :=
  matched_iff check_3a47361a5cba_24 e
example : tests check_3a47361a5cba_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十八条（节选）　违反本条例规定，在建议、申请、推荐代表性项目、代表性传承人、项目保护单位中弄虚作假的，由文化和旅游主管部门取消参评资格。
明示承办与办理环节
-/
def check_b5d83e6244aa_58 : Rule :=
  ⟨"违反本条例规定，在建议、申请、推荐代表性项目、代表性传承人、项目保护单位中弄虚作假的，", false, .department, "文化和旅游主管部门", .response, "取消参评资格"⟩
theorem rule_b5d83e6244aa_58 (e : Evidence) :
    review check_b5d83e6244aa_58 e = .matched ↔ confirmed check_b5d83e6244aa_58 e :=
  matched_iff check_b5d83e6244aa_58 e
example : tests check_b5d83e6244aa_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第二十五条（节选）　本条例具体应用中的问题，由市人民政府负责解释。
明示承办与办理环节
-/
def check_a4db9d566f2a_25 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_a4db9d566f2a_25 (e : Evidence) :
    review check_a4db9d566f2a_25 e = .matched ↔ confirmed check_a4db9d566f2a_25 e :=
  matched_iff check_a4db9d566f2a_25 e
example : tests check_a4db9d566f2a_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
