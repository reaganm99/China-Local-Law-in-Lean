import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第二十条（节选）　各级人民政府应当组织培育农产品区域公用品牌，
首项明确行为的履行义务
-/
def check_27fb002d2d23_20 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "组织培育农产品区域公用品牌", .duty⟩
theorem rule_27fb002d2d23_20 (e : Evidence) :
    review check_27fb002d2d23_20 e = outcome check_27fb002d2d23_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fb002d2d23_20.context = .yes ∧ e.party check_27fb002d2d23_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fb002d2d23_20.action = .yes ∧ qualification check_27fb002d2d23_20 e = .yes :=
  review_iff check_27fb002d2d23_20 e
example : tests check_27fb002d2d23_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第四十四条（节选）　各级人民政府应当加强农村社会综合治理工作，
首项明确行为的履行义务
-/
def check_27fb002d2d23_44 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "加强农村社会综合治理工作", .duty⟩
theorem rule_27fb002d2d23_44 (e : Evidence) :
    review check_27fb002d2d23_44 e = outcome check_27fb002d2d23_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fb002d2d23_44.context = .yes ∧ e.party check_27fb002d2d23_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fb002d2d23_44.action = .yes ∧ qualification check_27fb002d2d23_44 e = .yes :=
  review_iff check_27fb002d2d23_44 e
example : tests check_27fb002d2d23_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十一条（节选）　在噪声敏感建筑物集中区域，禁止夜间进行产生噪声的施工作业，
首项明确行为的禁止行为
-/
def check_cf53ef22d39b_11 : Rule :=
  ⟨"在噪声敏感建筑物集中区域，", "本分句依上下文确定的适用主体", "", "夜间进行产生噪声的施工作业", .ban⟩
theorem rule_cf53ef22d39b_11 (e : Evidence) :
    review check_cf53ef22d39b_11 e = outcome check_cf53ef22d39b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf53ef22d39b_11.context = .yes ∧ e.party check_cf53ef22d39b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf53ef22d39b_11.action = .yes ∧ qualification check_cf53ef22d39b_11 e = .yes :=
  review_iff check_cf53ef22d39b_11 e
example : tests check_cf53ef22d39b_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十三条（节选）　公共场所和公共设施用字不得单独使用外国文字或者汉语拼音，
首项明确行为的禁止行为
-/
def check_539e7d7ce588_13 : Rule :=
  ⟨"公共场所和公共设施用字", "本分句依上下文确定的适用主体", "", "单独使用外国文字或者汉语拼音", .ban⟩
theorem rule_539e7d7ce588_13 (e : Evidence) :
    review check_539e7d7ce588_13 e = outcome check_539e7d7ce588_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_539e7d7ce588_13.context = .yes ∧ e.party check_539e7d7ce588_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_539e7d7ce588_13.action = .yes ∧ qualification check_539e7d7ce588_13 e = .yes :=
  review_iff check_539e7d7ce588_13 e
example : tests check_539e7d7ce588_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第十九条（节选）　表彰奖励应当公开进行，
首项明确行为的履行义务
-/
def check_17d1838a5481_19 : Rule :=
  ⟨"表彰奖励", "本分句依上下文确定的适用主体", "", "公开进行", .duty⟩
theorem rule_17d1838a5481_19 (e : Evidence) :
    review check_17d1838a5481_19 e = outcome check_17d1838a5481_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_17d1838a5481_19.context = .yes ∧ e.party check_17d1838a5481_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17d1838a5481_19.action = .yes ∧ qualification check_17d1838a5481_19 e = .yes :=
  review_iff check_17d1838a5481_19 e
example : tests check_17d1838a5481_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第二十七条（节选）　生产经营单位进行危险作业时，应当遵守法律法规、国家和行业危险作业管理标准以及本单位的危险作业管理制度，
首项明确行为的履行义务
-/
def check_2c9bd9d35166_27 : Rule :=
  ⟨"生产经营单位进行危险作业时，", "本分句依上下文确定的适用主体", "", "遵守法律法规、国家和行业危险作业管理标准以及本单位的危险作业管理制度", .duty⟩
theorem rule_2c9bd9d35166_27 (e : Evidence) :
    review check_2c9bd9d35166_27 e = outcome check_2c9bd9d35166_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_27.context = .yes ∧ e.party check_2c9bd9d35166_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_27.action = .yes ∧ qualification check_2c9bd9d35166_27 e = .yes :=
  review_iff check_2c9bd9d35166_27 e
example : tests check_2c9bd9d35166_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三条（节选）　工会应当遵守和维护宪法，
首项明确行为的履行义务
-/
def check_78619d819541_3 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "遵守和维护宪法", .duty⟩
theorem rule_78619d819541_3 (e : Evidence) :
    review check_78619d819541_3 e = outcome check_78619d819541_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_78619d819541_3.context = .yes ∧ e.party check_78619d819541_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78619d819541_3.action = .yes ∧ qualification check_78619d819541_3 e = .yes :=
  review_iff check_78619d819541_3 e
example : tests check_78619d819541_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十五条（节选）　工会发现企业违章指挥、强令工人冒险作业，或者生产过程中发现明显重大事故隐患和职业危害，有权提出解决的建议，
首项明确行为的行使权利
-/
def check_78619d819541_25 : Rule :=
  ⟨"工会发现企业违章指挥、强令工人冒险作业，或者生产过程中发现明显重大事故隐患和职业危害，", "本分句依上下文确定的适用主体", "", "提出解决的建议", .right⟩
theorem rule_78619d819541_25 (e : Evidence) :
    review check_78619d819541_25 e = outcome check_78619d819541_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_78619d819541_25.context = .yes ∧ e.party check_78619d819541_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78619d819541_25.action = .yes ∧ qualification check_78619d819541_25 e = .yes :=
  review_iff check_78619d819541_25 e
example : tests check_78619d819541_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十一条（节选）　工会对侵犯职工合法权益的问题进行调查时，有关单位及个人应当予以协助，
首项明确行为的履行义务
-/
def check_78619d819541_31 : Rule :=
  ⟨"工会对侵犯职工合法权益的问题进行调查时", "有关单位及个人", "", "予以协助", .duty⟩
theorem rule_78619d819541_31 (e : Evidence) :
    review check_78619d819541_31 e = outcome check_78619d819541_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_78619d819541_31.context = .yes ∧ e.party check_78619d819541_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78619d819541_31.action = .yes ∧ qualification check_78619d819541_31 e = .yes :=
  review_iff check_78619d819541_31 e
example : tests check_78619d819541_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十七条（节选）　公安机关、人民检察院、人民法院应当与其他有关政府部门、人民团体、社会组织互相配合，
首项明确行为的履行义务
-/
def check_48f5db816f89_77 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、人民检察院、人民法院", "", "与其他有关政府部门、人民团体、社会组织互相配合", .duty⟩
theorem rule_48f5db816f89_77 (e : Evidence) :
    review check_48f5db816f89_77 e = outcome check_48f5db816f89_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f5db816f89_77.context = .yes ∧ e.party check_48f5db816f89_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f5db816f89_77.action = .yes ∧ qualification check_48f5db816f89_77 e = .yes :=
  review_iff check_48f5db816f89_77 e
example : tests check_48f5db816f89_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第二十条（节选）　县级以上人民政府应当建立健全森林防火责任体系、工作机制，
首项明确行为的履行义务
-/
def check_f705b04fed9c_20 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立健全森林防火责任体系、工作机制", .duty⟩
theorem rule_f705b04fed9c_20 (e : Evidence) :
    review check_f705b04fed9c_20 e = outcome check_f705b04fed9c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f705b04fed9c_20.context = .yes ∧ e.party check_f705b04fed9c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f705b04fed9c_20.action = .yes ∧ qualification check_f705b04fed9c_20 e = .yes :=
  review_iff check_f705b04fed9c_20 e
example : tests check_f705b04fed9c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十六条（节选）　矿山企业必须为井下作业人员和在露天从事危险性较大工作的人员办理工伤保险，
首项明确行为的履行义务
-/
def check_921601252106_16 : Rule :=
  ⟨"本条适用范围与共同条件", "矿山企业", "", "为井下作业人员和在露天从事危险性较大工作的人员办理工伤保险", .duty⟩
theorem rule_921601252106_16 (e : Evidence) :
    review check_921601252106_16 e = outcome check_921601252106_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_921601252106_16.context = .yes ∧ e.party check_921601252106_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_921601252106_16.action = .yes ∧ qualification check_921601252106_16 e = .yes :=
  review_iff check_921601252106_16 e
example : tests check_921601252106_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十三条（节选）　县级以上人民政府兵役机关和教育、人社部门以及共青团，应当指导本行政区域内普通高等学校、技师学院和高级技工学校开展兵员预征预储工作，
首项明确行为的履行义务
-/
def check_f9888a05829f_13 : Rule :=
  ⟨"县级以上人民政府兵役机关和教育、人社部门以及共青团，", "本分句依上下文确定的适用主体", "", "指导本行政区域内普通高等学校、技师学院和高级技工学校开展兵员预征预储工作", .duty⟩
theorem rule_f9888a05829f_13 (e : Evidence) :
    review check_f9888a05829f_13 e = outcome check_f9888a05829f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_13.context = .yes ∧ e.party check_f9888a05829f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_13.action = .yes ∧ qualification check_f9888a05829f_13 e = .yes :=
  review_iff check_f9888a05829f_13 e
example : tests check_f9888a05829f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门应当采取措施推动数字领域的关键核心技术攻关，
首项明确行为的履行义务
-/
def check_178da1c14f8d_49 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "采取措施推动数字领域的关键核心技术攻关", .duty⟩
theorem rule_178da1c14f8d_49 (e : Evidence) :
    review check_178da1c14f8d_49 e = outcome check_178da1c14f8d_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_178da1c14f8d_49.context = .yes ∧ e.party check_178da1c14f8d_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_178da1c14f8d_49.action = .yes ∧ qualification check_178da1c14f8d_49 e = .yes :=
  review_iff check_178da1c14f8d_49 e
example : tests check_178da1c14f8d_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十四条（节选）　公民应当维护社区文明，
首项明确行为的履行义务
-/
def check_7b990d1ddba2_14 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "维护社区文明", .duty⟩
theorem rule_7b990d1ddba2_14 (e : Evidence) :
    review check_7b990d1ddba2_14 e = outcome check_7b990d1ddba2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b990d1ddba2_14.context = .yes ∧ e.party check_7b990d1ddba2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b990d1ddba2_14.action = .yes ∧ qualification check_7b990d1ddba2_14 e = .yes :=
  review_iff check_7b990d1ddba2_14 e
example : tests check_7b990d1ddba2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十八条（节选）　公民应当自觉增强生态保护和公共卫生安全意识，
首项明确行为的履行义务
-/
def check_7b990d1ddba2_18 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "自觉增强生态保护和公共卫生安全意识", .duty⟩
theorem rule_7b990d1ddba2_18 (e : Evidence) :
    review check_7b990d1ddba2_18 e = outcome check_7b990d1ddba2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b990d1ddba2_18.context = .yes ∧ e.party check_7b990d1ddba2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b990d1ddba2_18.action = .yes ∧ qualification check_7b990d1ddba2_18 e = .yes :=
  review_iff check_7b990d1ddba2_18 e
example : tests check_7b990d1ddba2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十六条（节选）　不可移动文物的所有人或者使用人应当履行消防安全责任，
首项明确行为的履行义务
-/
def check_a7cee6142817_16 : Rule :=
  ⟨"不可移动文物的所有人或者使用人", "本分句依上下文确定的适用主体", "", "履行消防安全责任", .duty⟩
theorem rule_a7cee6142817_16 (e : Evidence) :
    review check_a7cee6142817_16 e = outcome check_a7cee6142817_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7cee6142817_16.context = .yes ∧ e.party check_a7cee6142817_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7cee6142817_16.action = .yes ∧ qualification check_a7cee6142817_16 e = .yes :=
  review_iff check_a7cee6142817_16 e
example : tests check_a7cee6142817_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十八条（节选）　兴建工程需要占用、通过水利工程设施，影响水利工程设施正常运行的，建设单位应当采取相应的补救措施，
首项明确行为的履行义务
-/
def check_a3309b8c371f_18 : Rule :=
  ⟨"兴建工程需要占用、通过水利工程设施，影响水利工程设施正常运行的", "建设单位", "", "采取相应的补救措施", .duty⟩
theorem rule_a3309b8c371f_18 (e : Evidence) :
    review check_a3309b8c371f_18 e = outcome check_a3309b8c371f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3309b8c371f_18.context = .yes ∧ e.party check_a3309b8c371f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3309b8c371f_18.action = .yes ∧ qualification check_a3309b8c371f_18 e = .yes :=
  review_iff check_a3309b8c371f_18 e
example : tests check_a3309b8c371f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第二十七条（节选）　船舶应当经交通运输主管部门依法登记，
首项明确行为的履行义务
-/
def check_644bd831af48_27 : Rule :=
  ⟨"船舶", "本分句依上下文确定的适用主体", "", "经交通运输主管部门依法登记", .duty⟩
theorem rule_644bd831af48_27 (e : Evidence) :
    review check_644bd831af48_27 e = outcome check_644bd831af48_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_644bd831af48_27.context = .yes ∧ e.party check_644bd831af48_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_644bd831af48_27.action = .yes ∧ qualification check_644bd831af48_27 e = .yes :=
  review_iff check_644bd831af48_27 e
example : tests check_644bd831af48_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十一条（节选）　供水单位、涉水产品以及现制现售饮用水生产经营者应当组织从业人员每年进行一次健康体检，
首项明确行为的履行义务
-/
def check_793aa82f8cb6_21 : Rule :=
  ⟨"本条适用范围与共同条件", "供水单位、涉水产品以及现制现售饮用水生产经营者", "", "组织从业人员每年进行一次健康体检", .duty⟩
theorem rule_793aa82f8cb6_21 (e : Evidence) :
    review check_793aa82f8cb6_21 e = outcome check_793aa82f8cb6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_793aa82f8cb6_21.context = .yes ∧ e.party check_793aa82f8cb6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793aa82f8cb6_21.action = .yes ∧ qualification check_793aa82f8cb6_21 e = .yes :=
  review_iff check_793aa82f8cb6_21 e
example : tests check_793aa82f8cb6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第十八条（节选）　县级以上人民政府应当组织公安、农业农村、自然资源、林草等部门以及乡（镇）人民政府、街道办事处加强巡查，
首项明确行为的履行义务
-/
def check_1856cfe5cbc9_18 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织公安、农业农村、自然资源、林草等部门以及乡（镇）人民政府、街道办事处加强巡查", .duty⟩
theorem rule_1856cfe5cbc9_18 (e : Evidence) :
    review check_1856cfe5cbc9_18 e = outcome check_1856cfe5cbc9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1856cfe5cbc9_18.context = .yes ∧ e.party check_1856cfe5cbc9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1856cfe5cbc9_18.action = .yes ∧ qualification check_1856cfe5cbc9_18 e = .yes :=
  review_iff check_1856cfe5cbc9_18 e
example : tests check_1856cfe5cbc9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第四十六条（节选）　省人民政府及其有关部门应当加强与国家战略科技力量的合作，
首项明确行为的履行义务
-/
def check_f2dfcc3c08bb_46 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府及其有关部门", "", "加强与国家战略科技力量的合作", .duty⟩
theorem rule_f2dfcc3c08bb_46 (e : Evidence) :
    review check_f2dfcc3c08bb_46 e = outcome check_f2dfcc3c08bb_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2dfcc3c08bb_46.context = .yes ∧ e.party check_f2dfcc3c08bb_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2dfcc3c08bb_46.action = .yes ∧ qualification check_f2dfcc3c08bb_46 e = .yes :=
  review_iff check_f2dfcc3c08bb_46 e
example : tests check_f2dfcc3c08bb_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第四十八条（节选）　省人民政府及其有关部门应当加强与“一带一路”共建国家科技创新合作交流，
首项明确行为的履行义务
-/
def check_f2dfcc3c08bb_48 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府及其有关部门", "", "加强与“一带一路”共建国家科技创新合作交流", .duty⟩
theorem rule_f2dfcc3c08bb_48 (e : Evidence) :
    review check_f2dfcc3c08bb_48 e = outcome check_f2dfcc3c08bb_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2dfcc3c08bb_48.context = .yes ∧ e.party check_f2dfcc3c08bb_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2dfcc3c08bb_48.action = .yes ∧ qualification check_f2dfcc3c08bb_48 e = .yes :=
  review_iff check_f2dfcc3c08bb_48 e
example : tests check_f2dfcc3c08bb_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第六十二条（节选）　机动车载人不得超过核定的人数，
首项明确行为的禁止行为
-/
def check_00d78b626194_62 : Rule :=
  ⟨"机动车载人", "本分句依上下文确定的适用主体", "", "超过核定的人数", .ban⟩
theorem rule_00d78b626194_62 (e : Evidence) :
    review check_00d78b626194_62 e = outcome check_00d78b626194_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_62.context = .yes ∧ e.party check_00d78b626194_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_62.action = .yes ∧ qualification check_00d78b626194_62 e = .yes :=
  review_iff check_00d78b626194_62 e
example : tests check_00d78b626194_62 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十四条（节选）　乡镇、街道、社区、工业园区的总工会、工会联合会或者行业工会组织，应当依法代表职工与同级的企业联合会、行业协会或者其他企业组织，
首项明确行为的履行义务
-/
def check_b260650b176f_34 : Rule :=
  ⟨"乡镇、街道、社区、工业园区的总工会、工会联合会或者行业工会组织，", "本分句依上下文确定的适用主体", "依法", "代表职工与同级的企业联合会、行业协会或者其他企业组织", .duty⟩
theorem rule_b260650b176f_34 (e : Evidence) :
    review check_b260650b176f_34 e = outcome check_b260650b176f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b260650b176f_34.context = .yes ∧ e.party check_b260650b176f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b260650b176f_34.action = .yes ∧ qualification check_b260650b176f_34 e = .yes :=
  review_iff check_b260650b176f_34 e
example : tests check_b260650b176f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第三十条（节选）　风景名胜区内居民住宅建设的选址定点和建筑设计、施工方案，应当经风景名胜区管理机构审核，
首项明确行为的履行义务
-/
def check_32153ea0e1b6_30 : Rule :=
  ⟨"风景名胜区内居民住宅建设的选址定点和建筑设计、施工方案，", "本分句依上下文确定的适用主体", "", "经风景名胜区管理机构审核", .duty⟩
theorem rule_32153ea0e1b6_30 (e : Evidence) :
    review check_32153ea0e1b6_30 e = outcome check_32153ea0e1b6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_32153ea0e1b6_30.context = .yes ∧ e.party check_32153ea0e1b6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32153ea0e1b6_30.action = .yes ∧ qualification check_32153ea0e1b6_30 e = .yes :=
  review_iff check_32153ea0e1b6_30 e
example : tests check_32153ea0e1b6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第三十三条（节选）　本条例在祁连山国家公园体制改革中有不适应的条款，可以由省人民政府提出，
首项明确行为的选择办理
-/
def check_1e1f4e18ed9e_33 : Rule :=
  ⟨"本条例在祁连山国家公园体制改革中有不适应的条款，", "本分句依上下文确定的适用主体", "", "由省人民政府提出", .choice⟩
theorem rule_1e1f4e18ed9e_33 (e : Evidence) :
    review check_1e1f4e18ed9e_33 e = outcome check_1e1f4e18ed9e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e1f4e18ed9e_33.context = .yes ∧ e.party check_1e1f4e18ed9e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e1f4e18ed9e_33.action = .yes ∧ qualification check_1e1f4e18ed9e_33 e = .yes :=
  review_iff check_1e1f4e18ed9e_33 e
example : tests check_1e1f4e18ed9e_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
