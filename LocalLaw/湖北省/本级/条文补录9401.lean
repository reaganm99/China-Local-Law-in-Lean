import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十七条（节选）　市场准入负面清单按照国家有关规定执行。
按明文援引核对办理
-/
def check_db4bbb9103b7_37 : Rule :=
  ⟨"市场准入负面清单", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_db4bbb9103b7_37 (e : Evidence) :
    review check_db4bbb9103b7_37 e = success check_db4bbb9103b7_37.mode ↔
    e.scope check_db4bbb9103b7_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_db4bbb9103b7_37.authority = .yes ∧ e.version check_db4bbb9103b7_37.authority = .yes ∧
    route check_db4bbb9103b7_37 e = .yes ∧ e.performed check_db4bbb9103b7_37.act = .yes ∧
    e.conformity check_db4bbb9103b7_37.authority check_db4bbb9103b7_37.act = .yes :=
  success_iff check_db4bbb9103b7_37 e
example : tests check_db4bbb9103b7_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十二条（节选）　企业事业单位专利技术及产品的研究开发费用以及专利申请费、专利代理费等费用，按照法律法规和国家有关规定,在计算企业所得税应纳税所得额时加计扣除。
按明文援引核对办理
-/
def check_5516b293877e_12 : Rule :=
  ⟨"企业事业单位专利技术及产品的研究开发费用以及专利申请费、专利代理费等费用，", "按照", "法律法规和国家有关规定", "在计算企业所得税应纳税所得额时加计扣除", .direct⟩
theorem rule_5516b293877e_12 (e : Evidence) :
    review check_5516b293877e_12 e = success check_5516b293877e_12.mode ↔
    e.scope check_5516b293877e_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5516b293877e_12.authority = .yes ∧ e.version check_5516b293877e_12.authority = .yes ∧
    route check_5516b293877e_12 e = .yes ∧ e.performed check_5516b293877e_12.act = .yes ∧
    e.conformity check_5516b293877e_12.authority check_5516b293877e_12.act = .yes :=
  success_iff check_5516b293877e_12 e
example : tests check_5516b293877e_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十七条（节选）　适龄儿童、少年随其父母或者其他法定监护人在非户籍所在地居住的，可以在其父母或者其他法定监护人工作或者居住地接受义务教育，当地人民政府应当为其提供平等接受教育的条件，教育行政部门应当按照有关规定予以保障。
按明文援引核对办理
-/
def check_ff0a24b463c4_17 : Rule :=
  ⟨"适龄儿童、少年随其父母或者其他法定监护人在非户籍所在地居住的，可以在其父母或者其他法定监护人工作或者居住地接受义务教育，当地人民政府应当为其提供平等接受教育的条件，教育行政部门应当", "按照", "有关规定", "予以保障", .direct⟩
theorem rule_ff0a24b463c4_17 (e : Evidence) :
    review check_ff0a24b463c4_17 e = success check_ff0a24b463c4_17.mode ↔
    e.scope check_ff0a24b463c4_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff0a24b463c4_17.authority = .yes ∧ e.version check_ff0a24b463c4_17.authority = .yes ∧
    route check_ff0a24b463c4_17 e = .yes ∧ e.performed check_ff0a24b463c4_17.act = .yes ∧
    e.conformity check_ff0a24b463c4_17.authority check_ff0a24b463c4_17.act = .yes :=
  success_iff check_ff0a24b463c4_17 e
example : tests check_ff0a24b463c4_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十一条（节选）　省国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_84590a6880d3_41 : Rule :=
  ⟨"省国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_84590a6880d3_41 (e : Evidence) :
    review check_84590a6880d3_41 e = success check_84590a6880d3_41.mode ↔
    e.scope check_84590a6880d3_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_84590a6880d3_41.authority = .yes ∧ e.version check_84590a6880d3_41.authority = .yes ∧
    route check_84590a6880d3_41 e = .yes ∧ e.performed check_84590a6880d3_41.act = .yes ∧
    e.conformity check_84590a6880d3_41.authority check_84590a6880d3_41.act = .yes :=
  success_iff check_84590a6880d3_41 e
example : tests check_84590a6880d3_41 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十二条（节选）　网络交易平台的经营者应当核存并按照规定公开销售商品或者提供服务的经营者所提交的相关信息，协助价格主管部门进行监督管理，维护网络交易价格秩序。
按明文援引核对办理
-/
def check_6de1381e0511_12 : Rule :=
  ⟨"网络交易平台的经营者应当核存并", "按照", "规定", "公开销售商品或者提供服务的经营者所提交的相关信息，协助价格主管部门进行监督管理，维护网络交易价格秩序", .direct⟩
theorem rule_6de1381e0511_12 (e : Evidence) :
    review check_6de1381e0511_12 e = success check_6de1381e0511_12.mode ↔
    e.scope check_6de1381e0511_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6de1381e0511_12.authority = .yes ∧ e.version check_6de1381e0511_12.authority = .yes ∧
    route check_6de1381e0511_12 e = .yes ∧ e.performed check_6de1381e0511_12.act = .yes ∧
    e.conformity check_6de1381e0511_12.authority check_6de1381e0511_12.act = .yes :=
  success_iff check_6de1381e0511_12 e
example : tests check_6de1381e0511_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第三十五条（节选）　革命老区属于少数民族地区、边远地区或者贫困地区的，在适用本条例的同时，按照规定享有其他优惠政策。
按明文援引核对办理
-/
def check_c07c8100ec8d_35 : Rule :=
  ⟨"革命老区属于少数民族地区、边远地区或者贫困地区的，在适用本条例的同时，", "按照", "规定", "享有其他优惠政策", .direct⟩
theorem rule_c07c8100ec8d_35 (e : Evidence) :
    review check_c07c8100ec8d_35 e = success check_c07c8100ec8d_35.mode ↔
    e.scope check_c07c8100ec8d_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c07c8100ec8d_35.authority = .yes ∧ e.version check_c07c8100ec8d_35.authority = .yes ∧
    route check_c07c8100ec8d_35 e = .yes ∧ e.performed check_c07c8100ec8d_35.act = .yes ∧
    e.conformity check_c07c8100ec8d_35.authority check_c07c8100ec8d_35.act = .yes :=
  success_iff check_c07c8100ec8d_35 e
example : tests check_c07c8100ec8d_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第四十一条（节选）　用于公路路政监督检查的专用车辆，应当按照规定设置统一的车身标志、示警灯。
按明文援引核对办理
-/
def check_90ef4a6a5fc5_41 : Rule :=
  ⟨"用于公路路政监督检查的专用车辆，应当", "按照", "规定", "设置统一的车身标志、示警灯", .direct⟩
theorem rule_90ef4a6a5fc5_41 (e : Evidence) :
    review check_90ef4a6a5fc5_41 e = success check_90ef4a6a5fc5_41.mode ↔
    e.scope check_90ef4a6a5fc5_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_90ef4a6a5fc5_41.authority = .yes ∧ e.version check_90ef4a6a5fc5_41.authority = .yes ∧
    route check_90ef4a6a5fc5_41 e = .yes ∧ e.performed check_90ef4a6a5fc5_41.act = .yes ∧
    e.conformity check_90ef4a6a5fc5_41.authority check_90ef4a6a5fc5_41.act = .yes :=
  success_iff check_90ef4a6a5fc5_41 e
example : tests check_90ef4a6a5fc5_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第十三条（节选）　对可能被转移、隐匿、篡改、毁弃的财务、会计、业务、管理等资料，经单位主要负责人批准，内部审计机构有权按照规定予以暂时封存。
按明文援引核对办理
-/
def check_2db6416b9e89_13 : Rule :=
  ⟨"对可能被转移、隐匿、篡改、毁弃的财务、会计、业务、管理等资料，经单位主要负责人批准，内部审计机构有权", "按照", "规定", "予以暂时封存", .direct⟩
theorem rule_2db6416b9e89_13 (e : Evidence) :
    review check_2db6416b9e89_13 e = success check_2db6416b9e89_13.mode ↔
    e.scope check_2db6416b9e89_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2db6416b9e89_13.authority = .yes ∧ e.version check_2db6416b9e89_13.authority = .yes ∧
    route check_2db6416b9e89_13 e = .yes ∧ e.performed check_2db6416b9e89_13.act = .yes ∧
    e.conformity check_2db6416b9e89_13.authority check_2db6416b9e89_13.act = .yes :=
  success_iff check_2db6416b9e89_13 e
example : tests check_2db6416b9e89_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十八条（节选）　建成的农村公路，应当按照国家有关规定设置必要的交通标志。
按明文援引核对办理
-/
def check_d1ff492bedb4_18 : Rule :=
  ⟨"建成的农村公路，应当", "按照", "国家有关规定", "设置必要的交通标志", .direct⟩
theorem rule_d1ff492bedb4_18 (e : Evidence) :
    review check_d1ff492bedb4_18 e = success check_d1ff492bedb4_18.mode ↔
    e.scope check_d1ff492bedb4_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d1ff492bedb4_18.authority = .yes ∧ e.version check_d1ff492bedb4_18.authority = .yes ∧
    route check_d1ff492bedb4_18 e = .yes ∧ e.performed check_d1ff492bedb4_18.act = .yes ∧
    e.conformity check_d1ff492bedb4_18.authority check_d1ff492bedb4_18.act = .yes :=
  success_iff check_d1ff492bedb4_18 e
example : tests check_d1ff492bedb4_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十条（节选）　夫妻一方或者双方为华侨申请生育的，或者因所生子女均在国外定居申请再生育的，按照国家和省人口计划生育的有关规定执行，依法享受计划生育相关服务。
按明文援引核对办理
-/
def check_e4b29cf23f13_10 : Rule :=
  ⟨"夫妻一方或者双方为华侨申请生育的，或者因所生子女均在国外定居申请再生育的，", "按照", "国家和省人口计划生育的有关规定", "执行，依法享受计划生育相关服务", .direct⟩
theorem rule_e4b29cf23f13_10 (e : Evidence) :
    review check_e4b29cf23f13_10 e = success check_e4b29cf23f13_10.mode ↔
    e.scope check_e4b29cf23f13_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e4b29cf23f13_10.authority = .yes ∧ e.version check_e4b29cf23f13_10.authority = .yes ∧
    route check_e4b29cf23f13_10 e = .yes ∧ e.performed check_e4b29cf23f13_10.act = .yes ∧
    e.conformity check_e4b29cf23f13_10.authority check_e4b29cf23f13_10.act = .yes :=
  success_iff check_e4b29cf23f13_10 e
example : tests check_e4b29cf23f13_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第十三条（节选）　含有鉴定意见的鉴定档案保管期限按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_8d9affa2c75a_13 : Rule :=
  ⟨"含有鉴定意见的鉴定档案保管期限", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_8d9affa2c75a_13 (e : Evidence) :
    review check_8d9affa2c75a_13 e = success check_8d9affa2c75a_13.mode ↔
    e.scope check_8d9affa2c75a_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8d9affa2c75a_13.authority = .yes ∧ e.version check_8d9affa2c75a_13.authority = .yes ∧
    route check_8d9affa2c75a_13 e = .yes ∧ e.performed check_8d9affa2c75a_13.act = .yes ∧
    e.conformity check_8d9affa2c75a_13.authority check_8d9affa2c75a_13.act = .yes :=
  success_iff check_8d9affa2c75a_13 e
example : tests check_8d9affa2c75a_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第六条（节选）　土地权属证书由省土地行政主管部门根据国家土地行政主管部门的规定统一印制。
按明文援引核对办理
-/
def check_4631bcea6ac5_6 : Rule :=
  ⟨"土地权属证书由省土地行政主管部门", "根据", "国家土地行政主管部门的规定", "统一印制", .direct⟩
theorem rule_4631bcea6ac5_6 (e : Evidence) :
    review check_4631bcea6ac5_6 e = success check_4631bcea6ac5_6.mode ↔
    e.scope check_4631bcea6ac5_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4631bcea6ac5_6.authority = .yes ∧ e.version check_4631bcea6ac5_6.authority = .yes ∧
    route check_4631bcea6ac5_6 e = .yes ∧ e.performed check_4631bcea6ac5_6.act = .yes ∧
    e.conformity check_4631bcea6ac5_6.authority check_4631bcea6ac5_6.act = .yes :=
  success_iff check_4631bcea6ac5_6 e
example : tests check_4631bcea6ac5_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第六十四条（节选）　本省涉外宗教事务，本省与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，香港特别行政区、澳门特别行政区、台湾地区的居民在本省进行宗教活动，按照有关法律、法规和国家有关规定办理。
按明文援引核对办理
-/
def check_eb60720ae008_64 : Rule :=
  ⟨"本省涉外宗教事务，本省与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，香港特别行政区、澳门特别行政区、台湾地区的居民在本省进行宗教活动，", "按照", "有关法律、法规和国家有关规定", "办理", .direct⟩
theorem rule_eb60720ae008_64 (e : Evidence) :
    review check_eb60720ae008_64 e = success check_eb60720ae008_64.mode ↔
    e.scope check_eb60720ae008_64.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eb60720ae008_64.authority = .yes ∧ e.version check_eb60720ae008_64.authority = .yes ∧
    route check_eb60720ae008_64 e = .yes ∧ e.performed check_eb60720ae008_64.act = .yes ∧
    e.conformity check_eb60720ae008_64.authority check_eb60720ae008_64.act = .yes :=
  success_iff check_eb60720ae008_64 e
example : tests check_eb60720ae008_64 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十四条（节选）　常务委员会组成人员对计划、预算执行情况报告和审计工作报告的审议意见的形成、反馈、处理等参照本办法第十二条、第十三条的有关规定执行。
按参照援引核对办理
-/
def check_7398f4c8ec8c_24 : Rule :=
  ⟨"常务委员会组成人员对计划、预算执行情况报告和审计工作报告的审议意见的形成、反馈、处理等", "参照", "本办法第十二条、第十三条的有关规定", "执行", .analogous⟩
theorem rule_7398f4c8ec8c_24 (e : Evidence) :
    review check_7398f4c8ec8c_24 e = success check_7398f4c8ec8c_24.mode ↔
    e.scope check_7398f4c8ec8c_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7398f4c8ec8c_24.authority = .yes ∧ e.version check_7398f4c8ec8c_24.authority = .yes ∧
    route check_7398f4c8ec8c_24 e = .yes ∧ e.performed check_7398f4c8ec8c_24.act = .yes ∧
    e.conformity check_7398f4c8ec8c_24.authority check_7398f4c8ec8c_24.act = .yes :=
  success_iff check_7398f4c8ec8c_24 e
example : tests check_7398f4c8ec8c_24 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十五条（节选）　常务委员会执法检查年度计划的拟订，参照本办法第六条的有关规定执行。
按参照援引核对办理
-/
def check_7398f4c8ec8c_25 : Rule :=
  ⟨"常务委员会执法检查年度计划的拟订，", "参照", "本办法第六条的有关规定", "执行", .analogous⟩
theorem rule_7398f4c8ec8c_25 (e : Evidence) :
    review check_7398f4c8ec8c_25 e = success check_7398f4c8ec8c_25.mode ↔
    e.scope check_7398f4c8ec8c_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7398f4c8ec8c_25.authority = .yes ∧ e.version check_7398f4c8ec8c_25.authority = .yes ∧
    route check_7398f4c8ec8c_25 e = .yes ∧ e.performed check_7398f4c8ec8c_25.act = .yes ∧
    e.conformity check_7398f4c8ec8c_25.authority check_7398f4c8ec8c_25.act = .yes :=
  success_iff check_7398f4c8ec8c_25 e
example : tests check_7398f4c8ec8c_25 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十一条（节选）　常务委员会组成人员对执法检查报告的审议意见的形成、反馈、处理等参照本办法第十二条、第十三条的有关规定执行。
按参照援引核对办理
-/
def check_7398f4c8ec8c_31 : Rule :=
  ⟨"常务委员会组成人员对执法检查报告的审议意见的形成、反馈、处理等", "参照", "本办法第十二条、第十三条的有关规定", "执行", .analogous⟩
theorem rule_7398f4c8ec8c_31 (e : Evidence) :
    review check_7398f4c8ec8c_31 e = success check_7398f4c8ec8c_31.mode ↔
    e.scope check_7398f4c8ec8c_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7398f4c8ec8c_31.authority = .yes ∧ e.version check_7398f4c8ec8c_31.authority = .yes ∧
    route check_7398f4c8ec8c_31 e = .yes ∧ e.performed check_7398f4c8ec8c_31.act = .yes ∧
    e.conformity check_7398f4c8ec8c_31.authority check_7398f4c8ec8c_31.act = .yes :=
  success_iff check_7398f4c8ec8c_31 e
example : tests check_7398f4c8ec8c_31 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十条（节选）　民用资源免予征用的范围，按照国家有关规定执行。
按明文援引核对办理
-/
def check_34a2ba448c9c_40 : Rule :=
  ⟨"民用资源免予征用的范围，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_34a2ba448c9c_40 (e : Evidence) :
    review check_34a2ba448c9c_40 e = success check_34a2ba448c9c_40.mode ↔
    e.scope check_34a2ba448c9c_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_34a2ba448c9c_40.authority = .yes ∧ e.version check_34a2ba448c9c_40.authority = .yes ∧
    route check_34a2ba448c9c_40 e = .yes ∧ e.performed check_34a2ba448c9c_40.act = .yes ∧
    e.conformity check_34a2ba448c9c_40.authority check_34a2ba448c9c_40.act = .yes :=
  success_iff check_34a2ba448c9c_40 e
example : tests check_34a2ba448c9c_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十条（节选）　非国有及其控股企业事业单位的归侨、侨眷职工申请离职出境定居或者退休、退职的归侨、侨眷职工出境定居的，其离职金、退休金、退职金的发放事项，可以参照本条第一款、第二款的规定办理。
按参照援引核对办理
-/
def check_51376753f2ce_30 : Rule :=
  ⟨"非国有及其控股企业事业单位的归侨、侨眷职工申请离职出境定居或者退休、退职的归侨、侨眷职工出境定居的，其离职金、退休金、退职金的发放事项，可以", "参照", "本条第一款、第二款的规定", "办理", .analogous⟩
theorem rule_51376753f2ce_30 (e : Evidence) :
    review check_51376753f2ce_30 e = success check_51376753f2ce_30.mode ↔
    e.scope check_51376753f2ce_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_51376753f2ce_30.authority = .yes ∧ e.version check_51376753f2ce_30.authority = .yes ∧
    route check_51376753f2ce_30 e = .yes ∧ e.performed check_51376753f2ce_30.act = .yes ∧
    e.conformity check_51376753f2ce_30.authority check_51376753f2ce_30.act = .yes :=
  success_iff check_51376753f2ce_30 e
example : tests check_51376753f2ce_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十三条（节选）　出境在1年以上的，参照本办法第八条的规定执行，其出境前的工龄和入境后的工龄合并计算连续工龄。
按参照援引核对办理
-/
def check_51376753f2ce_33 : Rule :=
  ⟨"出境在1年以上的，", "参照", "本办法第八条的规定", "执行，其出境前的工龄和入境后的工龄合并计算连续工龄", .analogous⟩
theorem rule_51376753f2ce_33 (e : Evidence) :
    review check_51376753f2ce_33 e = success check_51376753f2ce_33.mode ↔
    e.scope check_51376753f2ce_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_51376753f2ce_33.authority = .yes ∧ e.version check_51376753f2ce_33.authority = .yes ∧
    route check_51376753f2ce_33 e = .yes ∧ e.performed check_51376753f2ce_33.act = .yes ∧
    e.conformity check_51376753f2ce_33.authority check_51376753f2ce_33.act = .yes :=
  success_iff check_51376753f2ce_33 e
example : tests check_51376753f2ce_33 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十五条（节选）　国家所有的水工程的管理和保护范围，按照国家有关的法律法规和规章的规定确定。
按明文援引核对办理
-/
def check_516d8b90dda1_25 : Rule :=
  ⟨"国家所有的水工程的管理和保护范围，", "按照", "国家有关的法律法规和规章的规定", "确定", .direct⟩
theorem rule_516d8b90dda1_25 (e : Evidence) :
    review check_516d8b90dda1_25 e = success check_516d8b90dda1_25.mode ↔
    e.scope check_516d8b90dda1_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_516d8b90dda1_25.authority = .yes ∧ e.version check_516d8b90dda1_25.authority = .yes ∧
    route check_516d8b90dda1_25 e = .yes ∧ e.performed check_516d8b90dda1_25.act = .yes ∧
    e.conformity check_516d8b90dda1_25.authority check_516d8b90dda1_25.act = .yes :=
  success_iff check_516d8b90dda1_25 e
example : tests check_516d8b90dda1_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十条（节选）　对直接从地下或者江河、湖泊及水工程拦蓄江河、湖泊的水域内取用水资源的单位和个人，应当按照国家取水许可制度和水资源有偿使用制度的规定，向水行政主管部门申领取水许可证，并缴纳水资源税，取得取水权。
按明文援引核对办理
-/
def check_516d8b90dda1_30 : Rule :=
  ⟨"对直接从地下或者江河、湖泊及水工程拦蓄江河、湖泊的水域内取用水资源的单位和个人，应当", "按照", "国家取水许可制度和水资源有偿使用制度的规定", "向水行政主管部门申领取水许可证，并缴纳水资源税，取得取水权", .direct⟩
theorem rule_516d8b90dda1_30 (e : Evidence) :
    review check_516d8b90dda1_30 e = success check_516d8b90dda1_30.mode ↔
    e.scope check_516d8b90dda1_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_516d8b90dda1_30.authority = .yes ∧ e.version check_516d8b90dda1_30.authority = .yes ∧
    route check_516d8b90dda1_30 e = .yes ∧ e.performed check_516d8b90dda1_30.act = .yes ∧
    e.conformity check_516d8b90dda1_30.authority check_516d8b90dda1_30.act = .yes :=
  success_iff check_516d8b90dda1_30 e
example : tests check_516d8b90dda1_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十一条（节选）　省无线电管理机构依法实施国家无线电管理机构确定范围内的无线电频率使用许可，许可的条件、期限等按照国家有关规定执行。
按明文援引核对办理
-/
def check_f4f7a9a06d81_11 : Rule :=
  ⟨"省无线电管理机构依法实施国家无线电管理机构确定范围内的无线电频率使用许可，许可的条件、期限等", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_f4f7a9a06d81_11 (e : Evidence) :
    review check_f4f7a9a06d81_11 e = success check_f4f7a9a06d81_11.mode ↔
    e.scope check_f4f7a9a06d81_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f4f7a9a06d81_11.authority = .yes ∧ e.version check_f4f7a9a06d81_11.authority = .yes ∧
    route check_f4f7a9a06d81_11 e = .yes ∧ e.performed check_f4f7a9a06d81_11.act = .yes ∧
    e.conformity check_f4f7a9a06d81_11.authority check_f4f7a9a06d81_11.act = .yes :=
  success_iff check_f4f7a9a06d81_11 e
example : tests check_f4f7a9a06d81_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十二条（节选）　业余无线电台的设置、使用按照国家有关规定执行。
按明文援引核对办理
-/
def check_f4f7a9a06d81_22 : Rule :=
  ⟨"业余无线电台的设置、使用", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_f4f7a9a06d81_22 (e : Evidence) :
    review check_f4f7a9a06d81_22 e = success check_f4f7a9a06d81_22.mode ↔
    e.scope check_f4f7a9a06d81_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f4f7a9a06d81_22.authority = .yes ∧ e.version check_f4f7a9a06d81_22.authority = .yes ∧
    route check_f4f7a9a06d81_22 e = .yes ∧ e.performed check_f4f7a9a06d81_22.act = .yes ∧
    e.conformity check_f4f7a9a06d81_22.authority check_f4f7a9a06d81_22.act = .yes :=
  success_iff check_f4f7a9a06d81_22 e
example : tests check_f4f7a9a06d81_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十九条（节选）　适龄公民，除老、弱、病、残者外，应按照国家规定履行植树义务。
按明文援引核对办理
-/
def check_f689939c800a_19 : Rule :=
  ⟨"适龄公民，除老、弱、病、残者外，应", "按照", "国家规定", "履行植树义务", .direct⟩
theorem rule_f689939c800a_19 (e : Evidence) :
    review check_f689939c800a_19 e = success check_f689939c800a_19.mode ↔
    e.scope check_f689939c800a_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f689939c800a_19.authority = .yes ∧ e.version check_f689939c800a_19.authority = .yes ∧
    route check_f689939c800a_19 e = .yes ∧ e.performed check_f689939c800a_19.act = .yes ∧
    e.conformity check_f689939c800a_19.authority check_f689939c800a_19.act = .yes :=
  success_iff check_f689939c800a_19 e
example : tests check_f689939c800a_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第十二条（节选）　在民用机场净空保护区域外，可能影响飞行安全的高大建筑物或者其他设施，其所有权人应当在民用机场管理机构的指导下按照国家有关规定设置飞行障碍灯和标志，并保持正常显示状态。
按明文援引核对办理
-/
def check_d4fdb04e05a8_12 : Rule :=
  ⟨"在民用机场净空保护区域外，可能影响飞行安全的高大建筑物或者其他设施，其所有权人应当在民用机场管理机构的指导下", "按照", "国家有关规定", "设置飞行障碍灯和标志，并保持正常显示状态", .direct⟩
theorem rule_d4fdb04e05a8_12 (e : Evidence) :
    review check_d4fdb04e05a8_12 e = success check_d4fdb04e05a8_12.mode ↔
    e.scope check_d4fdb04e05a8_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d4fdb04e05a8_12.authority = .yes ∧ e.version check_d4fdb04e05a8_12.authority = .yes ∧
    route check_d4fdb04e05a8_12 e = .yes ∧ e.performed check_d4fdb04e05a8_12.act = .yes ∧
    e.conformity check_d4fdb04e05a8_12.authority check_d4fdb04e05a8_12.act = .yes :=
  success_iff check_d4fdb04e05a8_12 e
example : tests check_d4fdb04e05a8_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十八条（节选）　流动人口应当遵守法律、法规，遵守居住地社会秩序、社区居民自治章程和居民公约，按照规定申报居住登记、申领居住证。
按明文援引核对办理
-/
def check_176346ce7c47_18 : Rule :=
  ⟨"流动人口应当遵守法律、法规，遵守居住地社会秩序、社区居民自治章程和居民公约，", "按照", "规定", "申报居住登记、申领居住证", .direct⟩
theorem rule_176346ce7c47_18 (e : Evidence) :
    review check_176346ce7c47_18 e = success check_176346ce7c47_18.mode ↔
    e.scope check_176346ce7c47_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_176346ce7c47_18.authority = .yes ∧ e.version check_176346ce7c47_18.authority = .yes ∧
    route check_176346ce7c47_18 e = .yes ∧ e.performed check_176346ce7c47_18.act = .yes ∧
    e.conformity check_176346ce7c47_18.authority check_176346ce7c47_18.act = .yes :=
  success_iff check_176346ce7c47_18 e
example : tests check_176346ce7c47_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第六条（节选）　已建矿山企业开办新项目的，依照前款规定办理。
按明文援引核对办理
-/
def check_5816917c217b_6 : Rule :=
  ⟨"已建矿山企业开办新项目的，", "依照", "前款规定", "办理", .direct⟩
theorem rule_5816917c217b_6 (e : Evidence) :
    review check_5816917c217b_6 e = success check_5816917c217b_6.mode ↔
    e.scope check_5816917c217b_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5816917c217b_6.authority = .yes ∧ e.version check_5816917c217b_6.authority = .yes ∧
    route check_5816917c217b_6 e = .yes ∧ e.performed check_5816917c217b_6.act = .yes ∧
    e.conformity check_5816917c217b_6.authority check_5816917c217b_6.act = .yes :=
  success_iff check_5816917c217b_6 e
example : tests check_5816917c217b_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第三十条（节选）　支持新型研究开发机构发展，引导新型研究开发机构开展科学研究、技术开发、研发服务和科技成果转化活动，按照规定采取建设运行奖补、绩效评价补助等方式给予支持。
按明文援引核对办理
-/
def check_b5e8166d7f08_30 : Rule :=
  ⟨"支持新型研究开发机构发展，引导新型研究开发机构开展科学研究、技术开发、研发服务和科技成果转化活动，", "按照", "规定", "采取建设运行奖补、绩效评价补助等方式给予支持", .direct⟩
theorem rule_b5e8166d7f08_30 (e : Evidence) :
    review check_b5e8166d7f08_30 e = success check_b5e8166d7f08_30.mode ↔
    e.scope check_b5e8166d7f08_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b5e8166d7f08_30.authority = .yes ∧ e.version check_b5e8166d7f08_30.authority = .yes ∧
    route check_b5e8166d7f08_30 e = .yes ∧ e.performed check_b5e8166d7f08_30.act = .yes ∧
    e.conformity check_b5e8166d7f08_30.authority check_b5e8166d7f08_30.act = .yes :=
  success_iff check_b5e8166d7f08_30 e
example : tests check_b5e8166d7f08_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
