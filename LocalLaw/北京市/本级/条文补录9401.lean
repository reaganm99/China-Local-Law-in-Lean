import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十八条（节选）　市和区、县人民政府鼓励和支持示范区内的企业开展并购重组，对符合条件的，按照规定给予政策和资金支持。
按明文援引核对办理
-/
def check_735b9808b856_48 : Rule :=
  ⟨"市和区、县人民政府鼓励和支持示范区内的企业开展并购重组，对符合条件的，", "按照", "规定", "给予政策和资金支持", .direct⟩
theorem rule_735b9808b856_48 (e : Evidence) :
    review check_735b9808b856_48 e = success check_735b9808b856_48.mode ↔
    e.scope check_735b9808b856_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_735b9808b856_48.authority = .yes ∧ e.version check_735b9808b856_48.authority = .yes ∧
    route check_735b9808b856_48 e = .yes ∧ e.performed check_735b9808b856_48.act = .yes ∧
    e.conformity check_735b9808b856_48.authority check_735b9808b856_48.act = .yes :=
  success_iff check_735b9808b856_48 e
example : tests check_735b9808b856_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十八条（节选）　涉农区、乡镇人民政府和村民委员会应当畅通社情民意收集渠道，健全接诉即办工作机制，发挥矛盾纠纷调处机构、调解组织、法律专业工作者等作用，就地预防化解农村基层矛盾纠纷，并按照相关规定及时反馈处理情况。
按明文援引核对办理
-/
def check_9233738b5baf_48 : Rule :=
  ⟨"涉农区、乡镇人民政府和村民委员会应当畅通社情民意收集渠道，健全接诉即办工作机制，发挥矛盾纠纷调处机构、调解组织、法律专业工作者等作用，就地预防化解农村基层矛盾纠纷，并", "按照", "相关规定", "及时反馈处理情况", .direct⟩
theorem rule_9233738b5baf_48 (e : Evidence) :
    review check_9233738b5baf_48 e = success check_9233738b5baf_48.mode ↔
    e.scope check_9233738b5baf_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9233738b5baf_48.authority = .yes ∧ e.version check_9233738b5baf_48.authority = .yes ∧
    route check_9233738b5baf_48 e = .yes ∧ e.performed check_9233738b5baf_48.act = .yes ∧
    e.conformity check_9233738b5baf_48.authority check_9233738b5baf_48.act = .yes :=
  success_iff check_9233738b5baf_48 e
example : tests check_9233738b5baf_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十四条（节选）　对在办理代表建议、批评和意见工作中做出显著成绩的承办单位和个人，按照本市有关规定给予表彰、奖励。
按明文援引核对办理
-/
def check_c744bcdb48a6_34 : Rule :=
  ⟨"对在办理代表建议、批评和意见工作中做出显著成绩的承办单位和个人，", "按照", "本市有关规定", "给予表彰、奖励", .direct⟩
theorem rule_c744bcdb48a6_34 (e : Evidence) :
    review check_c744bcdb48a6_34 e = success check_c744bcdb48a6_34.mode ↔
    e.scope check_c744bcdb48a6_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c744bcdb48a6_34.authority = .yes ∧ e.version check_c744bcdb48a6_34.authority = .yes ∧
    route check_c744bcdb48a6_34 e = .yes ∧ e.performed check_c744bcdb48a6_34.act = .yes ∧
    e.conformity check_c744bcdb48a6_34.authority check_c744bcdb48a6_34.act = .yes :=
  success_iff check_c744bcdb48a6_34 e
example : tests check_c744bcdb48a6_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十六条（节选）　区和乡、民族乡、镇人民代表大会代表建议、批评和意见的提出、交办、办理和监督，参照本条例的规定执行。
按参照援引核对办理
-/
def check_c744bcdb48a6_36 : Rule :=
  ⟨"区和乡、民族乡、镇人民代表大会代表建议、批评和意见的提出、交办、办理和监督，", "参照", "本条例的规定", "执行", .analogous⟩
theorem rule_c744bcdb48a6_36 (e : Evidence) :
    review check_c744bcdb48a6_36 e = success check_c744bcdb48a6_36.mode ↔
    e.scope check_c744bcdb48a6_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c744bcdb48a6_36.authority = .yes ∧ e.version check_c744bcdb48a6_36.authority = .yes ∧
    route check_c744bcdb48a6_36 e = .yes ∧ e.performed check_c744bcdb48a6_36.act = .yes ∧
    e.conformity check_c744bcdb48a6_36.authority check_c744bcdb48a6_36.act = .yes :=
  success_iff check_c744bcdb48a6_36 e
example : tests check_c744bcdb48a6_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十条（节选）　法规案的提出、审议和表决，按照国家和本市有关制定地方性法规的规定执行。
按明文援引核对办理
-/
def check_69b9fa6a7fff_20 : Rule :=
  ⟨"法规案的提出、审议和表决，", "按照", "国家和本市有关制定地方性法规的规定", "执行", .direct⟩
theorem rule_69b9fa6a7fff_20 (e : Evidence) :
    review check_69b9fa6a7fff_20 e = success check_69b9fa6a7fff_20.mode ↔
    e.scope check_69b9fa6a7fff_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_69b9fa6a7fff_20.authority = .yes ∧ e.version check_69b9fa6a7fff_20.authority = .yes ∧
    route check_69b9fa6a7fff_20 e = .yes ∧ e.performed check_69b9fa6a7fff_20.act = .yes ∧
    e.conformity check_69b9fa6a7fff_20.authority check_69b9fa6a7fff_20.act = .yes :=
  success_iff check_69b9fa6a7fff_20 e
example : tests check_69b9fa6a7fff_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十条（节选）　国民经济和社会发展五年规划纲要的审查、批准和调整程序，参照本规则第十一条、第三十六条、第三十七条、第三十八条、第三十九条的规定执行。
按参照援引核对办理
-/
def check_0c0e9e376f6f_40 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要的审查、批准和调整程序，", "参照", "本规则第十一条、第三十六条、第三十七条、第三十八条、第三十九条的规定", "执行", .analogous⟩
theorem rule_0c0e9e376f6f_40 (e : Evidence) :
    review check_0c0e9e376f6f_40 e = success check_0c0e9e376f6f_40.mode ↔
    e.scope check_0c0e9e376f6f_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0c0e9e376f6f_40.authority = .yes ∧ e.version check_0c0e9e376f6f_40.authority = .yes ∧
    route check_0c0e9e376f6f_40 e = .yes ∧ e.performed check_0c0e9e376f6f_40.act = .yes ∧
    e.conformity check_0c0e9e376f6f_40.authority check_0c0e9e376f6f_40.act = .yes :=
  success_iff check_0c0e9e376f6f_40 e
example : tests check_0c0e9e376f6f_40 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第五十六条（节选）　人民法院、人民检察院对信访人提出的属于其职责范围内的信访请求，应当予以登记，依照法律或者相关规定处理，告知、答复信访人。
按明文援引核对办理
-/
def check_dc11849470fc_56 : Rule :=
  ⟨"人民法院、人民检察院对信访人提出的属于其职责范围内的信访请求，应当予以登记，", "依照", "法律或者相关规定", "处理，告知、答复信访人", .direct⟩
theorem rule_dc11849470fc_56 (e : Evidence) :
    review check_dc11849470fc_56 e = success check_dc11849470fc_56.mode ↔
    e.scope check_dc11849470fc_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dc11849470fc_56.authority = .yes ∧ e.version check_dc11849470fc_56.authority = .yes ∧
    route check_dc11849470fc_56 e = .yes ∧ e.performed check_dc11849470fc_56.act = .yes ∧
    e.conformity check_dc11849470fc_56.authority check_dc11849470fc_56.act = .yes :=
  success_iff check_dc11849470fc_56 e
example : tests check_dc11849470fc_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二十七条（节选）　常务委员会根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定以及本市有关规定，确定对决算草案和预算执行情况报告的重点审查内容。
按明文援引核对办理
-/
def check_40a96db71e92_27 : Rule :=
  ⟨"常务委员会", "根据", "《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定以及本市有关规定", "确定对决算草案和预算执行情况报告的重点审查内容", .direct⟩
theorem rule_40a96db71e92_27 (e : Evidence) :
    review check_40a96db71e92_27 e = success check_40a96db71e92_27.mode ↔
    e.scope check_40a96db71e92_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_40a96db71e92_27.authority = .yes ∧ e.version check_40a96db71e92_27.authority = .yes ∧
    route check_40a96db71e92_27 e = .yes ∧ e.performed check_40a96db71e92_27.act = .yes ∧
    e.conformity check_40a96db71e92_27.authority check_40a96db71e92_27.act = .yes :=
  success_iff check_40a96db71e92_27 e
example : tests check_40a96db71e92_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十一条（节选）　乡、民族乡、镇人民代表大会，区人民代表大会常务委员会街道工作委员会开展备案审查工作，参照本章规定执行。
按参照援引核对办理
-/
def check_40a96db71e92_71 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会，区人民代表大会常务委员会街道工作委员会开展备案审查工作，", "参照", "本章规定", "执行", .analogous⟩
theorem rule_40a96db71e92_71 (e : Evidence) :
    review check_40a96db71e92_71 e = success check_40a96db71e92_71.mode ↔
    e.scope check_40a96db71e92_71.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_40a96db71e92_71.authority = .yes ∧ e.version check_40a96db71e92_71.authority = .yes ∧
    route check_40a96db71e92_71 e = .yes ∧ e.performed check_40a96db71e92_71.act = .yes ∧
    e.conformity check_40a96db71e92_71.authority check_40a96db71e92_71.act = .yes :=
  success_iff check_40a96db71e92_71 e
example : tests check_40a96db71e92_71 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十九条（节选）　前款规定遇有重大事项，应当依照相关规定向党中央、国务院请示报告。
按明文援引核对办理
-/
def check_6265f046b122_19 : Rule :=
  ⟨"前款规定遇有重大事项，应当", "依照", "相关规定", "向党中央、国务院请示报告", .direct⟩
theorem rule_6265f046b122_19 (e : Evidence) :
    review check_6265f046b122_19 e = success check_6265f046b122_19.mode ↔
    e.scope check_6265f046b122_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6265f046b122_19.authority = .yes ∧ e.version check_6265f046b122_19.authority = .yes ∧
    route check_6265f046b122_19 e = .yes ∧ e.performed check_6265f046b122_19.act = .yes ∧
    e.conformity check_6265f046b122_19.authority check_6265f046b122_19.act = .yes :=
  success_iff check_6265f046b122_19 e
example : tests check_6265f046b122_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十四条（节选）　市网信部门应当按照国家有关规定为符合条件的外商投资企业高效开展重要数据和个人信息出境安全评估提供便利。
按明文援引核对办理
-/
def check_2139762f0f55_34 : Rule :=
  ⟨"市网信部门应当", "按照", "国家有关规定", "为符合条件的外商投资企业高效开展重要数据和个人信息出境安全评估提供便利", .direct⟩
theorem rule_2139762f0f55_34 (e : Evidence) :
    review check_2139762f0f55_34 e = success check_2139762f0f55_34.mode ↔
    e.scope check_2139762f0f55_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2139762f0f55_34.authority = .yes ∧ e.version check_2139762f0f55_34.authority = .yes ∧
    route check_2139762f0f55_34 e = .yes ∧ e.performed check_2139762f0f55_34.act = .yes ∧
    e.conformity check_2139762f0f55_34.authority check_2139762f0f55_34.act = .yes :=
  success_iff check_2139762f0f55_34 e
example : tests check_2139762f0f55_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十六条（节选）　前款规定以外的工会组织具备《中华人民共和国民法典》规定的法人条件的，按照中华全国总工会的有关规定，经办理法人资格登记，取得社会团体法人资格。
按明文援引核对办理
-/
def check_b6dee3f2f244_16 : Rule :=
  ⟨"前款规定以外的工会组织具备《中华人民共和国民法典》规定的法人条件的，", "按照", "中华全国总工会的有关规定", "经办理法人资格登记，取得社会团体法人资格", .direct⟩
theorem rule_b6dee3f2f244_16 (e : Evidence) :
    review check_b6dee3f2f244_16 e = success check_b6dee3f2f244_16.mode ↔
    e.scope check_b6dee3f2f244_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b6dee3f2f244_16.authority = .yes ∧ e.version check_b6dee3f2f244_16.authority = .yes ∧
    route check_b6dee3f2f244_16 e = .yes ∧ e.performed check_b6dee3f2f244_16.act = .yes ∧
    e.conformity check_b6dee3f2f244_16.authority check_b6dee3f2f244_16.act = .yes :=
  success_iff check_b6dee3f2f244_16 e
example : tests check_b6dee3f2f244_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十五条（节选）　在本市城市规划区域内进行基本建设的单位，应当于建设工程竣工验收后的规定时间内，按照规定向有关专门档案馆和有关主管部门报送工程竣工档案。
按明文援引核对办理
-/
def check_0a6927abf77a_15 : Rule :=
  ⟨"在本市城市规划区域内进行基本建设的单位，应当于建设工程竣工验收后的规定时间内，", "按照", "规定", "向有关专门档案馆和有关主管部门报送工程竣工档案", .direct⟩
theorem rule_0a6927abf77a_15 (e : Evidence) :
    review check_0a6927abf77a_15 e = success check_0a6927abf77a_15.mode ↔
    e.scope check_0a6927abf77a_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0a6927abf77a_15.authority = .yes ∧ e.version check_0a6927abf77a_15.authority = .yes ∧
    route check_0a6927abf77a_15 e = .yes ∧ e.performed check_0a6927abf77a_15.act = .yes ∧
    e.conformity check_0a6927abf77a_15.authority check_0a6927abf77a_15.act = .yes :=
  success_iff check_0a6927abf77a_15 e
example : tests check_0a6927abf77a_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二十七条（节选）　市园林绿化、规划和自然资源部门应当按照国家有关规定，完善修筑直接为林业生产经营服务的工程设施用地政策，保障合理用地需求。
按明文援引核对办理
-/
def check_663cc1b16af1_27 : Rule :=
  ⟨"市园林绿化、规划和自然资源部门应当", "按照", "国家有关规定", "完善修筑直接为林业生产经营服务的工程设施用地政策，保障合理用地需求", .direct⟩
theorem rule_663cc1b16af1_27 (e : Evidence) :
    review check_663cc1b16af1_27 e = success check_663cc1b16af1_27.mode ↔
    e.scope check_663cc1b16af1_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_663cc1b16af1_27.authority = .yes ∧ e.version check_663cc1b16af1_27.authority = .yes ∧
    route check_663cc1b16af1_27 e = .yes ∧ e.performed check_663cc1b16af1_27.act = .yes ∧
    e.conformity check_663cc1b16af1_27.authority check_663cc1b16af1_27.act = .yes :=
  success_iff check_663cc1b16af1_27 e
example : tests check_663cc1b16af1_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十五条（节选）　出资人要求取得合理回报的民办学校，按照国家有关规定享受税收优惠政策。
按明文援引核对办理
-/
def check_637859406bb9_35 : Rule :=
  ⟨"出资人要求取得合理回报的民办学校，", "按照", "国家有关规定", "享受税收优惠政策", .direct⟩
theorem rule_637859406bb9_35 (e : Evidence) :
    review check_637859406bb9_35 e = success check_637859406bb9_35.mode ↔
    e.scope check_637859406bb9_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_637859406bb9_35.authority = .yes ∧ e.version check_637859406bb9_35.authority = .yes ∧
    route check_637859406bb9_35 e = .yes ∧ e.performed check_637859406bb9_35.act = .yes ∧
    e.conformity check_637859406bb9_35.authority check_637859406bb9_35.act = .yes :=
  success_iff check_637859406bb9_35 e
example : tests check_637859406bb9_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十九条（节选）　跨省、市的河流、湖泊、水库、渠道的水功能区划，按照国家规定执行。
按明文援引核对办理
-/
def check_2799126a165f_29 : Rule :=
  ⟨"跨省、市的河流、湖泊、水库、渠道的水功能区划，", "按照", "国家规定", "执行", .direct⟩
theorem rule_2799126a165f_29 (e : Evidence) :
    review check_2799126a165f_29 e = success check_2799126a165f_29.mode ↔
    e.scope check_2799126a165f_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2799126a165f_29.authority = .yes ∧ e.version check_2799126a165f_29.authority = .yes ∧
    route check_2799126a165f_29 e = .yes ∧ e.performed check_2799126a165f_29.act = .yes ∧
    e.conformity check_2799126a165f_29.authority check_2799126a165f_29.act = .yes :=
  success_iff check_2799126a165f_29 e
example : tests check_2799126a165f_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二条（节选）　官厅水库相关管理活动，以及小清河分洪区与永定河蓄滞洪功能相关的管理活动，按照本条例的规定执行。
按明文援引核对办理
-/
def check_a1d28a3cc3d7_2 : Rule :=
  ⟨"官厅水库相关管理活动，以及小清河分洪区与永定河蓄滞洪功能相关的管理活动，", "按照", "本条例的规定", "执行", .direct⟩
theorem rule_a1d28a3cc3d7_2 (e : Evidence) :
    review check_a1d28a3cc3d7_2 e = success check_a1d28a3cc3d7_2.mode ↔
    e.scope check_a1d28a3cc3d7_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a1d28a3cc3d7_2.authority = .yes ∧ e.version check_a1d28a3cc3d7_2.authority = .yes ∧
    route check_a1d28a3cc3d7_2 e = .yes ∧ e.performed check_a1d28a3cc3d7_2.act = .yes ∧
    e.conformity check_a1d28a3cc3d7_2.authority check_a1d28a3cc3d7_2.act = .yes :=
  success_iff check_a1d28a3cc3d7_2 e
example : tests check_a1d28a3cc3d7_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第四十七条（节选）　本市行政区域内的隧洞、管道等地下输水工程以及蓄水、提水工程的保护管理，按照本条例的有关规定执行。
按明文援引核对办理
-/
def check_67ba9cb96090_47 : Rule :=
  ⟨"本市行政区域内的隧洞、管道等地下输水工程以及蓄水、提水工程的保护管理，", "按照", "本条例的有关规定", "执行", .direct⟩
theorem rule_67ba9cb96090_47 (e : Evidence) :
    review check_67ba9cb96090_47 e = success check_67ba9cb96090_47.mode ↔
    e.scope check_67ba9cb96090_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_67ba9cb96090_47.authority = .yes ∧ e.version check_67ba9cb96090_47.authority = .yes ∧
    route check_67ba9cb96090_47 e = .yes ∧ e.performed check_67ba9cb96090_47.act = .yes ∧
    e.conformity check_67ba9cb96090_47.authority check_67ba9cb96090_47.act = .yes :=
  success_iff check_67ba9cb96090_47 e
example : tests check_67ba9cb96090_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第二十六条（节选）　农村分散式供水的卫生管理，参照本条例第十二条的规定执行。
按参照援引核对办理
-/
def check_9760137ced04_26 : Rule :=
  ⟨"农村分散式供水的卫生管理，", "参照", "本条例第十二条的规定", "执行", .analogous⟩
theorem rule_9760137ced04_26 (e : Evidence) :
    review check_9760137ced04_26 e = success check_9760137ced04_26.mode ↔
    e.scope check_9760137ced04_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9760137ced04_26.authority = .yes ∧ e.version check_9760137ced04_26.authority = .yes ∧
    route check_9760137ced04_26 e = .yes ∧ e.performed check_9760137ced04_26.act = .yes ∧
    e.conformity check_9760137ced04_26.authority check_9760137ced04_26.act = .yes :=
  success_iff check_9760137ced04_26 e
example : tests check_9760137ced04_26 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第十三条（节选）　采矿许可证的有效期限，按照国家有关规定执行。
按明文援引核对办理
-/
def check_d3a0e77d33e0_13 : Rule :=
  ⟨"采矿许可证的有效期限，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_d3a0e77d33e0_13 (e : Evidence) :
    review check_d3a0e77d33e0_13 e = success check_d3a0e77d33e0_13.mode ↔
    e.scope check_d3a0e77d33e0_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d3a0e77d33e0_13.authority = .yes ∧ e.version check_d3a0e77d33e0_13.authority = .yes ∧
    route check_d3a0e77d33e0_13 e = .yes ∧ e.performed check_d3a0e77d33e0_13.act = .yes ∧
    e.conformity check_d3a0e77d33e0_13.authority check_d3a0e77d33e0_13.act = .yes :=
  success_iff check_d3a0e77d33e0_13 e
example : tests check_d3a0e77d33e0_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第六十五条（节选）　经许可的道路运输经营者在停业整顿期间仍从事道路运输经营活动的，由道路运输管理机构按照未经许可擅自从事道路运输经营活动的有关规定处理。
按明文援引核对办理
-/
def check_80728dd05c7f_65 : Rule :=
  ⟨"经许可的道路运输经营者在停业整顿期间仍从事道路运输经营活动的，由道路运输管理机构", "按照", "未经许可擅自从事道路运输经营活动的有关规定", "处理", .direct⟩
theorem rule_80728dd05c7f_65 (e : Evidence) :
    review check_80728dd05c7f_65 e = success check_80728dd05c7f_65.mode ↔
    e.scope check_80728dd05c7f_65.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_80728dd05c7f_65.authority = .yes ∧ e.version check_80728dd05c7f_65.authority = .yes ∧
    route check_80728dd05c7f_65 e = .yes ∧ e.performed check_80728dd05c7f_65.act = .yes ∧
    e.conformity check_80728dd05c7f_65.authority check_80728dd05c7f_65.act = .yes :=
  success_iff check_80728dd05c7f_65 e
example : tests check_80728dd05c7f_65 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
