import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第七十二条（节选）　国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点可适用于自贸试验区的，按照国家规定执行。
按明文援引核对办理
-/
def check_614625c854e5_72 : Rule :=
  ⟨"国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点可适用于自贸试验区的，", "按照", "国家规定", "执行", .direct⟩
theorem rule_614625c854e5_72 (e : Evidence) :
    review check_614625c854e5_72 e = success check_614625c854e5_72.mode ↔
    e.scope check_614625c854e5_72.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_614625c854e5_72.authority = .yes ∧ e.version check_614625c854e5_72.authority = .yes ∧
    route check_614625c854e5_72 e = .yes ∧ e.performed check_614625c854e5_72.act = .yes ∧
    e.conformity check_614625c854e5_72.authority check_614625c854e5_72.act = .yes :=
  success_iff check_614625c854e5_72 e
example : tests check_614625c854e5_72 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本规则第二十九条、第三十条和第三十一条的规定执行。
按参照援引核对办理
-/
def check_39dd36ea59f5_32 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本规则第二十九条、第三十条和第三十一条的规定", "执行", .analogous⟩
theorem rule_39dd36ea59f5_32 (e : Evidence) :
    review check_39dd36ea59f5_32 e = success check_39dd36ea59f5_32.mode ↔
    e.scope check_39dd36ea59f5_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39dd36ea59f5_32.authority = .yes ∧ e.version check_39dd36ea59f5_32.authority = .yes ∧
    route check_39dd36ea59f5_32 e = .yes ∧ e.performed check_39dd36ea59f5_32.act = .yes ∧
    e.conformity check_39dd36ea59f5_32.authority check_39dd36ea59f5_32.act = .yes :=
  success_iff check_39dd36ea59f5_32 e
example : tests check_39dd36ea59f5_32 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十六条（节选）　预备会议、主席团会议表决的方式，依照本条第一款规定执行。
按明文援引核对办理
-/
def check_39dd36ea59f5_56 : Rule :=
  ⟨"预备会议、主席团会议表决的方式，", "依照", "本条第一款规定", "执行", .direct⟩
theorem rule_39dd36ea59f5_56 (e : Evidence) :
    review check_39dd36ea59f5_56 e = success check_39dd36ea59f5_56.mode ↔
    e.scope check_39dd36ea59f5_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39dd36ea59f5_56.authority = .yes ∧ e.version check_39dd36ea59f5_56.authority = .yes ∧
    route check_39dd36ea59f5_56 e = .yes ∧ e.performed check_39dd36ea59f5_56.act = .yes ∧
    e.conformity check_39dd36ea59f5_56.authority check_39dd36ea59f5_56.act = .yes :=
  success_iff check_39dd36ea59f5_56 e
example : tests check_39dd36ea59f5_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三条（节选）　〔概念界定〕本条例所称企业民主管理，是指企业依照有关法律、法规的规定，通过职工代表大会、职工大会或者其他民主形式，组织职工开展民主选举、民主决策和民主监督等行使民主权利的活动。
按明文援引核对办理
-/
def check_e69b71c6de7d_3 : Rule :=
  ⟨"〔概念界定〕本条例所称企业民主管理，是指企业", "依照", "有关法律、法规的规定", "通过职工代表大会、职工大会或者其他民主形式，组织职工开展民主选举、民主决策和民主监督等行使民主权利的活动", .direct⟩
theorem rule_e69b71c6de7d_3 (e : Evidence) :
    review check_e69b71c6de7d_3 e = success check_e69b71c6de7d_3.mode ↔
    e.scope check_e69b71c6de7d_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e69b71c6de7d_3.authority = .yes ∧ e.version check_e69b71c6de7d_3.authority = .yes ∧
    route check_e69b71c6de7d_3 e = .yes ∧ e.performed check_e69b71c6de7d_3.act = .yes ∧
    e.conformity check_e69b71c6de7d_3.authority check_e69b71c6de7d_3.act = .yes :=
  success_iff check_e69b71c6de7d_3 e
example : tests check_e69b71c6de7d_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第四十二条（节选）　国家设立的研究开发机构改制为企业的，对完成、转化职务科技成果做出重要贡献的人员的奖励，按照有关企业的规定执行。
按明文援引核对办理
-/
def check_5ca6a00e416d_42 : Rule :=
  ⟨"国家设立的研究开发机构改制为企业的，对完成、转化职务科技成果做出重要贡献的人员的奖励，", "按照", "有关企业的规定", "执行", .direct⟩
theorem rule_5ca6a00e416d_42 (e : Evidence) :
    review check_5ca6a00e416d_42 e = success check_5ca6a00e416d_42.mode ↔
    e.scope check_5ca6a00e416d_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5ca6a00e416d_42.authority = .yes ∧ e.version check_5ca6a00e416d_42.authority = .yes ∧
    route check_5ca6a00e416d_42 e = .yes ∧ e.performed check_5ca6a00e416d_42.act = .yes ∧
    e.conformity check_5ca6a00e416d_42.authority check_5ca6a00e416d_42.act = .yes :=
  success_iff check_5ca6a00e416d_42 e
example : tests check_5ca6a00e416d_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十九条（节选）　国道、省道调整为城市道路的，应当由所在地县级以上人民政府提出调整意见，报经省交通运输主管部门按照国家和省有关规定办理审批手续。
按明文援引核对办理
-/
def check_d932bb9df816_29 : Rule :=
  ⟨"国道、省道调整为城市道路的，应当由所在地县级以上人民政府提出调整意见，报经省交通运输主管部门", "按照", "国家和省有关规定", "办理审批手续", .direct⟩
theorem rule_d932bb9df816_29 (e : Evidence) :
    review check_d932bb9df816_29 e = success check_d932bb9df816_29.mode ↔
    e.scope check_d932bb9df816_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d932bb9df816_29.authority = .yes ∧ e.version check_d932bb9df816_29.authority = .yes ∧
    route check_d932bb9df816_29 e = .yes ∧ e.performed check_d932bb9df816_29.act = .yes ∧
    e.conformity check_d932bb9df816_29.authority check_d932bb9df816_29.act = .yes :=
  success_iff check_d932bb9df816_29 e
example : tests check_d932bb9df816_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十二条（节选）　综合报告报表按照本条例第十五条、第十七条、第十九条、第二十一条的规定提供。
按明文援引核对办理
-/
def check_b507347d699a_22 : Rule :=
  ⟨"综合报告报表", "按照", "本条例第十五条、第十七条、第十九条、第二十一条的规定", "提供", .direct⟩
theorem rule_b507347d699a_22 (e : Evidence) :
    review check_b507347d699a_22 e = success check_b507347d699a_22.mode ↔
    e.scope check_b507347d699a_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b507347d699a_22.authority = .yes ∧ e.version check_b507347d699a_22.authority = .yes ∧
    route check_b507347d699a_22 e = .yes ∧ e.performed check_b507347d699a_22.act = .yes ∧
    e.conformity check_b507347d699a_22.authority check_b507347d699a_22.act = .yes :=
  success_iff check_b507347d699a_22 e
example : tests check_b507347d699a_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第二十四条（节选）　省人民政府设立哲学社会科学优秀成果奖，对哲学社会科学领域的优秀成果以及有突出学术贡献的个人或集体，按照有关规定给予表彰、奖励。
按明文援引核对办理
-/
def check_e73d1826ba70_24 : Rule :=
  ⟨"省人民政府设立哲学社会科学优秀成果奖，对哲学社会科学领域的优秀成果以及有突出学术贡献的个人或集体，", "按照", "有关规定", "给予表彰、奖励", .direct⟩
theorem rule_e73d1826ba70_24 (e : Evidence) :
    review check_e73d1826ba70_24 e = success check_e73d1826ba70_24.mode ↔
    e.scope check_e73d1826ba70_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e73d1826ba70_24.authority = .yes ∧ e.version check_e73d1826ba70_24.authority = .yes ∧
    route check_e73d1826ba70_24 e = .yes ∧ e.performed check_e73d1826ba70_24.act = .yes ∧
    e.conformity check_e73d1826ba70_24.authority check_e73d1826ba70_24.act = .yes :=
  success_iff check_e73d1826ba70_24 e
example : tests check_e73d1826ba70_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十五条（节选）　土地使用权转让、出租后，需要改变土地使用权出让合同约定的土地用途的，依照本办法第十八条的规定办理。
按明文援引核对办理
-/
def check_550fe6edd2e0_25 : Rule :=
  ⟨"土地使用权转让、出租后，需要改变土地使用权出让合同约定的土地用途的，", "依照", "本办法第十八条的规定", "办理", .direct⟩
theorem rule_550fe6edd2e0_25 (e : Evidence) :
    review check_550fe6edd2e0_25 e = success check_550fe6edd2e0_25.mode ↔
    e.scope check_550fe6edd2e0_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_550fe6edd2e0_25.authority = .yes ∧ e.version check_550fe6edd2e0_25.authority = .yes ∧
    route check_550fe6edd2e0_25 e = .yes ∧ e.performed check_550fe6edd2e0_25.act = .yes ∧
    e.conformity check_550fe6edd2e0_25.authority check_550fe6edd2e0_25.act = .yes :=
  success_iff check_550fe6edd2e0_25 e
example : tests check_550fe6edd2e0_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第八条（节选）　设立地方金融组织或者从事相关地方金融业务活动，应当按照法律、行政法规和国家有关规定，取得行政许可或者经批准取得经营资格。
按明文援引核对办理
-/
def check_7c3dff007c0a_8 : Rule :=
  ⟨"设立地方金融组织或者从事相关地方金融业务活动，应当", "按照", "法律、行政法规和国家有关规定", "取得行政许可或者经批准取得经营资格", .direct⟩
theorem rule_7c3dff007c0a_8 (e : Evidence) :
    review check_7c3dff007c0a_8 e = success check_7c3dff007c0a_8.mode ↔
    e.scope check_7c3dff007c0a_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7c3dff007c0a_8.authority = .yes ∧ e.version check_7c3dff007c0a_8.authority = .yes ∧
    route check_7c3dff007c0a_8 e = .yes ∧ e.performed check_7c3dff007c0a_8.act = .yes ∧
    e.conformity check_7c3dff007c0a_8.authority check_7c3dff007c0a_8.act = .yes :=
  success_iff check_7c3dff007c0a_8 e
example : tests check_7c3dff007c0a_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第四十二条（节选）　农村村民在乡、村庄规划区内新建、改建住宅的，依照《陕西省乡村规划建设条例》的规定执行。
按明文援引核对办理
-/
def check_ec7ce2025d74_42 : Rule :=
  ⟨"农村村民在乡、村庄规划区内新建、改建住宅的，", "依照", "《陕西省乡村规划建设条例》的规定", "执行", .direct⟩
theorem rule_ec7ce2025d74_42 (e : Evidence) :
    review check_ec7ce2025d74_42 e = success check_ec7ce2025d74_42.mode ↔
    e.scope check_ec7ce2025d74_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ec7ce2025d74_42.authority = .yes ∧ e.version check_ec7ce2025d74_42.authority = .yes ∧
    route check_ec7ce2025d74_42 e = .yes ∧ e.performed check_ec7ce2025d74_42.act = .yes ∧
    e.conformity check_ec7ce2025d74_42.authority check_ec7ce2025d74_42.act = .yes :=
  success_iff check_ec7ce2025d74_42 e
example : tests check_ec7ce2025d74_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十五条（节选）　城市管理综合执法文书的送达参照《中华人民共和国民事诉讼法》有关规定执行。
按参照援引核对办理
-/
def check_472d861e4bd9_25 : Rule :=
  ⟨"城市管理综合执法文书的送达", "参照", "《中华人民共和国民事诉讼法》有关规定", "执行", .analogous⟩
theorem rule_472d861e4bd9_25 (e : Evidence) :
    review check_472d861e4bd9_25 e = success check_472d861e4bd9_25.mode ↔
    e.scope check_472d861e4bd9_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_472d861e4bd9_25.authority = .yes ∧ e.version check_472d861e4bd9_25.authority = .yes ∧
    route check_472d861e4bd9_25 e = .yes ∧ e.performed check_472d861e4bd9_25.act = .yes ∧
    e.conformity check_472d861e4bd9_25.authority check_472d861e4bd9_25.act = .yes :=
  success_iff check_472d861e4bd9_25 e
example : tests check_472d861e4bd9_25 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十六条（节选）　依法参加基本养老保险并缴纳基本养老保险费的职工到达法定退休年龄，办理退休手续后，城镇个体劳动者到达职工法定退休年龄后，按照本条例规定，享受基本养老金。
按明文援引核对办理
-/
def check_2445d4f8a228_26 : Rule :=
  ⟨"依法参加基本养老保险并缴纳基本养老保险费的职工到达法定退休年龄，办理退休手续后，城镇个体劳动者到达职工法定退休年龄后，", "按照", "本条例规定", "享受基本养老金", .direct⟩
theorem rule_2445d4f8a228_26 (e : Evidence) :
    review check_2445d4f8a228_26 e = success check_2445d4f8a228_26.mode ↔
    e.scope check_2445d4f8a228_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2445d4f8a228_26.authority = .yes ∧ e.version check_2445d4f8a228_26.authority = .yes ∧
    route check_2445d4f8a228_26 e = .yes ∧ e.performed check_2445d4f8a228_26.act = .yes ∧
    e.conformity check_2445d4f8a228_26.authority check_2445d4f8a228_26.act = .yes :=
  success_iff check_2445d4f8a228_26 e
example : tests check_2445d4f8a228_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第八十条（节选）　监察机关、审判机关、检察机关等国家机关和群团组织的相关数据，可以参照本条例关于政务数据的规定执行。
按参照援引核对办理
-/
def check_81c10b79a073_80 : Rule :=
  ⟨"监察机关、审判机关、检察机关等国家机关和群团组织的相关数据，可以", "参照", "本条例关于政务数据的规定", "执行", .analogous⟩
theorem rule_81c10b79a073_80 (e : Evidence) :
    review check_81c10b79a073_80 e = success check_81c10b79a073_80.mode ↔
    e.scope check_81c10b79a073_80.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_81c10b79a073_80.authority = .yes ∧ e.version check_81c10b79a073_80.authority = .yes ∧
    route check_81c10b79a073_80 e = .yes ∧ e.performed check_81c10b79a073_80.act = .yes ∧
    e.conformity check_81c10b79a073_80.authority check_81c10b79a073_80.act = .yes :=
  success_iff check_81c10b79a073_80 e
example : tests check_81c10b79a073_80 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第二十五条（节选）　天然林管护责任主体应当严格按照国家有关规定，采取封育、渐伐、调整树种等措施，对低效林进行改造，提高林分质量，提升天然林生态功能。
按明文援引核对办理
-/
def check_06f6b2a2872b_25 : Rule :=
  ⟨"天然林管护责任主体应当严格", "按照", "国家有关规定", "采取封育、渐伐、调整树种等措施，对低效林进行改造，提高林分质量，提升天然林生态功能", .direct⟩
theorem rule_06f6b2a2872b_25 (e : Evidence) :
    review check_06f6b2a2872b_25 e = success check_06f6b2a2872b_25.mode ↔
    e.scope check_06f6b2a2872b_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_06f6b2a2872b_25.authority = .yes ∧ e.version check_06f6b2a2872b_25.authority = .yes ∧
    route check_06f6b2a2872b_25 e = .yes ∧ e.performed check_06f6b2a2872b_25.act = .yes ∧
    e.conformity check_06f6b2a2872b_25.authority check_06f6b2a2872b_25.act = .yes :=
  success_iff check_06f6b2a2872b_25 e
example : tests check_06f6b2a2872b_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十四条（节选）　鼓励社会组织和个人向义务教育捐赠，鼓励按照国家有关基金会管理的规定设立义务教育基金，帮助农村边远学校和城市薄弱学校改善办学条件。
按明文援引核对办理
-/
def check_d267e6151080_44 : Rule :=
  ⟨"鼓励社会组织和个人向义务教育捐赠，鼓励", "按照", "国家有关基金会管理的规定", "设立义务教育基金，帮助农村边远学校和城市薄弱学校改善办学条件", .direct⟩
theorem rule_d267e6151080_44 (e : Evidence) :
    review check_d267e6151080_44 e = success check_d267e6151080_44.mode ↔
    e.scope check_d267e6151080_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d267e6151080_44.authority = .yes ∧ e.version check_d267e6151080_44.authority = .yes ∧
    route check_d267e6151080_44 e = .yes ∧ e.performed check_d267e6151080_44.act = .yes ∧
    e.conformity check_d267e6151080_44.authority check_d267e6151080_44.act = .yes :=
  success_iff check_d267e6151080_44 e
example : tests check_d267e6151080_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十五条（节选）　农民专业合作社成员可以按照章程规定转让其账户内记载的出资额和公积金份额。
按明文援引核对办理
-/
def check_b9076149f48b_25 : Rule :=
  ⟨"农民专业合作社成员可以", "按照", "章程规定", "转让其账户内记载的出资额和公积金份额", .direct⟩
theorem rule_b9076149f48b_25 (e : Evidence) :
    review check_b9076149f48b_25 e = success check_b9076149f48b_25.mode ↔
    e.scope check_b9076149f48b_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b9076149f48b_25.authority = .yes ∧ e.version check_b9076149f48b_25.authority = .yes ∧
    route check_b9076149f48b_25 e = .yes ∧ e.performed check_b9076149f48b_25.act = .yes ∧
    e.conformity check_b9076149f48b_25.authority check_b9076149f48b_25.act = .yes :=
  success_iff check_b9076149f48b_25 e
example : tests check_b9076149f48b_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十五条（节选）　归侨、侨眷申请自费出国留学，其所在单位或者学校应当在该申请人取得留学国家入境签证后，按照规定为其办理离职或者离校手续。
按明文援引核对办理
-/
def check_00cac4a9806e_15 : Rule :=
  ⟨"归侨、侨眷申请自费出国留学，其所在单位或者学校应当在该申请人取得留学国家入境签证后，", "按照", "规定", "为其办理离职或者离校手续", .direct⟩
theorem rule_00cac4a9806e_15 (e : Evidence) :
    review check_00cac4a9806e_15 e = success check_00cac4a9806e_15.mode ↔
    e.scope check_00cac4a9806e_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_00cac4a9806e_15.authority = .yes ∧ e.version check_00cac4a9806e_15.authority = .yes ∧
    route check_00cac4a9806e_15 e = .yes ∧ e.performed check_00cac4a9806e_15.act = .yes ∧
    e.conformity check_00cac4a9806e_15.authority check_00cac4a9806e_15.act = .yes :=
  success_iff check_00cac4a9806e_15 e
example : tests check_00cac4a9806e_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第三十二条（节选）　国家补助、集体支付工资的中小学教师，其待遇按照本省及当地人民政府的有关规定执行。
按明文援引核对办理
-/
def check_e0bc554e1d1d_32 : Rule :=
  ⟨"国家补助、集体支付工资的中小学教师，其待遇", "按照", "本省及当地人民政府的有关规定", "执行", .direct⟩
theorem rule_e0bc554e1d1d_32 (e : Evidence) :
    review check_e0bc554e1d1d_32 e = success check_e0bc554e1d1d_32.mode ↔
    e.scope check_e0bc554e1d1d_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e0bc554e1d1d_32.authority = .yes ∧ e.version check_e0bc554e1d1d_32.authority = .yes ∧
    route check_e0bc554e1d1d_32 e = .yes ∧ e.performed check_e0bc554e1d1d_32.act = .yes ∧
    e.conformity check_e0bc554e1d1d_32.authority check_e0bc554e1d1d_32.act = .yes :=
  success_iff check_e0bc554e1d1d_32 e
example : tests check_e0bc554e1d1d_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十七条（节选）　理事会执行会员代表大会的决议，按照《中国红十字会章程》的规定选举产生会长、常务副会长、副会长，聘请红十字会名誉会长和名誉副会长。
按明文援引核对办理
-/
def check_16098ed68b90_17 : Rule :=
  ⟨"理事会执行会员代表大会的决议，", "按照", "《中国红十字会章程》的规定", "选举产生会长、常务副会长、副会长，聘请红十字会名誉会长和名誉副会长", .direct⟩
theorem rule_16098ed68b90_17 (e : Evidence) :
    review check_16098ed68b90_17 e = success check_16098ed68b90_17.mode ↔
    e.scope check_16098ed68b90_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_16098ed68b90_17.authority = .yes ∧ e.version check_16098ed68b90_17.authority = .yes ∧
    route check_16098ed68b90_17 e = .yes ∧ e.performed check_16098ed68b90_17.act = .yes ∧
    e.conformity check_16098ed68b90_17.authority check_16098ed68b90_17.act = .yes :=
  success_iff check_16098ed68b90_17 e
example : tests check_16098ed68b90_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第四十条（节选）　养老机构的建设和运营，企业事业单位、社会团体、个人向非营利性养老机构的捐赠，依照国家法律、法规规定，享受税收优惠。
按明文援引核对办理
-/
def check_d8db80da7842_40 : Rule :=
  ⟨"养老机构的建设和运营，企业事业单位、社会团体、个人向非营利性养老机构的捐赠，", "依照", "国家法律、法规规定", "享受税收优惠", .direct⟩
theorem rule_d8db80da7842_40 (e : Evidence) :
    review check_d8db80da7842_40 e = success check_d8db80da7842_40.mode ↔
    e.scope check_d8db80da7842_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d8db80da7842_40.authority = .yes ∧ e.version check_d8db80da7842_40.authority = .yes ∧
    route check_d8db80da7842_40 e = .yes ∧ e.performed check_d8db80da7842_40.act = .yes ∧
    e.conformity check_d8db80da7842_40.authority check_d8db80da7842_40.act = .yes :=
  success_iff check_d8db80da7842_40 e
example : tests check_d8db80da7842_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十二条（节选）　因建设使用国家所有的草原的，应当依照国务院有关规定对草原承包经营者给予补偿。
按明文援引核对办理
-/
def check_f7d01ea47b07_32 : Rule :=
  ⟨"因建设使用国家所有的草原的，应当", "依照", "国务院有关规定", "对草原承包经营者给予补偿", .direct⟩
theorem rule_f7d01ea47b07_32 (e : Evidence) :
    review check_f7d01ea47b07_32 e = success check_f7d01ea47b07_32.mode ↔
    e.scope check_f7d01ea47b07_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f7d01ea47b07_32.authority = .yes ∧ e.version check_f7d01ea47b07_32.authority = .yes ∧
    route check_f7d01ea47b07_32 e = .yes ∧ e.performed check_f7d01ea47b07_32.act = .yes ∧
    e.conformity check_f7d01ea47b07_32.authority check_f7d01ea47b07_32.act = .yes :=
  success_iff check_f7d01ea47b07_32 e
example : tests check_f7d01ea47b07_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第十九条（节选）　未成年人不良行为和严重不良行为按照国家有关规定认定。
按明文援引核对办理
-/
def check_77f92a76a749_19 : Rule :=
  ⟨"未成年人不良行为和严重不良行为", "按照", "国家有关规定", "认定", .direct⟩
theorem rule_77f92a76a749_19 (e : Evidence) :
    review check_77f92a76a749_19 e = success check_77f92a76a749_19.mode ↔
    e.scope check_77f92a76a749_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_77f92a76a749_19.authority = .yes ∧ e.version check_77f92a76a749_19.authority = .yes ∧
    route check_77f92a76a749_19 e = .yes ∧ e.performed check_77f92a76a749_19.act = .yes ∧
    e.conformity check_77f92a76a749_19.authority check_77f92a76a749_19.act = .yes :=
  success_iff check_77f92a76a749_19 e
example : tests check_77f92a76a749_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三十一条（节选）　国有旅游资源经营权转让，应当遵循公开、公平、公正和诚实信用的原则，通过拍卖、招标等方式依照国家有关规定进行。
按明文援引核对办理
-/
def check_115f71d614de_31 : Rule :=
  ⟨"国有旅游资源经营权转让，应当遵循公开、公平、公正和诚实信用的原则，通过拍卖、招标等方式", "依照", "国家有关规定", "进行", .direct⟩
theorem rule_115f71d614de_31 (e : Evidence) :
    review check_115f71d614de_31 e = success check_115f71d614de_31.mode ↔
    e.scope check_115f71d614de_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_115f71d614de_31.authority = .yes ∧ e.version check_115f71d614de_31.authority = .yes ∧
    route check_115f71d614de_31 e = .yes ∧ e.performed check_115f71d614de_31.act = .yes ∧
    e.conformity check_115f71d614de_31.authority check_115f71d614de_31.act = .yes :=
  success_iff check_115f71d614de_31 e
example : tests check_115f71d614de_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十八条（节选）　省、设区的市人民政府相关部门应当按照规定将前款相关设施列入关键信息基础设施安全保护范围。
按明文援引核对办理
-/
def check_7b73e7fdc556_18 : Rule :=
  ⟨"省、设区的市人民政府相关部门应当", "按照", "规定", "将前款相关设施列入关键信息基础设施安全保护范围", .direct⟩
theorem rule_7b73e7fdc556_18 (e : Evidence) :
    review check_7b73e7fdc556_18 e = success check_7b73e7fdc556_18.mode ↔
    e.scope check_7b73e7fdc556_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7b73e7fdc556_18.authority = .yes ∧ e.version check_7b73e7fdc556_18.authority = .yes ∧
    route check_7b73e7fdc556_18 e = .yes ∧ e.performed check_7b73e7fdc556_18.act = .yes ∧
    e.conformity check_7b73e7fdc556_18.authority check_7b73e7fdc556_18.act = .yes :=
  success_iff check_7b73e7fdc556_18 e
example : tests check_7b73e7fdc556_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第二十条（节选）　期满后应当按照本条例规定重新进行编制和审批。
按明文援引核对办理
-/
def check_47c4715ba7f8_20 : Rule :=
  ⟨"期满后应当", "按照", "本条例规定", "重新进行编制和审批", .direct⟩
theorem rule_47c4715ba7f8_20 (e : Evidence) :
    review check_47c4715ba7f8_20 e = success check_47c4715ba7f8_20.mode ↔
    e.scope check_47c4715ba7f8_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_47c4715ba7f8_20.authority = .yes ∧ e.version check_47c4715ba7f8_20.authority = .yes ∧
    route check_47c4715ba7f8_20 e = .yes ∧ e.performed check_47c4715ba7f8_20.act = .yes ∧
    e.conformity check_47c4715ba7f8_20.authority check_47c4715ba7f8_20.act = .yes :=
  success_iff check_47c4715ba7f8_20 e
example : tests check_47c4715ba7f8_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第十条（节选）　依法从事气候资源探测活动的单位或者个人，应当按照国家规定，向省气象主管机构汇交气候资源探测资料。
按明文援引核对办理
-/
def check_d97334135891_10 : Rule :=
  ⟨"依法从事气候资源探测活动的单位或者个人，应当", "按照", "国家规定", "向省气象主管机构汇交气候资源探测资料", .direct⟩
theorem rule_d97334135891_10 (e : Evidence) :
    review check_d97334135891_10 e = success check_d97334135891_10.mode ↔
    e.scope check_d97334135891_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d97334135891_10.authority = .yes ∧ e.version check_d97334135891_10.authority = .yes ∧
    route check_d97334135891_10 e = .yes ∧ e.performed check_d97334135891_10.act = .yes ∧
    e.conformity check_d97334135891_10.authority check_d97334135891_10.act = .yes :=
  success_iff check_d97334135891_10 e
example : tests check_d97334135891_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十一条（节选）　各级气象主管机构所属的气象台站，应当按照国家规定进行气象探测，并向上一级气象主管机构汇交气象探测资料。
按明文援引核对办理
-/
def check_b8f78d49542e_11 : Rule :=
  ⟨"各级气象主管机构所属的气象台站，应当", "按照", "国家规定", "进行气象探测，并向上一级气象主管机构汇交气象探测资料", .direct⟩
theorem rule_b8f78d49542e_11 (e : Evidence) :
    review check_b8f78d49542e_11 e = success check_b8f78d49542e_11.mode ↔
    e.scope check_b8f78d49542e_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b8f78d49542e_11.authority = .yes ∧ e.version check_b8f78d49542e_11.authority = .yes ∧
    route check_b8f78d49542e_11 e = .yes ∧ e.performed check_b8f78d49542e_11.act = .yes ∧
    e.conformity check_b8f78d49542e_11.authority check_b8f78d49542e_11.act = .yes :=
  success_iff check_b8f78d49542e_11 e
example : tests check_b8f78d49542e_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十七条（节选）　前款规定的重要地理信息数据同时属于国家重要地理信息数据的，其审核与公布按照国家规定执行。
按明文援引核对办理
-/
def check_089c427b2d2f_37 : Rule :=
  ⟨"前款规定的重要地理信息数据同时属于国家重要地理信息数据的，其审核与公布", "按照", "国家规定", "执行", .direct⟩
theorem rule_089c427b2d2f_37 (e : Evidence) :
    review check_089c427b2d2f_37 e = success check_089c427b2d2f_37.mode ↔
    e.scope check_089c427b2d2f_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_089c427b2d2f_37.authority = .yes ∧ e.version check_089c427b2d2f_37.authority = .yes ∧
    route check_089c427b2d2f_37 e = .yes ∧ e.performed check_089c427b2d2f_37.act = .yes ∧
    e.conformity check_089c427b2d2f_37.authority check_089c427b2d2f_37.act = .yes :=
  success_iff check_089c427b2d2f_37 e
example : tests check_089c427b2d2f_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十七条（节选）　煤层气开发生态环境保护，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_92a292533651_47 : Rule :=
  ⟨"煤层气开发生态环境保护，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_92a292533651_47 (e : Evidence) :
    review check_92a292533651_47 e = success check_92a292533651_47.mode ↔
    e.scope check_92a292533651_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_92a292533651_47.authority = .yes ∧ e.version check_92a292533651_47.authority = .yes ∧
    route check_92a292533651_47 e = .yes ∧ e.performed check_92a292533651_47.act = .yes ∧
    e.conformity check_92a292533651_47.authority check_92a292533651_47.act = .yes :=
  success_iff check_92a292533651_47 e
example : tests check_92a292533651_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第四十六条（节选）　压力管道设计、安装、使用的安全监督管理，依照国务院的规定执行。
按明文援引核对办理
-/
def check_0d63188a0bfd_46 : Rule :=
  ⟨"压力管道设计、安装、使用的安全监督管理，", "依照", "国务院的规定", "执行", .direct⟩
theorem rule_0d63188a0bfd_46 (e : Evidence) :
    review check_0d63188a0bfd_46 e = success check_0d63188a0bfd_46.mode ↔
    e.scope check_0d63188a0bfd_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0d63188a0bfd_46.authority = .yes ∧ e.version check_0d63188a0bfd_46.authority = .yes ∧
    route check_0d63188a0bfd_46 e = .yes ∧ e.performed check_0d63188a0bfd_46.act = .yes ∧
    e.conformity check_0d63188a0bfd_46.authority check_0d63188a0bfd_46.act = .yes :=
  success_iff check_0d63188a0bfd_46 e
example : tests check_0d63188a0bfd_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四十六条（节选）　在现代农业园区建设过程中，因土地承包经营权流转发生的纠纷，依照《中华人民共和国农村土地承包经营纠纷调解仲裁法》的规定处理。
按明文援引核对办理
-/
def check_959e08de7261_46 : Rule :=
  ⟨"在现代农业园区建设过程中，因土地承包经营权流转发生的纠纷，", "依照", "《中华人民共和国农村土地承包经营纠纷调解仲裁法》的规定", "处理", .direct⟩
theorem rule_959e08de7261_46 (e : Evidence) :
    review check_959e08de7261_46 e = success check_959e08de7261_46.mode ↔
    e.scope check_959e08de7261_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_959e08de7261_46.authority = .yes ∧ e.version check_959e08de7261_46.authority = .yes ∧
    route check_959e08de7261_46 e = .yes ∧ e.performed check_959e08de7261_46.act = .yes ∧
    e.conformity check_959e08de7261_46.authority check_959e08de7261_46.act = .yes :=
  success_iff check_959e08de7261_46 e
example : tests check_959e08de7261_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十七条（节选）　职工个人股可以根据企业章程规定转让、继承。
按明文援引核对办理
-/
def check_10fc39ce3a38_17 : Rule :=
  ⟨"职工个人股可以", "根据", "企业章程规定", "转让、继承", .direct⟩
theorem rule_10fc39ce3a38_17 (e : Evidence) :
    review check_10fc39ce3a38_17 e = success check_10fc39ce3a38_17.mode ↔
    e.scope check_10fc39ce3a38_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_10fc39ce3a38_17.authority = .yes ∧ e.version check_10fc39ce3a38_17.authority = .yes ∧
    route check_10fc39ce3a38_17 e = .yes ∧ e.performed check_10fc39ce3a38_17.act = .yes ∧
    e.conformity check_10fc39ce3a38_17.authority check_10fc39ce3a38_17.act = .yes :=
  success_iff check_10fc39ce3a38_17 e
example : tests check_10fc39ce3a38_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十一条（节选）　股份合作企业当年不能分配或者不能足额分配优先股股利时，按照本条例和企业章程规定予以弥补。
按明文援引核对办理
-/
def check_10fc39ce3a38_31 : Rule :=
  ⟨"股份合作企业当年不能分配或者不能足额分配优先股股利时，", "按照", "本条例和企业章程规定", "予以弥补", .direct⟩
theorem rule_10fc39ce3a38_31 (e : Evidence) :
    review check_10fc39ce3a38_31 e = success check_10fc39ce3a38_31.mode ↔
    e.scope check_10fc39ce3a38_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_10fc39ce3a38_31.authority = .yes ∧ e.version check_10fc39ce3a38_31.authority = .yes ∧
    route check_10fc39ce3a38_31 e = .yes ∧ e.performed check_10fc39ce3a38_31.act = .yes ∧
    e.conformity check_10fc39ce3a38_31.authority check_10fc39ce3a38_31.act = .yes :=
  success_iff check_10fc39ce3a38_31 e
example : tests check_10fc39ce3a38_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第二十条（节选）　县级以上人民代表大会会议期间，依法提出的修正预算草案的议案，依照本级人民代表大会议事规则有关规定办理。
按明文援引核对办理
-/
def check_6fa6cdae210a_20 : Rule :=
  ⟨"县级以上人民代表大会会议期间，依法提出的修正预算草案的议案，", "依照", "本级人民代表大会议事规则有关规定", "办理", .direct⟩
theorem rule_6fa6cdae210a_20 (e : Evidence) :
    review check_6fa6cdae210a_20 e = success check_6fa6cdae210a_20.mode ↔
    e.scope check_6fa6cdae210a_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6fa6cdae210a_20.authority = .yes ∧ e.version check_6fa6cdae210a_20.authority = .yes ∧
    route check_6fa6cdae210a_20 e = .yes ∧ e.performed check_6fa6cdae210a_20.act = .yes ∧
    e.conformity check_6fa6cdae210a_20.authority check_6fa6cdae210a_20.act = .yes :=
  success_iff check_6fa6cdae210a_20 e
example : tests check_6fa6cdae210a_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
