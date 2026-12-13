import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第二十三条（节选）　集体企业职工代表大会的职权、常设机构的设立以及年度会次等，按照城镇集体所有制企业条例、乡村集体所有制企业条例等法律、法规的规定行使。
按明文援引核对办理
-/
def check_441b8cf717e2_23 : Rule :=
  ⟨"集体企业职工代表大会的职权、常设机构的设立以及年度会次等，", "按照", "城镇集体所有制企业条例、乡村集体所有制企业条例等法律、法规的规定", "行使", .direct⟩
theorem rule_441b8cf717e2_23 (e : Evidence) :
    review check_441b8cf717e2_23 e = success check_441b8cf717e2_23.mode ↔
    e.scope check_441b8cf717e2_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_441b8cf717e2_23.authority = .yes ∧ e.version check_441b8cf717e2_23.authority = .yes ∧
    route check_441b8cf717e2_23 e = .yes ∧ e.performed check_441b8cf717e2_23.act = .yes ∧
    e.conformity check_441b8cf717e2_23.authority check_441b8cf717e2_23.act = .yes :=
  success_iff check_441b8cf717e2_23 e
example : tests check_441b8cf717e2_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第三十七条（节选）　区域、行业职工代表大会的组织制度可以参照本章第一节有关企业职工代表大会的规定执行。
按参照援引核对办理
-/
def check_441b8cf717e2_37 : Rule :=
  ⟨"区域、行业职工代表大会的组织制度可以", "参照", "本章第一节有关企业职工代表大会的规定", "执行", .analogous⟩
theorem rule_441b8cf717e2_37 (e : Evidence) :
    review check_441b8cf717e2_37 e = success check_441b8cf717e2_37.mode ↔
    e.scope check_441b8cf717e2_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_441b8cf717e2_37.authority = .yes ∧ e.version check_441b8cf717e2_37.authority = .yes ∧
    route check_441b8cf717e2_37 e = .yes ∧ e.performed check_441b8cf717e2_37.act = .yes ∧
    e.conformity check_441b8cf717e2_37.authority check_441b8cf717e2_37.act = .yes :=
  success_iff check_441b8cf717e2_37 e
example : tests check_441b8cf717e2_37 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第十六条（节选）　纳入预收资金存管的经营者范围以及资金存管要求，按照国家和省相关规定执行。
按明文援引核对办理
-/
def check_d69e5555fb81_16 : Rule :=
  ⟨"纳入预收资金存管的经营者范围以及资金存管要求，", "按照", "国家和省相关规定", "执行", .direct⟩
theorem rule_d69e5555fb81_16 (e : Evidence) :
    review check_d69e5555fb81_16 e = success check_d69e5555fb81_16.mode ↔
    e.scope check_d69e5555fb81_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d69e5555fb81_16.authority = .yes ∧ e.version check_d69e5555fb81_16.authority = .yes ∧
    route check_d69e5555fb81_16 e = .yes ∧ e.performed check_d69e5555fb81_16.act = .yes ∧
    e.conformity check_d69e5555fb81_16.authority check_d69e5555fb81_16.act = .yes :=
  success_iff check_d69e5555fb81_16 e
example : tests check_d69e5555fb81_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十七条（节选）　鼓励和支持公民、法人和其他组织，对传统文化、艺术、民俗、工艺美术进行挖掘、收集、整理和研究，在历史文化名城、名镇、名村和历史文化街区的保护范围、传统风貌区内依照有关规定设立展示、传习场所，宣传、展示和传习非物质文化遗产代表性项目，鼓励非物质文化遗产相关文化产业发展。
按明文援引核对办理
-/
def check_bf198918c95b_47 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织，对传统文化、艺术、民俗、工艺美术进行挖掘、收集、整理和研究，在历史文化名城、名镇、名村和历史文化街区的保护范围、传统风貌区内", "依照", "有关规定", "设立展示、传习场所，宣传、展示和传习非物质文化遗产代表性项目，鼓励非物质文化遗产相关文化产业发展", .direct⟩
theorem rule_bf198918c95b_47 (e : Evidence) :
    review check_bf198918c95b_47 e = success check_bf198918c95b_47.mode ↔
    e.scope check_bf198918c95b_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bf198918c95b_47.authority = .yes ∧ e.version check_bf198918c95b_47.authority = .yes ∧
    route check_bf198918c95b_47 e = .yes ∧ e.performed check_bf198918c95b_47.act = .yes ∧
    e.conformity check_bf198918c95b_47.authority check_bf198918c95b_47.act = .yes :=
  success_iff check_bf198918c95b_47 e
example : tests check_bf198918c95b_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十一条（节选）　本规定第十条规定以外的国有事业单位资产与产权变动时档案的处置，参照前款规定办理。
按参照援引核对办理
-/
def check_ccc88742b8a6_11 : Rule :=
  ⟨"本规定第十条规定以外的国有事业单位资产与产权变动时档案的处置，", "参照", "前款规定", "办理", .analogous⟩
theorem rule_ccc88742b8a6_11 (e : Evidence) :
    review check_ccc88742b8a6_11 e = success check_ccc88742b8a6_11.mode ↔
    e.scope check_ccc88742b8a6_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ccc88742b8a6_11.authority = .yes ∧ e.version check_ccc88742b8a6_11.authority = .yes ∧
    route check_ccc88742b8a6_11 e = .yes ∧ e.performed check_ccc88742b8a6_11.act = .yes ∧
    e.conformity check_ccc88742b8a6_11.authority check_ccc88742b8a6_11.act = .yes :=
  success_iff check_ccc88742b8a6_11 e
example : tests check_ccc88742b8a6_11 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十六条（节选）　铁路、公路的护路林和城镇林木的年采伐限额，由其主管部门编制，经市林业主管部门审核后，按照前款规定报批。
按明文援引核对办理
-/
def check_600cb1eb0c98_26 : Rule :=
  ⟨"铁路、公路的护路林和城镇林木的年采伐限额，由其主管部门编制，经市林业主管部门审核后，", "按照", "前款规定", "报批", .direct⟩
theorem rule_600cb1eb0c98_26 (e : Evidence) :
    review check_600cb1eb0c98_26 e = success check_600cb1eb0c98_26.mode ↔
    e.scope check_600cb1eb0c98_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_600cb1eb0c98_26.authority = .yes ∧ e.version check_600cb1eb0c98_26.authority = .yes ∧
    route check_600cb1eb0c98_26 e = .yes ∧ e.performed check_600cb1eb0c98_26.act = .yes ∧
    e.conformity check_600cb1eb0c98_26.authority check_600cb1eb0c98_26.act = .yes :=
  success_iff check_600cb1eb0c98_26 e
example : tests check_600cb1eb0c98_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第三十一条（节选）　对连续三年以上绩效考核结果不合格的单位，除按照本条第一款、第二款规定处理外，对其领导责任者和直接责任者，予以调离岗位、降职、免职。
按明文援引核对办理
-/
def check_183554a0a20c_31 : Rule :=
  ⟨"对连续三年以上绩效考核结果不合格的单位，除", "按照", "本条第一款、第二款规定", "处理外，对其领导责任者和直接责任者，予以调离岗位、降职、免职", .direct⟩
theorem rule_183554a0a20c_31 (e : Evidence) :
    review check_183554a0a20c_31 e = success check_183554a0a20c_31.mode ↔
    e.scope check_183554a0a20c_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_183554a0a20c_31.authority = .yes ∧ e.version check_183554a0a20c_31.authority = .yes ∧
    route check_183554a0a20c_31 e = .yes ∧ e.performed check_183554a0a20c_31.act = .yes ∧
    e.conformity check_183554a0a20c_31.authority check_183554a0a20c_31.act = .yes :=
  success_iff check_183554a0a20c_31 e
example : tests check_183554a0a20c_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十四条（节选）　但以国有资产出资的，应当按照国有资产管理的有关规定办理。
按明文援引核对办理
-/
def check_83f3af86cb9d_14 : Rule :=
  ⟨"但以国有资产出资的，应当", "按照", "国有资产管理的有关规定", "办理", .direct⟩
theorem rule_83f3af86cb9d_14 (e : Evidence) :
    review check_83f3af86cb9d_14 e = success check_83f3af86cb9d_14.mode ↔
    e.scope check_83f3af86cb9d_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_83f3af86cb9d_14.authority = .yes ∧ e.version check_83f3af86cb9d_14.authority = .yes ∧
    route check_83f3af86cb9d_14 e = .yes ∧ e.performed check_83f3af86cb9d_14.act = .yes ∧
    e.conformity check_83f3af86cb9d_14.authority check_83f3af86cb9d_14.act = .yes :=
  success_iff check_83f3af86cb9d_14 e
example : tests check_83f3af86cb9d_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
