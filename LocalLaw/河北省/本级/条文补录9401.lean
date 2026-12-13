import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817486e57dc
原文节选
第五条（节选）　常委会组成人员参加的常委会执法检查和视察活动，由常委会有关工作机构依照《中华人民共和国各级人民代表大会常务委员会监督法》和有关执法检查工作程序的规定组织实施。
按明文援引核对办理
-/
def check_375e6b6ffb18_5 : Rule :=
  ⟨"常委会组成人员参加的常委会执法检查和视察活动，由常委会有关工作机构", "依照", "《中华人民共和国各级人民代表大会常务委员会监督法》和有关执法检查工作程序的规定", "组织实施", .direct⟩
theorem rule_375e6b6ffb18_5 (e : Evidence) :
    review check_375e6b6ffb18_5 e = success check_375e6b6ffb18_5.mode ↔
    e.scope check_375e6b6ffb18_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_375e6b6ffb18_5.authority = .yes ∧ e.version check_375e6b6ffb18_5.authority = .yes ∧
    route check_375e6b6ffb18_5 e = .yes ∧ e.performed check_375e6b6ffb18_5.act = .yes ∧
    e.conformity check_375e6b6ffb18_5.authority check_375e6b6ffb18_5.act = .yes :=
  success_iff check_375e6b6ffb18_5 e
example : tests check_375e6b6ffb18_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十条（节选）　调查委员会的产生和工作程序，依照有关法律的规定进行。
按明文援引核对办理
-/
def check_f3694bfb8133_30 : Rule :=
  ⟨"调查委员会的产生和工作程序，", "依照", "有关法律的规定", "进行", .direct⟩
theorem rule_f3694bfb8133_30 (e : Evidence) :
    review check_f3694bfb8133_30 e = success check_f3694bfb8133_30.mode ↔
    e.scope check_f3694bfb8133_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f3694bfb8133_30.authority = .yes ∧ e.version check_f3694bfb8133_30.authority = .yes ∧
    route check_f3694bfb8133_30 e = .yes ∧ e.performed check_f3694bfb8133_30.act = .yes ∧
    e.conformity check_f3694bfb8133_30.authority check_f3694bfb8133_30.act = .yes :=
  success_iff check_f3694bfb8133_30 e
example : tests check_f3694bfb8133_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第四十一条（节选）　对任免案的表决，按照《河北省人民代表大会常务委员会人事任免办法》的规定进行。
按明文援引核对办理
-/
def check_f3694bfb8133_41 : Rule :=
  ⟨"对任免案的表决，", "按照", "《河北省人民代表大会常务委员会人事任免办法》的规定", "进行", .direct⟩
theorem rule_f3694bfb8133_41 (e : Evidence) :
    review check_f3694bfb8133_41 e = success check_f3694bfb8133_41.mode ↔
    e.scope check_f3694bfb8133_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f3694bfb8133_41.authority = .yes ∧ e.version check_f3694bfb8133_41.authority = .yes ∧
    route check_f3694bfb8133_41 e = .yes ∧ e.performed check_f3694bfb8133_41.act = .yes ∧
    e.conformity check_f3694bfb8133_41.authority check_f3694bfb8133_41.act = .yes :=
  success_iff check_f3694bfb8133_41 e
example : tests check_f3694bfb8133_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十三条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_e331197abdc3_43 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_e331197abdc3_43 (e : Evidence) :
    review check_e331197abdc3_43 e = success check_e331197abdc3_43.mode ↔
    e.scope check_e331197abdc3_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e331197abdc3_43.authority = .yes ∧ e.version check_e331197abdc3_43.authority = .yes ∧
    route check_e331197abdc3_43 e = .yes ∧ e.performed check_e331197abdc3_43.act = .yes ∧
    e.conformity check_e331197abdc3_43.authority check_e331197abdc3_43.act = .yes :=
  success_iff check_e331197abdc3_43 e
example : tests check_e331197abdc3_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第五十三条（节选）　集团企业依照本条例规定实行民主管理，建立集团职工代表大会等制度。
按明文援引核对办理
-/
def check_0137303619b7_53 : Rule :=
  ⟨"集团企业", "依照", "本条例规定", "实行民主管理，建立集团职工代表大会等制度", .direct⟩
theorem rule_0137303619b7_53 (e : Evidence) :
    review check_0137303619b7_53 e = success check_0137303619b7_53.mode ↔
    e.scope check_0137303619b7_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0137303619b7_53.authority = .yes ∧ e.version check_0137303619b7_53.authority = .yes ∧
    route check_0137303619b7_53 e = .yes ∧ e.performed check_0137303619b7_53.act = .yes ∧
    e.conformity check_0137303619b7_53.authority check_0137303619b7_53.act = .yes :=
  success_iff check_0137303619b7_53 e
example : tests check_0137303619b7_53 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第五十四条（节选）　本省行政区域内的教育、卫生、科研以及其他从事公益服务、生产经营类的事业单位、民办非企业单位和其他经济组织参照本条例规定实行民主管理，建立职工代表大会等制度。
按参照援引核对办理
-/
def check_0137303619b7_54 : Rule :=
  ⟨"本省行政区域内的教育、卫生、科研以及其他从事公益服务、生产经营类的事业单位、民办非企业单位和其他经济组织", "参照", "本条例规定", "实行民主管理，建立职工代表大会等制度", .analogous⟩
theorem rule_0137303619b7_54 (e : Evidence) :
    review check_0137303619b7_54 e = success check_0137303619b7_54.mode ↔
    e.scope check_0137303619b7_54.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0137303619b7_54.authority = .yes ∧ e.version check_0137303619b7_54.authority = .yes ∧
    route check_0137303619b7_54 e = .yes ∧ e.performed check_0137303619b7_54.act = .yes ∧
    e.conformity check_0137303619b7_54.authority check_0137303619b7_54.act = .yes :=
  success_iff check_0137303619b7_54 e
example : tests check_0137303619b7_54 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第五十条（节选）　在发生或者可能发生个人信息泄露、毁损、丢失的情况时，应当立即采取补救措施，按照规定及时告知用户并向有关主管部门报告。
按明文援引核对办理
-/
def check_c9b994ca9f88_50 : Rule :=
  ⟨"在发生或者可能发生个人信息泄露、毁损、丢失的情况时，应当立即采取补救措施，", "按照", "规定", "及时告知用户并向有关主管部门报告", .direct⟩
theorem rule_c9b994ca9f88_50 (e : Evidence) :
    review check_c9b994ca9f88_50 e = success check_c9b994ca9f88_50.mode ↔
    e.scope check_c9b994ca9f88_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c9b994ca9f88_50.authority = .yes ∧ e.version check_c9b994ca9f88_50.authority = .yes ∧
    route check_c9b994ca9f88_50 e = .yes ∧ e.performed check_c9b994ca9f88_50.act = .yes ∧
    e.conformity check_c9b994ca9f88_50.authority check_c9b994ca9f88_50.act = .yes :=
  success_iff check_c9b994ca9f88_50 e
example : tests check_c9b994ca9f88_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十三条（节选）　农村土地承包仲裁委员会及仲裁庭人员组成、仲裁案件的申请、受理、开庭、裁决、执行等依照《中华人民共和国农村土地承包经营纠纷调解仲裁法》的规定执行。
按明文援引核对办理
-/
def check_178af47c225c_43 : Rule :=
  ⟨"农村土地承包仲裁委员会及仲裁庭人员组成、仲裁案件的申请、受理、开庭、裁决、执行等", "依照", "《中华人民共和国农村土地承包经营纠纷调解仲裁法》的规定", "执行", .direct⟩
theorem rule_178af47c225c_43 (e : Evidence) :
    review check_178af47c225c_43 e = success check_178af47c225c_43.mode ↔
    e.scope check_178af47c225c_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_178af47c225c_43.authority = .yes ∧ e.version check_178af47c225c_43.authority = .yes ∧
    route check_178af47c225c_43 e = .yes ∧ e.performed check_178af47c225c_43.act = .yes ∧
    e.conformity check_178af47c225c_43.authority check_178af47c225c_43.act = .yes :=
  success_iff check_178af47c225c_43 e
example : tests check_178af47c225c_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十六条（节选）　水量调度年度内需要转让年度水量调度计划分配水量的，由相关设区的市人民政府按照省人民政府水行政主管部门水权交易管理规定执行。
按明文援引核对办理
-/
def check_2d3df403292f_26 : Rule :=
  ⟨"水量调度年度内需要转让年度水量调度计划分配水量的，由相关设区的市人民政府", "按照", "省人民政府水行政主管部门水权交易管理规定", "执行", .direct⟩
theorem rule_2d3df403292f_26 (e : Evidence) :
    review check_2d3df403292f_26 e = success check_2d3df403292f_26.mode ↔
    e.scope check_2d3df403292f_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2d3df403292f_26.authority = .yes ∧ e.version check_2d3df403292f_26.authority = .yes ∧
    route check_2d3df403292f_26 e = .yes ∧ e.performed check_2d3df403292f_26.act = .yes ∧
    e.conformity check_2d3df403292f_26.authority check_2d3df403292f_26.act = .yes :=
  success_iff check_2d3df403292f_26 e
example : tests check_2d3df403292f_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十二条（节选）　选举结束后，由本级选举委员会根据选举法和本细则的规定确定选举结果是否有效，并予以宣布。
按明文援引核对办理
-/
def check_8cc259167bfe_42 : Rule :=
  ⟨"选举结束后，由本级选举委员会", "根据", "选举法和本细则的规定", "确定选举结果是否有效，并予以宣布", .direct⟩
theorem rule_8cc259167bfe_42 (e : Evidence) :
    review check_8cc259167bfe_42 e = success check_8cc259167bfe_42.mode ↔
    e.scope check_8cc259167bfe_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8cc259167bfe_42.authority = .yes ∧ e.version check_8cc259167bfe_42.authority = .yes ∧
    route check_8cc259167bfe_42 e = .yes ∧ e.performed check_8cc259167bfe_42.act = .yes ∧
    e.conformity check_8cc259167bfe_42.authority check_8cc259167bfe_42.act = .yes :=
  success_iff check_8cc259167bfe_42 e
example : tests check_8cc259167bfe_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第四十五条（节选）　省和设区的市人民政府及其有关部门安排财政性资金支持循环经济的科技攻关、应用示范、产业化发展和创新平台建设，以及引进循环经济重大技术、装备等项目，按照《中华人民共和国循环经济促进法》第四十三条的规定执行。
按明文援引核对办理
-/
def check_7403c2f65118_45 : Rule :=
  ⟨"省和设区的市人民政府及其有关部门安排财政性资金支持循环经济的科技攻关、应用示范、产业化发展和创新平台建设，以及引进循环经济重大技术、装备等项目，", "按照", "《中华人民共和国循环经济促进法》第四十三条的规定", "执行", .direct⟩
theorem rule_7403c2f65118_45 (e : Evidence) :
    review check_7403c2f65118_45 e = success check_7403c2f65118_45.mode ↔
    e.scope check_7403c2f65118_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7403c2f65118_45.authority = .yes ∧ e.version check_7403c2f65118_45.authority = .yes ∧
    route check_7403c2f65118_45 e = .yes ∧ e.performed check_7403c2f65118_45.act = .yes ∧
    e.conformity check_7403c2f65118_45.authority check_7403c2f65118_45.act = .yes :=
  success_iff check_7403c2f65118_45 e
example : tests check_7403c2f65118_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第四十四条（节选）　乡、民族乡、镇的人民代表大会和县级人民代表大会常务委员会在街道设立的工作机构可以参照本条例的有关规定开展备案审查工作。
按参照援引核对办理
-/
def check_947ea75fd192_44 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会和县级人民代表大会常务委员会在街道设立的工作机构可以", "参照", "本条例的有关规定", "开展备案审查工作", .analogous⟩
theorem rule_947ea75fd192_44 (e : Evidence) :
    review check_947ea75fd192_44 e = success check_947ea75fd192_44.mode ↔
    e.scope check_947ea75fd192_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_947ea75fd192_44.authority = .yes ∧ e.version check_947ea75fd192_44.authority = .yes ∧
    route check_947ea75fd192_44 e = .yes ∧ e.performed check_947ea75fd192_44.act = .yes ∧
    e.conformity check_947ea75fd192_44.authority check_947ea75fd192_44.act = .yes :=
  success_iff check_947ea75fd192_44 e
example : tests check_947ea75fd192_44 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第八十四条（节选）　地方政府规章的备案审查程序，按照《河北省各级人民代表大会常务委员会规范性文件备案审查条例》的有关规定执行。
按明文援引核对办理
-/
def check_acb76ce5812d_84 : Rule :=
  ⟨"地方政府规章的备案审查程序，", "按照", "《河北省各级人民代表大会常务委员会规范性文件备案审查条例》的有关规定", "执行", .direct⟩
theorem rule_acb76ce5812d_84 (e : Evidence) :
    review check_acb76ce5812d_84 e = success check_acb76ce5812d_84.mode ↔
    e.scope check_acb76ce5812d_84.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_acb76ce5812d_84.authority = .yes ∧ e.version check_acb76ce5812d_84.authority = .yes ∧
    route check_acb76ce5812d_84 e = .yes ∧ e.performed check_acb76ce5812d_84.act = .yes ∧
    e.conformity check_acb76ce5812d_84.authority check_acb76ce5812d_84.act = .yes :=
  success_iff check_acb76ce5812d_84 e
example : tests check_acb76ce5812d_84 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第九十四条（节选）　地方政府规章的制定、修改和废止，依照《中华人民共和国立法法》和国务院的有关规定执行。
按明文援引核对办理
-/
def check_acb76ce5812d_94 : Rule :=
  ⟨"地方政府规章的制定、修改和废止，", "依照", "《中华人民共和国立法法》和国务院的有关规定", "执行", .direct⟩
theorem rule_acb76ce5812d_94 (e : Evidence) :
    review check_acb76ce5812d_94 e = success check_acb76ce5812d_94.mode ↔
    e.scope check_acb76ce5812d_94.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_acb76ce5812d_94.authority = .yes ∧ e.version check_acb76ce5812d_94.authority = .yes ∧
    route check_acb76ce5812d_94 e = .yes ∧ e.performed check_acb76ce5812d_94.act = .yes ∧
    e.conformity check_acb76ce5812d_94.authority check_acb76ce5812d_94.act = .yes :=
  success_iff check_acb76ce5812d_94 e
example : tests check_acb76ce5812d_94 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第八十六条（节选）　未设行政建制的农场、林场、牧场场部及其居民点的规划和管理，应当参照本条例有关镇、乡、村庄规划管理的规定执行。
按参照援引核对办理
-/
def check_0713ee63705a_86 : Rule :=
  ⟨"未设行政建制的农场、林场、牧场场部及其居民点的规划和管理，应当", "参照", "本条例有关镇、乡、村庄规划管理的规定", "执行", .analogous⟩
theorem rule_0713ee63705a_86 (e : Evidence) :
    review check_0713ee63705a_86 e = success check_0713ee63705a_86.mode ↔
    e.scope check_0713ee63705a_86.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0713ee63705a_86.authority = .yes ∧ e.version check_0713ee63705a_86.authority = .yes ∧
    route check_0713ee63705a_86 e = .yes ∧ e.performed check_0713ee63705a_86.act = .yes ∧
    e.conformity check_0713ee63705a_86.authority check_0713ee63705a_86.act = .yes :=
  success_iff check_0713ee63705a_86 e
example : tests check_0713ee63705a_86 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十四条（节选）　出版公开发行的宗教出版物，按照国家出版管理的规定办理。
按明文援引核对办理
-/
def check_111af4b3a8ea_44 : Rule :=
  ⟨"出版公开发行的宗教出版物，", "按照", "国家出版管理的规定", "办理", .direct⟩
theorem rule_111af4b3a8ea_44 (e : Evidence) :
    review check_111af4b3a8ea_44 e = success check_111af4b3a8ea_44.mode ↔
    e.scope check_111af4b3a8ea_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_111af4b3a8ea_44.authority = .yes ∧ e.version check_111af4b3a8ea_44.authority = .yes ∧
    route check_111af4b3a8ea_44 e = .yes ∧ e.performed check_111af4b3a8ea_44.act = .yes ∧
    e.conformity check_111af4b3a8ea_44.authority check_111af4b3a8ea_44.act = .yes :=
  success_iff check_111af4b3a8ea_44 e
example : tests check_111af4b3a8ea_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四条（节选）　常务委员会依据宪法、有关法律和本办法的规定对本级人民政府、人民法院、人民检察院的工作实施监督。
按明文援引核对办理
-/
def check_8d5e0ad5b425_4 : Rule :=
  ⟨"常务委员会", "依据", "宪法、有关法律和本办法的规定", "对本级人民政府、人民法院、人民检察院的工作实施监督", .direct⟩
theorem rule_8d5e0ad5b425_4 (e : Evidence) :
    review check_8d5e0ad5b425_4 e = success check_8d5e0ad5b425_4.mode ↔
    e.scope check_8d5e0ad5b425_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8d5e0ad5b425_4.authority = .yes ∧ e.version check_8d5e0ad5b425_4.authority = .yes ∧
    route check_8d5e0ad5b425_4 e = .yes ∧ e.performed check_8d5e0ad5b425_4.act = .yes ∧
    e.conformity check_8d5e0ad5b425_4.authority check_8d5e0ad5b425_4.act = .yes :=
  success_iff check_8d5e0ad5b425_4 e
example : tests check_8d5e0ad5b425_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十七条（节选）　常务委员会对需要报送备案的决议、决定和命令的审查内容、程序和具体要求，参照《河北省各级人民代表大会常务委员会规范性文件备案审查条例》有关规定执行。
按参照援引核对办理
-/
def check_8d5e0ad5b425_47 : Rule :=
  ⟨"常务委员会对需要报送备案的决议、决定和命令的审查内容、程序和具体要求，", "参照", "《河北省各级人民代表大会常务委员会规范性文件备案审查条例》有关规定", "执行", .analogous⟩
theorem rule_8d5e0ad5b425_47 (e : Evidence) :
    review check_8d5e0ad5b425_47 e = success check_8d5e0ad5b425_47.mode ↔
    e.scope check_8d5e0ad5b425_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8d5e0ad5b425_47.authority = .yes ∧ e.version check_8d5e0ad5b425_47.authority = .yes ∧
    route check_8d5e0ad5b425_47 e = .yes ∧ e.performed check_8d5e0ad5b425_47.act = .yes ∧
    e.conformity check_8d5e0ad5b425_47.authority check_8d5e0ad5b425_47.act = .yes :=
  success_iff check_8d5e0ad5b425_47 e
example : tests check_8d5e0ad5b425_47 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三条（节选）　工会依照法律规定通过职工代表大会、厂务公开以及职工董事和职工监事制度等形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督。
按明文援引核对办理
-/
def check_a3679e52960b_3 : Rule :=
  ⟨"工会", "依照", "法律规定", "通过职工代表大会、厂务公开以及职工董事和职工监事制度等形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督", .direct⟩
theorem rule_a3679e52960b_3 (e : Evidence) :
    review check_a3679e52960b_3 e = success check_a3679e52960b_3.mode ↔
    e.scope check_a3679e52960b_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a3679e52960b_3.authority = .yes ∧ e.version check_a3679e52960b_3.authority = .yes ∧
    route check_a3679e52960b_3 e = .yes ∧ e.performed check_a3679e52960b_3.act = .yes ∧
    e.conformity check_a3679e52960b_3.authority check_a3679e52960b_3.act = .yes :=
  success_iff check_a3679e52960b_3 e
example : tests check_a3679e52960b_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第十九条（节选）　协商后，用人单位可以在劳动法限定的延长工作时数内决定延长工作时间，并按照有关规定及时支付劳动报酬。
按明文援引核对办理
-/
def check_a3679e52960b_19 : Rule :=
  ⟨"协商后，用人单位可以在劳动法限定的延长工作时数内决定延长工作时间，并", "按照", "有关规定", "及时支付劳动报酬", .direct⟩
theorem rule_a3679e52960b_19 (e : Evidence) :
    review check_a3679e52960b_19 e = success check_a3679e52960b_19.mode ↔
    e.scope check_a3679e52960b_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a3679e52960b_19.authority = .yes ∧ e.version check_a3679e52960b_19.authority = .yes ∧
    route check_a3679e52960b_19 e = .yes ∧ e.performed check_a3679e52960b_19.act = .yes ∧
    e.conformity check_a3679e52960b_19.authority check_a3679e52960b_19.act = .yes :=
  success_iff check_a3679e52960b_19 e
example : tests check_a3679e52960b_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十二条（节选）　县级以上各级工会所属事业单位在编人员的基本养老保险、职业年金单位缴费部分，由同级财政按照有关规定列入预算。
按明文援引核对办理
-/
def check_a3679e52960b_42 : Rule :=
  ⟨"县级以上各级工会所属事业单位在编人员的基本养老保险、职业年金单位缴费部分，由同级财政", "按照", "有关规定", "列入预算", .direct⟩
theorem rule_a3679e52960b_42 (e : Evidence) :
    review check_a3679e52960b_42 e = success check_a3679e52960b_42.mode ↔
    e.scope check_a3679e52960b_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a3679e52960b_42.authority = .yes ∧ e.version check_a3679e52960b_42.authority = .yes ∧
    route check_a3679e52960b_42 e = .yes ∧ e.performed check_a3679e52960b_42.act = .yes ∧
    e.conformity check_a3679e52960b_42.authority check_a3679e52960b_42.act = .yes :=
  success_iff check_a3679e52960b_42 e
example : tests check_a3679e52960b_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第七条（节选）　招标人是依据本办法规定提出招标项目、进行招标的法人或者其他组织。
按明文援引核对办理
-/
def check_8362e02d1fea_7 : Rule :=
  ⟨"招标人是", "依据", "本办法规定", "提出招标项目、进行招标的法人或者其他组织", .direct⟩
theorem rule_8362e02d1fea_7 (e : Evidence) :
    review check_8362e02d1fea_7 e = success check_8362e02d1fea_7.mode ↔
    e.scope check_8362e02d1fea_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8362e02d1fea_7.authority = .yes ∧ e.version check_8362e02d1fea_7.authority = .yes ∧
    route check_8362e02d1fea_7 e = .yes ∧ e.performed check_8362e02d1fea_7.act = .yes ∧
    e.conformity check_8362e02d1fea_7.authority check_8362e02d1fea_7.act = .yes :=
  success_iff check_8362e02d1fea_7 e
example : tests check_8362e02d1fea_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十九条（节选）　在河道、水库大坝管理范围内建设桥梁、码头和其他拦水、跨水、临水建筑物、构筑物，铺设管道、缆线，应当符合国家规定的防洪标准和其他有关的技术要求，工程建设方案应当依照防洪法的规定报经有关水行政主管部门审查同意。
按明文援引核对办理
-/
def check_68cbbe0d7045_29 : Rule :=
  ⟨"在河道、水库大坝管理范围内建设桥梁、码头和其他拦水、跨水、临水建筑物、构筑物，铺设管道、缆线，应当符合国家规定的防洪标准和其他有关的技术要求，工程建设方案应当", "依照", "防洪法的规定", "报经有关水行政主管部门审查同意", .direct⟩
theorem rule_68cbbe0d7045_29 (e : Evidence) :
    review check_68cbbe0d7045_29 e = success check_68cbbe0d7045_29.mode ↔
    e.scope check_68cbbe0d7045_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_68cbbe0d7045_29.authority = .yes ∧ e.version check_68cbbe0d7045_29.authority = .yes ∧
    route check_68cbbe0d7045_29 e = .yes ∧ e.performed check_68cbbe0d7045_29.act = .yes ∧
    e.conformity check_68cbbe0d7045_29.authority check_68cbbe0d7045_29.act = .yes :=
  success_iff check_68cbbe0d7045_29 e
example : tests check_68cbbe0d7045_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十五条（节选）　在民族学校工作的民办教师，按照有关规定，经考试合格的优先转为国办教师。
按明文援引核对办理
-/
def check_3a2385d78f22_25 : Rule :=
  ⟨"在民族学校工作的民办教师，", "按照", "有关规定", "经考试合格的优先转为国办教师", .direct⟩
theorem rule_3a2385d78f22_25 (e : Evidence) :
    review check_3a2385d78f22_25 e = success check_3a2385d78f22_25.mode ↔
    e.scope check_3a2385d78f22_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3a2385d78f22_25.authority = .yes ∧ e.version check_3a2385d78f22_25.authority = .yes ∧
    route check_3a2385d78f22_25 e = .yes ∧ e.performed check_3a2385d78f22_25.act = .yes ∧
    e.conformity check_3a2385d78f22_25.authority check_3a2385d78f22_25.act = .yes :=
  success_iff check_3a2385d78f22_25 e
example : tests check_3a2385d78f22_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十一条（节选）　散居少数民族依照《河北省人口与计划生育条例》的规定实行计划生育，提倡优生、优育、优教，提高人口素质。
按明文援引核对办理
-/
def check_3a2385d78f22_31 : Rule :=
  ⟨"散居少数民族", "依照", "《河北省人口与计划生育条例》的规定", "实行计划生育，提倡优生、优育、优教，提高人口素质", .direct⟩
theorem rule_3a2385d78f22_31 (e : Evidence) :
    review check_3a2385d78f22_31 e = success check_3a2385d78f22_31.mode ↔
    e.scope check_3a2385d78f22_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3a2385d78f22_31.authority = .yes ∧ e.version check_3a2385d78f22_31.authority = .yes ∧
    route check_3a2385d78f22_31 e = .yes ∧ e.performed check_3a2385d78f22_31.act = .yes ∧
    e.conformity check_3a2385d78f22_31.authority check_3a2385d78f22_31.act = .yes :=
  success_iff check_3a2385d78f22_31 e
example : tests check_3a2385d78f22_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十条（节选）　鼓励和支持公民见义勇为，按照有关规定对见义勇为人员予以表彰、奖励和保障。
按明文援引核对办理
-/
def check_011995cd4a72_20 : Rule :=
  ⟨"鼓励和支持公民见义勇为，", "按照", "有关规定", "对见义勇为人员予以表彰、奖励和保障", .direct⟩
theorem rule_011995cd4a72_20 (e : Evidence) :
    review check_011995cd4a72_20 e = success check_011995cd4a72_20.mode ↔
    e.scope check_011995cd4a72_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_011995cd4a72_20.authority = .yes ∧ e.version check_011995cd4a72_20.authority = .yes ∧
    route check_011995cd4a72_20 e = .yes ∧ e.performed check_011995cd4a72_20.act = .yes ∧
    e.conformity check_011995cd4a72_20.authority check_011995cd4a72_20.act = .yes :=
  success_iff check_011995cd4a72_20 e
example : tests check_011995cd4a72_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十五条（节选）　兴建村镇公共设施、公益事业占用耕地的，严格遵守国家有关法律、法规的规定，经乡级人民政府审核、县级人民政府建设行政主管部门审查同意并出具选址意见书后，依照国家有关规定报批执行。
按明文援引核对办理
-/
def check_b963c3a0416f_15 : Rule :=
  ⟨"兴建村镇公共设施、公益事业占用耕地的，严格遵守国家有关法律、法规的规定，经乡级人民政府审核、县级人民政府建设行政主管部门审查同意并出具选址意见书后，", "依照", "国家有关规定", "报批执行", .direct⟩
theorem rule_b963c3a0416f_15 (e : Evidence) :
    review check_b963c3a0416f_15 e = success check_b963c3a0416f_15.mode ↔
    e.scope check_b963c3a0416f_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b963c3a0416f_15.authority = .yes ∧ e.version check_b963c3a0416f_15.authority = .yes ∧
    route check_b963c3a0416f_15 e = .yes ∧ e.performed check_b963c3a0416f_15.act = .yes ∧
    e.conformity check_b963c3a0416f_15.authority check_b963c3a0416f_15.act = .yes :=
  success_iff check_b963c3a0416f_15 e
example : tests check_b963c3a0416f_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第十七条（节选）　本条例修正前，已经领取采矿许可证取得采矿权的采矿权人应按照国家和本省的有关规定缴纳采矿权有偿取得费用，换领采矿许可证。
按明文援引核对办理
-/
def check_b5e7776a47e1_17 : Rule :=
  ⟨"本条例修正前，已经领取采矿许可证取得采矿权的采矿权人应", "按照", "国家和本省的有关规定", "缴纳采矿权有偿取得费用，换领采矿许可证", .direct⟩
theorem rule_b5e7776a47e1_17 (e : Evidence) :
    review check_b5e7776a47e1_17 e = success check_b5e7776a47e1_17.mode ↔
    e.scope check_b5e7776a47e1_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b5e7776a47e1_17.authority = .yes ∧ e.version check_b5e7776a47e1_17.authority = .yes ∧
    route check_b5e7776a47e1_17 e = .yes ∧ e.performed check_b5e7776a47e1_17.act = .yes ∧
    e.conformity check_b5e7776a47e1_17.authority check_b5e7776a47e1_17.act = .yes :=
  success_iff check_b5e7776a47e1_17 e
example : tests check_b5e7776a47e1_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第八十二条（节选）　科学技术研究开发机构、高等院校和企业应当按照规定建立本单位的科研诚信制度和科研诚信档案，履行失信行为预防、调查、处理等相关职责。
按明文援引核对办理
-/
def check_cbd3cffa2f55_82 : Rule :=
  ⟨"科学技术研究开发机构、高等院校和企业应当", "按照", "规定", "建立本单位的科研诚信制度和科研诚信档案，履行失信行为预防、调查、处理等相关职责", .direct⟩
theorem rule_cbd3cffa2f55_82 (e : Evidence) :
    review check_cbd3cffa2f55_82 e = success check_cbd3cffa2f55_82.mode ↔
    e.scope check_cbd3cffa2f55_82.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cbd3cffa2f55_82.authority = .yes ∧ e.version check_cbd3cffa2f55_82.authority = .yes ∧
    route check_cbd3cffa2f55_82 e = .yes ∧ e.performed check_cbd3cffa2f55_82.act = .yes ∧
    e.conformity check_cbd3cffa2f55_82.authority check_cbd3cffa2f55_82.act = .yes :=
  success_iff check_cbd3cffa2f55_82 e
example : tests check_cbd3cffa2f55_82 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第三十一条（节选）　对设立在本行政区域内实行垂直领导的行政执法部门的行政执法监督，以及对受委托实施行政执法的组织的行政执法监督，依照法律、法规和有关规定进行。
按明文援引核对办理
-/
def check_a9b7f9daf9b9_31 : Rule :=
  ⟨"对设立在本行政区域内实行垂直领导的行政执法部门的行政执法监督，以及对受委托实施行政执法的组织的行政执法监督，", "依照", "法律、法规和有关规定", "进行", .direct⟩
theorem rule_a9b7f9daf9b9_31 (e : Evidence) :
    review check_a9b7f9daf9b9_31 e = success check_a9b7f9daf9b9_31.mode ↔
    e.scope check_a9b7f9daf9b9_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a9b7f9daf9b9_31.authority = .yes ∧ e.version check_a9b7f9daf9b9_31.authority = .yes ∧
    route check_a9b7f9daf9b9_31 e = .yes ∧ e.performed check_a9b7f9daf9b9_31.act = .yes ∧
    e.conformity check_a9b7f9daf9b9_31.authority check_a9b7f9daf9b9_31.act = .yes :=
  success_iff check_a9b7f9daf9b9_31 e
example : tests check_a9b7f9daf9b9_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十五条（节选）　达到报考研究生条件的，按照国家有关规定享受优惠政策。
按明文援引核对办理
-/
def check_9542cafb405c_35 : Rule :=
  ⟨"达到报考研究生条件的，", "按照", "国家有关规定", "享受优惠政策", .direct⟩
theorem rule_9542cafb405c_35 (e : Evidence) :
    review check_9542cafb405c_35 e = success check_9542cafb405c_35.mode ↔
    e.scope check_9542cafb405c_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9542cafb405c_35.authority = .yes ∧ e.version check_9542cafb405c_35.authority = .yes ∧
    route check_9542cafb405c_35 e = .yes ∧ e.performed check_9542cafb405c_35.act = .yes ∧
    e.conformity check_9542cafb405c_35.authority check_9542cafb405c_35.act = .yes :=
  success_iff check_9542cafb405c_35 e
example : tests check_9542cafb405c_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
