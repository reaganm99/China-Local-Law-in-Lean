import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十六条（节选）　县级以上人民政府应当组织有关部门通过政府购买服务、自建专用仓库等方式，
首项明确行为的履行义务
-/
def check_15bfaf706842_26 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织有关部门通过政府购买服务、自建专用仓库等方式", .duty⟩
theorem rule_15bfaf706842_26 (e : Evidence) :
    review check_15bfaf706842_26 e = outcome check_15bfaf706842_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_15bfaf706842_26.context = .yes ∧ e.party check_15bfaf706842_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15bfaf706842_26.action = .yes ∧ qualification check_15bfaf706842_26 e = .yes :=
  review_iff check_15bfaf706842_26 e
example : tests check_15bfaf706842_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十九条（节选）　年检不合格的，应当立即进行检修，
首项明确行为的履行义务
-/
def check_15bfaf706842_29 : Rule :=
  ⟨"年检不合格的，", "本分句依上下文确定的适用主体", "立即", "进行检修", .duty⟩
theorem rule_15bfaf706842_29 (e : Evidence) :
    review check_15bfaf706842_29 e = outcome check_15bfaf706842_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_15bfaf706842_29.context = .yes ∧ e.party check_15bfaf706842_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15bfaf706842_29.action = .yes ∧ qualification check_15bfaf706842_29 e = .yes :=
  review_iff check_15bfaf706842_29 e
example : tests check_15bfaf706842_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第二十一条（节选）　城镇集体企业职工代表大会有权选举和罢免企业高级管理人员，
首项明确行为的行使权利
-/
def check_fcd91a0acfee_21 : Rule :=
  ⟨"城镇集体企业职工代表大会", "本分句依上下文确定的适用主体", "", "选举和罢免企业高级管理人员", .right⟩
theorem rule_fcd91a0acfee_21 (e : Evidence) :
    review check_fcd91a0acfee_21 e = outcome check_fcd91a0acfee_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcd91a0acfee_21.context = .yes ∧ e.party check_fcd91a0acfee_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcd91a0acfee_21.action = .yes ∧ qualification check_fcd91a0acfee_21 e = .yes :=
  review_iff check_fcd91a0acfee_21 e
example : tests check_fcd91a0acfee_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第十条（节选）　对利用财政资金设立的具有市场应用前景、产业目标明确的科技项目，有关部门和管理机构应当发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用，
首项明确行为的履行义务
-/
def check_e048484a5eee_10 : Rule :=
  ⟨"对利用财政资金设立的具有市场应用前景、产业目标明确的科技项目", "有关部门和管理机构", "", "发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用", .duty⟩
theorem rule_e048484a5eee_10 (e : Evidence) :
    review check_e048484a5eee_10 e = outcome check_e048484a5eee_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e048484a5eee_10.context = .yes ∧ e.party check_e048484a5eee_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e048484a5eee_10.action = .yes ∧ qualification check_e048484a5eee_10 e = .yes :=
  review_iff check_e048484a5eee_10 e
example : tests check_e048484a5eee_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第十九条（节选）　种用、乳用动物和宠物应当符合国务院农业农村主管部门规定的健康标准，
首项明确行为的履行义务
-/
def check_25adf47f94ad_19 : Rule :=
  ⟨"种用、乳用动物和宠物", "本分句依上下文确定的适用主体", "", "符合国务院农业农村主管部门规定的健康标准", .duty⟩
theorem rule_25adf47f94ad_19 (e : Evidence) :
    review check_25adf47f94ad_19 e = outcome check_25adf47f94ad_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_25adf47f94ad_19.context = .yes ∧ e.party check_25adf47f94ad_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25adf47f94ad_19.action = .yes ∧ qualification check_25adf47f94ad_19 e = .yes :=
  review_iff check_25adf47f94ad_19 e
example : tests check_25adf47f94ad_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第二十一条（节选）　乡镇、街道应当充分利用社会治安综合治理工作机制，
首项明确行为的履行义务
-/
def check_056e36bc6b07_21 : Rule :=
  ⟨"乡镇、街道", "本分句依上下文确定的适用主体", "", "充分利用社会治安综合治理工作机制", .duty⟩
theorem rule_056e36bc6b07_21 (e : Evidence) :
    review check_056e36bc6b07_21 e = outcome check_056e36bc6b07_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_21.context = .yes ∧ e.party check_056e36bc6b07_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_21.action = .yes ∧ qualification check_056e36bc6b07_21 e = .yes :=
  review_iff check_056e36bc6b07_21 e
example : tests check_056e36bc6b07_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十六条（节选）　设区的市、县（市、区）人民政府应当单独或者依托救助管理机构至少设立一处临时庇护场所，
首项明确行为的履行义务
-/
def check_056e36bc6b07_36 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县（市、区）人民政府", "", "单独或者依托救助管理机构至少设立一处临时庇护场所", .duty⟩
theorem rule_056e36bc6b07_36 (e : Evidence) :
    review check_056e36bc6b07_36 e = outcome check_056e36bc6b07_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_36.context = .yes ∧ e.party check_056e36bc6b07_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_36.action = .yes ∧ qualification check_056e36bc6b07_36 e = .yes :=
  review_iff check_056e36bc6b07_36 e
example : tests check_056e36bc6b07_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三十六条（节选）　省、设区的市人民政府生态环境主管部门应当会同教育、科学技术、交通运输等部门，
首项明确行为的履行义务
-/
def check_0655d78b77ae_36 : Rule :=
  ⟨"本条适用范围与共同条件", "省、设区的市人民政府生态环境主管部门", "", "会同教育、科学技术、交通运输等部门", .duty⟩
theorem rule_0655d78b77ae_36 (e : Evidence) :
    review check_0655d78b77ae_36 e = outcome check_0655d78b77ae_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0655d78b77ae_36.context = .yes ∧ e.party check_0655d78b77ae_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0655d78b77ae_36.action = .yes ∧ qualification check_0655d78b77ae_36 e = .yes :=
  review_iff check_0655d78b77ae_36 e
example : tests check_0655d78b77ae_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第二十条（节选）　机关、团体和其他组织应当对本单位的人员进行维护国家安全和保密教育，
首项明确行为的履行义务
-/
def check_68e7e3060abe_20 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体和其他组织", "", "对本单位的人员进行维护国家安全和保密教育", .duty⟩
theorem rule_68e7e3060abe_20 (e : Evidence) :
    review check_68e7e3060abe_20 e = outcome check_68e7e3060abe_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_68e7e3060abe_20.context = .yes ∧ e.party check_68e7e3060abe_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68e7e3060abe_20.action = .yes ∧ qualification check_68e7e3060abe_20 e = .yes :=
  review_iff check_68e7e3060abe_20 e
example : tests check_68e7e3060abe_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第六十八条（节选）　任何单位和个人都有权对城乡规划的制定、实施提出意见建议，
首项明确行为的行使权利
-/
def check_7633544400d9_68 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "对城乡规划的制定、实施提出意见建议", .right⟩
theorem rule_7633544400d9_68 (e : Evidence) :
    review check_7633544400d9_68 e = outcome check_7633544400d9_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_7633544400d9_68.context = .yes ∧ e.party check_7633544400d9_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7633544400d9_68.action = .yes ∧ qualification check_7633544400d9_68 e = .yes :=
  review_iff check_7633544400d9_68 e
example : tests check_7633544400d9_68 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第六十二条（节选）　行政机关、人民调解组织、劳动人事争议仲裁机构、农村土地承包仲裁机构以及人民团体化解纠纷，不得向当事人收取任何费用，
首项明确行为的禁止行为
-/
def check_9c7edd3960be_62 : Rule :=
  ⟨"行政机关、人民调解组织、劳动人事争议仲裁机构、农村土地承包仲裁机构以及人民团体化解纠纷，", "本分句依上下文确定的适用主体", "", "向当事人收取任何费用", .ban⟩
theorem rule_9c7edd3960be_62 (e : Evidence) :
    review check_9c7edd3960be_62 e = outcome check_9c7edd3960be_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_62.context = .yes ∧ e.party check_9c7edd3960be_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_62.action = .yes ∧ qualification check_9c7edd3960be_62 e = .yes :=
  review_iff check_9c7edd3960be_62 e
example : tests check_9c7edd3960be_62 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十九条（节选）　幼儿园应当建立健全卫生保健制度，
首项明确行为的履行义务
-/
def check_1aa457435d95_39 : Rule :=
  ⟨"幼儿园", "本分句依上下文确定的适用主体", "", "建立健全卫生保健制度", .duty⟩
theorem rule_1aa457435d95_39 (e : Evidence) :
    review check_1aa457435d95_39 e = outcome check_1aa457435d95_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aa457435d95_39.context = .yes ∧ e.party check_1aa457435d95_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aa457435d95_39.action = .yes ∧ qualification check_1aa457435d95_39 e = .yes :=
  review_iff check_1aa457435d95_39 e
example : tests check_1aa457435d95_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第六十五条（节选）　任何单位和个人不得截留、挤占或者挪用学前教育经费，
首项明确行为的禁止行为
-/
def check_1aa457435d95_65 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "截留、挤占或者挪用学前教育经费", .ban⟩
theorem rule_1aa457435d95_65 (e : Evidence) :
    review check_1aa457435d95_65 e = outcome check_1aa457435d95_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aa457435d95_65.context = .yes ∧ e.party check_1aa457435d95_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aa457435d95_65.action = .yes ∧ qualification check_1aa457435d95_65 e = .yes :=
  review_iff check_1aa457435d95_65 e
example : tests check_1aa457435d95_65 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第三十二条（节选）　学校应当依法制定突发公共卫生事件应急预案，
首项明确行为的履行义务
-/
def check_a63d5fe1ef8c_32 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "依法", "制定突发公共卫生事件应急预案", .duty⟩
theorem rule_a63d5fe1ef8c_32 (e : Evidence) :
    review check_a63d5fe1ef8c_32 e = outcome check_a63d5fe1ef8c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a63d5fe1ef8c_32.context = .yes ∧ e.party check_a63d5fe1ef8c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a63d5fe1ef8c_32.action = .yes ∧ qualification check_a63d5fe1ef8c_32 e = .yes :=
  review_iff check_a63d5fe1ef8c_32 e
example : tests check_a63d5fe1ef8c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第三十八条（节选）　各级人民政府和教育、体育、人力资源社会保障等部门可以采取政府购买服务的方式，
首项明确行为的选择办理
-/
def check_a63d5fe1ef8c_38 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和教育、体育、人力资源社会保障等部门", "", "采取政府购买服务的方式", .choice⟩
theorem rule_a63d5fe1ef8c_38 (e : Evidence) :
    review check_a63d5fe1ef8c_38 e = outcome check_a63d5fe1ef8c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a63d5fe1ef8c_38.context = .yes ∧ e.party check_a63d5fe1ef8c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a63d5fe1ef8c_38.action = .yes ∧ qualification check_a63d5fe1ef8c_38 e = .yes :=
  review_iff check_a63d5fe1ef8c_38 e
example : tests check_a63d5fe1ef8c_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十四条（节选）　凡以普通话为工作语言的岗位，在招考工作人员时应当进行普通话水平测试，
首项明确行为的履行义务
-/
def check_2bb3173de388_14 : Rule :=
  ⟨"凡以普通话为工作语言的岗位，在招考工作人员时", "本分句依上下文确定的适用主体", "", "进行普通话水平测试", .duty⟩
theorem rule_2bb3173de388_14 (e : Evidence) :
    review check_2bb3173de388_14 e = outcome check_2bb3173de388_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bb3173de388_14.context = .yes ∧ e.party check_2bb3173de388_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bb3173de388_14.action = .yes ∧ qualification check_2bb3173de388_14 e = .yes :=
  review_iff check_2bb3173de388_14 e
example : tests check_2bb3173de388_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十二条（节选）　取得《采矿许可证》的集体矿山企业和个体采矿者应当按照批准的设计施工建设，
首项明确行为的履行义务
-/
def check_79f283f17670_12 : Rule :=
  ⟨"取得《采矿许可证》的集体矿山企业和个体采矿者", "本分句依上下文确定的适用主体", "", "按照批准的设计施工建设", .duty⟩
theorem rule_79f283f17670_12 (e : Evidence) :
    review check_79f283f17670_12 e = outcome check_79f283f17670_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_79f283f17670_12.context = .yes ∧ e.party check_79f283f17670_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79f283f17670_12.action = .yes ∧ qualification check_79f283f17670_12 e = .yes :=
  review_iff check_79f283f17670_12 e
example : tests check_79f283f17670_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第七条（节选）　举行集会、游行、示威必须依法向主管机关提出申请，
首项明确行为的履行义务
-/
def check_97c81e100efc_7 : Rule :=
  ⟨"举行集会、游行、示威", "本分句依上下文确定的适用主体", "依法", "向主管机关提出申请", .duty⟩
theorem rule_97c81e100efc_7 (e : Evidence) :
    review check_97c81e100efc_7 e = outcome check_97c81e100efc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_97c81e100efc_7.context = .yes ∧ e.party check_97c81e100efc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97c81e100efc_7.action = .yes ∧ qualification check_97c81e100efc_7 e = .yes :=
  review_iff check_97c81e100efc_7 e
example : tests check_97c81e100efc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十七条（节选）　审计机关依法进行审计监督，需要相关部门、单位提供有关资料和数据的，有关部门、单位应当予以配合，
首项明确行为的履行义务
-/
def check_a35c85e95ada_27 : Rule :=
  ⟨"审计机关依法进行审计监督，需要相关部门、单位提供有关资料和数据的", "有关部门、单位", "", "予以配合", .duty⟩
theorem rule_a35c85e95ada_27 (e : Evidence) :
    review check_a35c85e95ada_27 e = outcome check_a35c85e95ada_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a35c85e95ada_27.context = .yes ∧ e.party check_a35c85e95ada_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a35c85e95ada_27.action = .yes ∧ qualification check_a35c85e95ada_27 e = .yes :=
  review_iff check_a35c85e95ada_27 e
example : tests check_a35c85e95ada_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十二条（节选）　学校、幼儿园应当与未成年人的父母或者其他监护人加强沟通，
首项明确行为的履行义务
-/
def check_472da91e071c_32 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "与未成年人的父母或者其他监护人加强沟通", .duty⟩
theorem rule_472da91e071c_32 (e : Evidence) :
    review check_472da91e071c_32 e = outcome check_472da91e071c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_472da91e071c_32.context = .yes ∧ e.party check_472da91e071c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_472da91e071c_32.action = .yes ∧ qualification check_472da91e071c_32 e = .yes :=
  review_iff check_472da91e071c_32 e
example : tests check_472da91e071c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第十七条（节选）　职工、用人单位不愿协商或者协商不成的，工会劳动法律监督委员会应当向同级工会或者上一级工会劳动法律监督委员会报告，
首项明确行为的履行义务
-/
def check_6d6846166020_17 : Rule :=
  ⟨"职工、用人单位不愿协商或者协商不成的", "工会劳动法律监督委员会", "", "向同级工会或者上一级工会劳动法律监督委员会报告", .duty⟩
theorem rule_6d6846166020_17 (e : Evidence) :
    review check_6d6846166020_17 e = outcome check_6d6846166020_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d6846166020_17.context = .yes ∧ e.party check_6d6846166020_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d6846166020_17.action = .yes ∧ qualification check_6d6846166020_17 e = .yes :=
  review_iff check_6d6846166020_17 e
example : tests check_6d6846166020_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十一条（节选）　县级以上人民政府及其有关部门应当健全困境未成年人基本生活分类保障制度，
首项明确行为的履行义务
-/
def check_bb709dcc5de3_61 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "健全困境未成年人基本生活分类保障制度", .duty⟩
theorem rule_bb709dcc5de3_61 (e : Evidence) :
    review check_bb709dcc5de3_61 e = outcome check_bb709dcc5de3_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb709dcc5de3_61.context = .yes ∧ e.party check_bb709dcc5de3_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb709dcc5de3_61.action = .yes ∧ qualification check_bb709dcc5de3_61 e = .yes :=
  review_iff check_bb709dcc5de3_61 e
example : tests check_bb709dcc5de3_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第四条（节选）　省以及沿海地区设区的市、县（市、区）人民政府应当加强对沿海船舶边防治安管理工作的领导，
首项明确行为的履行义务
-/
def check_a3551adf0959_4 : Rule :=
  ⟨"本条适用范围与共同条件", "省以及沿海地区设区的市、县（市、区）人民政府", "", "加强对沿海船舶边防治安管理工作的领导", .duty⟩
theorem rule_a3551adf0959_4 (e : Evidence) :
    review check_a3551adf0959_4 e = outcome check_a3551adf0959_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3551adf0959_4.context = .yes ∧ e.party check_a3551adf0959_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3551adf0959_4.action = .yes ∧ qualification check_a3551adf0959_4 e = .yes :=
  review_iff check_a3551adf0959_4 e
example : tests check_a3551adf0959_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第三十一条（节选）　因政府组织实施的公共事业、重大基础设施建设等公共利益或者国家安全的需要，原批准用海的人民政府可以依法收回海域使用权，
首项明确行为的选择办理
-/
def check_26f07fd0c6c7_31 : Rule :=
  ⟨"因政府组织实施的公共事业、重大基础设施建设等公共利益或者国家安全的需要", "原批准用海的人民政府", "依法", "收回海域使用权", .choice⟩
theorem rule_26f07fd0c6c7_31 (e : Evidence) :
    review check_26f07fd0c6c7_31 e = outcome check_26f07fd0c6c7_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_26f07fd0c6c7_31.context = .yes ∧ e.party check_26f07fd0c6c7_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26f07fd0c6c7_31.action = .yes ∧ qualification check_26f07fd0c6c7_31 e = .yes :=
  review_iff check_26f07fd0c6c7_31 e
example : tests check_26f07fd0c6c7_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第三十三条（节选）　经营者向购买商品或者接受服务的消费者提供奖品、赠品或者免费服务，应当保证质量，
首项明确行为的履行义务
-/
def check_4ff885f9e29d_33 : Rule :=
  ⟨"经营者向购买商品或者接受服务的消费者提供奖品、赠品或者免费服务，", "本分句依上下文确定的适用主体", "", "保证质量", .duty⟩
theorem rule_4ff885f9e29d_33 (e : Evidence) :
    review check_4ff885f9e29d_33 e = outcome check_4ff885f9e29d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff885f9e29d_33.context = .yes ∧ e.party check_4ff885f9e29d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff885f9e29d_33.action = .yes ∧ qualification check_4ff885f9e29d_33 e = .yes :=
  review_iff check_4ff885f9e29d_33 e
example : tests check_4ff885f9e29d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十九条（节选）　单位应当根据实际制定灭火和应急疏散预案，
首项明确行为的履行义务
-/
def check_ca9dd422bfcd_29 : Rule :=
  ⟨"本条适用范围与共同条件", "单位", "", "根据实际制定灭火和应急疏散预案", .duty⟩
theorem rule_ca9dd422bfcd_29 (e : Evidence) :
    review check_ca9dd422bfcd_29 e = outcome check_ca9dd422bfcd_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_29.context = .yes ∧ e.party check_ca9dd422bfcd_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_29.action = .yes ∧ qualification check_ca9dd422bfcd_29 e = .yes :=
  review_iff check_ca9dd422bfcd_29 e
example : tests check_ca9dd422bfcd_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十三条（节选）　利用村民自建住宅从事生产加工、住宿、餐饮等家庭生产经营活动的，应当落实居住区与生产经营区防火分隔、安全疏散等消防安全措施，
首项明确行为的履行义务
-/
def check_ca9dd422bfcd_33 : Rule :=
  ⟨"利用村民自建住宅从事生产加工、住宿、餐饮等家庭生产经营活动的，", "本分句依上下文确定的适用主体", "", "落实居住区与生产经营区防火分隔、安全疏散等消防安全措施", .duty⟩
theorem rule_ca9dd422bfcd_33 (e : Evidence) :
    review check_ca9dd422bfcd_33 e = outcome check_ca9dd422bfcd_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_33.context = .yes ∧ e.party check_ca9dd422bfcd_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_33.action = .yes ∧ qualification check_ca9dd422bfcd_33 e = .yes :=
  review_iff check_ca9dd422bfcd_33 e
example : tests check_ca9dd422bfcd_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第十四条（节选）　建设港口设施使用港口岸线的，应当向所在地设区的市人民政府交通港口管理部门提出书面申请，
首项明确行为的履行义务
-/
def check_4d5da570eeed_14 : Rule :=
  ⟨"建设港口设施使用港口岸线的，", "本分句依上下文确定的适用主体", "", "向所在地设区的市人民政府交通港口管理部门提出书面申请", .duty⟩
theorem rule_4d5da570eeed_14 (e : Evidence) :
    review check_4d5da570eeed_14 e = outcome check_4d5da570eeed_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_14.context = .yes ∧ e.party check_4d5da570eeed_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_14.action = .yes ∧ qualification check_4d5da570eeed_14 e = .yes :=
  review_iff check_4d5da570eeed_14 e
example : tests check_4d5da570eeed_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第五十二条（节选）　交通港口管理部门应当建立健全港口监督检查制度，
首项明确行为的履行义务
-/
def check_4d5da570eeed_52 : Rule :=
  ⟨"本条适用范围与共同条件", "交通港口管理部门", "", "建立健全港口监督检查制度", .duty⟩
theorem rule_4d5da570eeed_52 (e : Evidence) :
    review check_4d5da570eeed_52 e = outcome check_4d5da570eeed_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_52.context = .yes ∧ e.party check_4d5da570eeed_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_52.action = .yes ∧ qualification check_4d5da570eeed_52 e = .yes :=
  review_iff check_4d5da570eeed_52 e
example : tests check_4d5da570eeed_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第四条（节选）　各级人民政府应当加强对爱国卫生工作的领导，
首项明确行为的履行义务
-/
def check_ed99be269c28_4 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "加强对爱国卫生工作的领导", .duty⟩
theorem rule_ed99be269c28_4 (e : Evidence) :
    review check_ed99be269c28_4 e = outcome check_ed99be269c28_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed99be269c28_4.context = .yes ∧ e.party check_ed99be269c28_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed99be269c28_4.action = .yes ∧ qualification check_ed99be269c28_4 e = .yes :=
  review_iff check_ed99be269c28_4 e
example : tests check_ed99be269c28_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第二十一条（节选）　有关县级以上人民政府应当组织生态环境、自然资源、农业农村、卫生健康、海洋、林业等部门，
首项明确行为的履行义务
-/
def check_94236d90bf1d_21 : Rule :=
  ⟨"本条适用范围与共同条件", "有关县级以上人民政府", "", "组织生态环境、自然资源、农业农村、卫生健康、海洋、林业等部门", .duty⟩
theorem rule_94236d90bf1d_21 (e : Evidence) :
    review check_94236d90bf1d_21 e = outcome check_94236d90bf1d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_94236d90bf1d_21.context = .yes ∧ e.party check_94236d90bf1d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94236d90bf1d_21.action = .yes ∧ qualification check_94236d90bf1d_21 e = .yes :=
  review_iff check_94236d90bf1d_21 e
example : tests check_94236d90bf1d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第二十八条（节选）　县级以上人民政府生态环境、自然资源、农业农村、卫生健康、海洋、林业等部门，应当加强对生物资源的发掘、整理、检测、筛选和性状评价，
首项明确行为的履行义务
-/
def check_94236d90bf1d_28 : Rule :=
  ⟨"县级以上人民政府生态环境、自然资源、农业农村、卫生健康、海洋、林业等部门，", "本分句依上下文确定的适用主体", "", "加强对生物资源的发掘、整理、检测、筛选和性状评价", .duty⟩
theorem rule_94236d90bf1d_28 (e : Evidence) :
    review check_94236d90bf1d_28 e = outcome check_94236d90bf1d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_94236d90bf1d_28.context = .yes ∧ e.party check_94236d90bf1d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94236d90bf1d_28.action = .yes ∧ qualification check_94236d90bf1d_28 e = .yes :=
  review_iff check_94236d90bf1d_28 e
example : tests check_94236d90bf1d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第十七条（节选）　娱乐场所和旅馆、洗浴、茶馆、酒吧、会所、互联网上网服务等场所的经营者，应当在显著位置设立禁毒警示标识，
首项明确行为的履行义务
-/
def check_6858842852fa_17 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、茶馆、酒吧、会所、互联网上网服务等场所的经营者，", "本分句依上下文确定的适用主体", "", "在显著位置设立禁毒警示标识", .duty⟩
theorem rule_6858842852fa_17 (e : Evidence) :
    review check_6858842852fa_17 e = outcome check_6858842852fa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_17.context = .yes ∧ e.party check_6858842852fa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_17.action = .yes ∧ qualification check_6858842852fa_17 e = .yes :=
  review_iff check_6858842852fa_17 e
example : tests check_6858842852fa_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十一条（节选）　县级以上人民政府应当加强禁种宣传，
首项明确行为的履行义务
-/
def check_6858842852fa_21 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强禁种宣传", .duty⟩
theorem rule_6858842852fa_21 (e : Evidence) :
    review check_6858842852fa_21 e = outcome check_6858842852fa_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_21.context = .yes ∧ e.party check_6858842852fa_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_21.action = .yes ∧ qualification check_6858842852fa_21 e = .yes :=
  review_iff check_6858842852fa_21 e
example : tests check_6858842852fa_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十八条（节选）　物流运营单位应当实行运输、寄递客户身份、物品信息登记制度，
首项明确行为的履行义务
-/
def check_6858842852fa_28 : Rule :=
  ⟨"本条适用范围与共同条件", "物流运营单位", "", "实行运输、寄递客户身份、物品信息登记制度", .duty⟩
theorem rule_6858842852fa_28 (e : Evidence) :
    review check_6858842852fa_28 e = outcome check_6858842852fa_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_28.context = .yes ∧ e.party check_6858842852fa_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_28.action = .yes ∧ qualification check_6858842852fa_28 e = .yes :=
  review_iff check_6858842852fa_28 e
example : tests check_6858842852fa_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第二十五条（节选）　县级以上人民政府应当创新和完善医防协同机制，
首项明确行为的履行义务
-/
def check_b3e14f148fa0_25 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "创新和完善医防协同机制", .duty⟩
theorem rule_b3e14f148fa0_25 (e : Evidence) :
    review check_b3e14f148fa0_25 e = outcome check_b3e14f148fa0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_25.context = .yes ∧ e.party check_b3e14f148fa0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_25.action = .yes ∧ qualification check_b3e14f148fa0_25 e = .yes :=
  review_iff check_b3e14f148fa0_25 e
example : tests check_b3e14f148fa0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第六十五条（节选）　县级以上人民政府应当加强突发事件演化机理研究，
首项明确行为的履行义务
-/
def check_b3e14f148fa0_65 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强突发事件演化机理研究", .duty⟩
theorem rule_b3e14f148fa0_65 (e : Evidence) :
    review check_b3e14f148fa0_65 e = outcome check_b3e14f148fa0_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_65.context = .yes ∧ e.party check_b3e14f148fa0_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_65.action = .yes ∧ qualification check_b3e14f148fa0_65 e = .yes :=
  review_iff check_b3e14f148fa0_65 e
example : tests check_b3e14f148fa0_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十四条（节选）　各级红十字会应当建立红十字人道救助体系，
首项明确行为的履行义务
-/
def check_4a2b9f1a077d_14 : Rule :=
  ⟨"各级红十字会", "本分句依上下文确定的适用主体", "", "建立红十字人道救助体系", .duty⟩
theorem rule_4a2b9f1a077d_14 (e : Evidence) :
    review check_4a2b9f1a077d_14 e = outcome check_4a2b9f1a077d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2b9f1a077d_14.context = .yes ∧ e.party check_4a2b9f1a077d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2b9f1a077d_14.action = .yes ∧ qualification check_4a2b9f1a077d_14 e = .yes :=
  review_iff check_4a2b9f1a077d_14 e
example : tests check_4a2b9f1a077d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十六条（节选）　各级红十字会应当参与、推动无偿献血的宣传动员、志愿服务和奖励激励，
首项明确行为的履行义务
-/
def check_4a2b9f1a077d_16 : Rule :=
  ⟨"各级红十字会", "本分句依上下文确定的适用主体", "", "参与、推动无偿献血的宣传动员、志愿服务和奖励激励", .duty⟩
theorem rule_4a2b9f1a077d_16 (e : Evidence) :
    review check_4a2b9f1a077d_16 e = outcome check_4a2b9f1a077d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2b9f1a077d_16.context = .yes ∧ e.party check_4a2b9f1a077d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2b9f1a077d_16.action = .yes ∧ qualification check_4a2b9f1a077d_16 e = .yes :=
  review_iff check_4a2b9f1a077d_16 e
example : tests check_4a2b9f1a077d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第七条（节选）　用药人应当按照国家规定设立药事管理组织，
首项明确行为的履行义务
-/
def check_e5fa8420741b_7 : Rule :=
  ⟨"用药人", "本分句依上下文确定的适用主体", "", "按照国家规定设立药事管理组织", .duty⟩
theorem rule_e5fa8420741b_7 (e : Evidence) :
    review check_e5fa8420741b_7 e = outcome check_e5fa8420741b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_7.context = .yes ∧ e.party check_e5fa8420741b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_7.action = .yes ∧ qualification check_e5fa8420741b_7 e = .yes :=
  review_iff check_e5fa8420741b_7 e
example : tests check_e5fa8420741b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二十条（节选）　用药人应当配备依法经过资格认定的药师或者其他药学技术人员，
首项明确行为的履行义务
-/
def check_e5fa8420741b_20 : Rule :=
  ⟨"用药人", "本分句依上下文确定的适用主体", "", "配备依法经过资格认定的药师或者其他药学技术人员", .duty⟩
theorem rule_e5fa8420741b_20 (e : Evidence) :
    review check_e5fa8420741b_20 e = outcome check_e5fa8420741b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_20.context = .yes ∧ e.party check_e5fa8420741b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_20.action = .yes ∧ qualification check_e5fa8420741b_20 e = .yes :=
  review_iff check_e5fa8420741b_20 e
example : tests check_e5fa8420741b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第十一条（节选）　县级以上人民政府财政、发展改革、市场监督管理等部门依法对行政事业性收费实施监督检查时，收费单位应当予以配合，
首项明确行为的履行义务
-/
def check_31db93e940da_11 : Rule :=
  ⟨"县级以上人民政府财政、发展改革、市场监督管理等部门依法对行政事业性收费实施监督检查时", "收费单位", "", "予以配合", .duty⟩
theorem rule_31db93e940da_11 (e : Evidence) :
    review check_31db93e940da_11 e = outcome check_31db93e940da_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_31db93e940da_11.context = .yes ∧ e.party check_31db93e940da_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31db93e940da_11.action = .yes ∧ qualification check_31db93e940da_11 e = .yes :=
  review_iff check_31db93e940da_11 e
example : tests check_31db93e940da_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十四条（节选）　铁路运输企业应当在车站、列车等场所或者通过专业网站公告有关铁路安全管理规定、列车运营信息，
首项明确行为的履行义务
-/
def check_643007594580_44 : Rule :=
  ⟨"本条适用范围与共同条件", "铁路运输企业", "", "在车站、列车等场所或者通过专业网站公告有关铁路安全管理规定、列车运营信息", .duty⟩
theorem rule_643007594580_44 (e : Evidence) :
    review check_643007594580_44 e = outcome check_643007594580_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_643007594580_44.context = .yes ∧ e.party check_643007594580_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_643007594580_44.action = .yes ∧ qualification check_643007594580_44 e = .yes :=
  review_iff check_643007594580_44 e
example : tests check_643007594580_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三条（节选）　西海岸新区应当坚持新发展理念，
首项明确行为的履行义务
-/
def check_6408202c07ad_3 : Rule :=
  ⟨"西海岸新区", "本分句依上下文确定的适用主体", "", "坚持新发展理念", .duty⟩
theorem rule_6408202c07ad_3 (e : Evidence) :
    review check_6408202c07ad_3 e = outcome check_6408202c07ad_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6408202c07ad_3.context = .yes ∧ e.party check_6408202c07ad_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6408202c07ad_3.action = .yes ∧ qualification check_6408202c07ad_3 e = .yes :=
  review_iff check_6408202c07ad_3 e
example : tests check_6408202c07ad_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十三条（节选）　风景名胜区管理机构应当建立健全风景名胜资源保护管理制度，
首项明确行为的履行义务
-/
def check_9e65b85b63f3_23 : Rule :=
  ⟨"本条适用范围与共同条件", "风景名胜区管理机构", "", "建立健全风景名胜资源保护管理制度", .duty⟩
theorem rule_9e65b85b63f3_23 (e : Evidence) :
    review check_9e65b85b63f3_23 e = outcome check_9e65b85b63f3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e65b85b63f3_23.context = .yes ∧ e.party check_9e65b85b63f3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e65b85b63f3_23.action = .yes ∧ qualification check_9e65b85b63f3_23 e = .yes :=
  review_iff check_9e65b85b63f3_23 e
example : tests check_9e65b85b63f3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第四十二条（节选）　高速公路经营企业对拒缴、逃缴高速公路通行费的车辆有权采取必要措施限制其通行，
首项明确行为的行使权利
-/
def check_f7c97ebb36e0_42 : Rule :=
  ⟨"高速公路经营企业对拒缴、逃缴高速公路通行费的车辆", "本分句依上下文确定的适用主体", "", "采取必要措施限制其通行", .right⟩
theorem rule_f7c97ebb36e0_42 (e : Evidence) :
    review check_f7c97ebb36e0_42 e = outcome check_f7c97ebb36e0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c97ebb36e0_42.context = .yes ∧ e.party check_f7c97ebb36e0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c97ebb36e0_42.action = .yes ∧ qualification check_f7c97ebb36e0_42 e = .yes :=
  review_iff check_f7c97ebb36e0_42 e
example : tests check_f7c97ebb36e0_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
