import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四条（节选）　各片区发展应当坚持国家确定的功能定位，科学规划，差异化发展，通过招商引资、资金支持、土地开发利用等，引导生产要素向重点发展产业集聚。
适用语境与履行义务
-/
def check_c0adb6b0108b_4 : Rule :=
  ⟨"各片区发展", "各片区发展", "", "坚持国家确定的功能定位，科学规划，差异化发展，通过招商引资、资金支持、土地开发利用等，引导生产要素向重点发展产业集聚", .duty⟩
theorem rule_c0adb6b0108b_4 (e : Evidence) :
    review check_c0adb6b0108b_4 e = outcome check_c0adb6b0108b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_4.context = .yes ∧ e.party check_c0adb6b0108b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_4.action = .yes ∧ qualification check_c0adb6b0108b_4 e = .yes :=
  review_iff check_c0adb6b0108b_4 e
example : tests check_c0adb6b0108b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十二条（节选）　自治区和片区所在地设区的市应当支持各片区自主设置、调整工作机构，创新人事人才管理、绩效评价和薪酬制度，探索市场化运营模式和社会化管理模式。
适用语境与履行义务
-/
def check_c0adb6b0108b_12 : Rule :=
  ⟨"自治区和片区所在地设区的市", "自治区和片区所在地设区的市", "", "支持各片区自主设置、调整工作机构，创新人事人才管理、绩效评价和薪酬制度，探索市场化运营模式和社会化管理模式", .duty⟩
theorem rule_c0adb6b0108b_12 (e : Evidence) :
    review check_c0adb6b0108b_12 e = outcome check_c0adb6b0108b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_12.context = .yes ∧ e.party check_c0adb6b0108b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_12.action = .yes ∧ qualification check_c0adb6b0108b_12 e = .yes :=
  review_iff check_c0adb6b0108b_12 e
example : tests check_c0adb6b0108b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十四条（节选）　各片区应当为中央驻桂单位履行职责提供便利和协助。
适用语境与履行义务
-/
def check_c0adb6b0108b_14 : Rule :=
  ⟨"各片区", "各片区", "", "为中央驻桂单位履行职责提供便利和协助", .duty⟩
theorem rule_c0adb6b0108b_14 (e : Evidence) :
    review check_c0adb6b0108b_14 e = outcome check_c0adb6b0108b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_14.context = .yes ∧ e.party check_c0adb6b0108b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_14.action = .yes ∧ qualification check_c0adb6b0108b_14 e = .yes :=
  review_iff check_c0adb6b0108b_14 e
example : tests check_c0adb6b0108b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十五条（节选）　涉及片区经济管理的事项，片区管理机构可以直接报告、请示自治区人民政府及其有关职能部门。
适用语境与选择办理
-/
def check_c0adb6b0108b_15 : Rule :=
  ⟨"涉及片区经济管理的事项", "片区管理机构", "", "直接报告、请示自治区人民政府及其有关职能部门", .choice⟩
theorem rule_c0adb6b0108b_15 (e : Evidence) :
    review check_c0adb6b0108b_15 e = outcome check_c0adb6b0108b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_15.context = .yes ∧ e.party check_c0adb6b0108b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_15.action = .yes ∧ qualification check_c0adb6b0108b_15 e = .yes :=
  review_iff check_c0adb6b0108b_15 e
example : tests check_c0adb6b0108b_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十二条（节选）　自治区鼓励各片区财政管理模式创新，根据实际需要，片区可以实行特殊管理的一级财政体制。
适用语境与选择办理
-/
def check_c0adb6b0108b_52 : Rule :=
  ⟨"自治区鼓励各片区财政管理模式创新，根据实际需要", "片区", "", "实行特殊管理的一级财政体制", .choice⟩
theorem rule_c0adb6b0108b_52 (e : Evidence) :
    review check_c0adb6b0108b_52 e = outcome check_c0adb6b0108b_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_52.context = .yes ∧ e.party check_c0adb6b0108b_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_52.action = .yes ∧ qualification check_c0adb6b0108b_52 e = .yes :=
  review_iff check_c0adb6b0108b_52 e
example : tests check_c0adb6b0108b_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十一条（节选）　各片区管理机构应当加强对公用企事业单位运营的监督管理。
适用语境与履行义务
-/
def check_c0adb6b0108b_61 : Rule :=
  ⟨"各片区管理机构", "各片区管理机构", "", "加强对公用企事业单位运营的监督管理", .duty⟩
theorem rule_c0adb6b0108b_61 (e : Evidence) :
    review check_c0adb6b0108b_61 e = outcome check_c0adb6b0108b_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_61.context = .yes ∧ e.party check_c0adb6b0108b_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_61.action = .yes ∧ qualification check_c0adb6b0108b_61 e = .yes :=
  review_iff check_c0adb6b0108b_61 e
example : tests check_c0adb6b0108b_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十六条（节选）　招聘公告应当载明招聘的职位、人数、报名条件、薪酬待遇、需要提交的证明材料等内容。
适用语境与履行义务
-/
def check_0725ff15442c_16 : Rule :=
  ⟨"招聘公告", "招聘公告", "", "载明招聘的职位、人数、报名条件、薪酬待遇、需要提交的证明材料等内容", .duty⟩
theorem rule_0725ff15442c_16 (e : Evidence) :
    review check_0725ff15442c_16 e = outcome check_0725ff15442c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_16.context = .yes ∧ e.party check_0725ff15442c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_16.action = .yes ∧ qualification check_0725ff15442c_16 e = .yes :=
  review_iff check_0725ff15442c_16 e
example : tests check_0725ff15442c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十七条（节选）　招聘岗位对专业技能和文化程度有特殊要求的，应聘人员应当符合相关要求。
适用语境与履行义务
-/
def check_0725ff15442c_17 : Rule :=
  ⟨"招聘岗位对专业技能和文化程度有特殊要求的", "应聘人员", "", "符合相关要求", .duty⟩
theorem rule_0725ff15442c_17 (e : Evidence) :
    review check_0725ff15442c_17 e = outcome check_0725ff15442c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_17.context = .yes ∧ e.party check_0725ff15442c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_17.action = .yes ∧ qualification check_0725ff15442c_17 e = .yes :=
  review_iff check_0725ff15442c_17 e
example : tests check_0725ff15442c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十七条（节选）　因执行特殊任务需要着便装时，应当携带工作证件。
适用语境与履行义务
-/
def check_0725ff15442c_27 : Rule :=
  ⟨"因执行特殊任务需要着便装时", "因执行特殊任务需要着便装时", "", "携带工作证件", .duty⟩
theorem rule_0725ff15442c_27 (e : Evidence) :
    review check_0725ff15442c_27 e = outcome check_0725ff15442c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_27.context = .yes ∧ e.party check_0725ff15442c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_27.action = .yes ∧ qualification check_0725ff15442c_27 e = .yes :=
  review_iff check_0725ff15442c_27 e
example : tests check_0725ff15442c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十三条（节选）　受理检举和控告的机关应当及时查处，并依照有关规定将查处结果告知检举人、控告人。
适用语境与履行义务
-/
def check_0725ff15442c_33 : Rule :=
  ⟨"受理检举和控告的机关", "受理检举和控告的机关", "", "及时查处，并依照有关规定将查处结果告知检举人、控告人", .duty⟩
theorem rule_0725ff15442c_33 (e : Evidence) :
    review check_0725ff15442c_33 e = outcome check_0725ff15442c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_33.context = .yes ∧ e.party check_0725ff15442c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_33.action = .yes ∧ qualification check_0725ff15442c_33 e = .yes :=
  review_iff check_0725ff15442c_33 e
example : tests check_0725ff15442c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十六条（节选）　在实施告诫时，可以通知当地居民委员会、村民委员会、妇女联合会工作人员和儿童主任到场。
适用语境与选择办理
-/
def check_4857007dc93b_26 : Rule :=
  ⟨"在实施告诫时", "在实施告诫时", "", "通知当地居民委员会、村民委员会、妇女联合会工作人员和儿童主任到场", .choice⟩
theorem rule_4857007dc93b_26 (e : Evidence) :
    review check_4857007dc93b_26 e = outcome check_4857007dc93b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_26.context = .yes ∧ e.party check_4857007dc93b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_26.action = .yes ∧ qualification check_4857007dc93b_26 e = .yes :=
  review_iff check_4857007dc93b_26 e
example : tests check_4857007dc93b_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十七条（节选）　临时庇护场所的地址、联系方式等信息应当向社会公布。
适用语境与履行义务
-/
def check_4857007dc93b_27 : Rule :=
  ⟨"临时庇护场所的地址、联系方式等信息", "临时庇护场所的地址、联系方式等信息", "", "向社会公布", .duty⟩
theorem rule_4857007dc93b_27 (e : Evidence) :
    review check_4857007dc93b_27 e = outcome check_4857007dc93b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_27.context = .yes ∧ e.party check_4857007dc93b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_27.action = .yes ∧ qualification check_4857007dc93b_27 e = .yes :=
  review_iff check_4857007dc93b_27 e
example : tests check_4857007dc93b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十一条（节选）　尚未竣工的建筑物不得投入使用。
适用语境与禁止行为
-/
def check_c72ecc48ed37_21 : Rule :=
  ⟨"尚未竣工的建筑物", "尚未竣工的建筑物", "", "投入使用", .ban⟩
theorem rule_c72ecc48ed37_21 (e : Evidence) :
    review check_c72ecc48ed37_21 e = outcome check_c72ecc48ed37_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_21.context = .yes ∧ e.party check_c72ecc48ed37_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_21.action = .yes ∧ qualification check_c72ecc48ed37_21 e = .yes :=
  review_iff check_c72ecc48ed37_21 e
example : tests check_c72ecc48ed37_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十七条（节选）　高层民用建筑应当按照规定设置人员避难逃生设施和配置避难逃生器材，并保持完好有效。
适用语境与履行义务
-/
def check_c72ecc48ed37_27 : Rule :=
  ⟨"高层民用建筑", "高层民用建筑", "", "按照规定设置人员避难逃生设施和配置避难逃生器材，并保持完好有效", .duty⟩
theorem rule_c72ecc48ed37_27 (e : Evidence) :
    review check_c72ecc48ed37_27 e = outcome check_c72ecc48ed37_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_27.context = .yes ∧ e.party check_c72ecc48ed37_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_27.action = .yes ∧ qualification check_c72ecc48ed37_27 e = .yes :=
  review_iff check_c72ecc48ed37_27 e
example : tests check_c72ecc48ed37_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十七条（节选）　经营性自建房的建设、设计、施工应当符合国家以及自治区有关建筑设计防火规范。
适用语境与履行义务
-/
def check_c72ecc48ed37_37 : Rule :=
  ⟨"经营性自建房的建设、设计、施工", "经营性自建房的建设、设计、施工", "", "符合国家以及自治区有关建筑设计防火规范", .duty⟩
theorem rule_c72ecc48ed37_37 (e : Evidence) :
    review check_c72ecc48ed37_37 e = outcome check_c72ecc48ed37_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_37.context = .yes ∧ e.party check_c72ecc48ed37_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_37.action = .yes ∧ qualification check_c72ecc48ed37_37 e = .yes :=
  review_iff check_c72ecc48ed37_37 e
example : tests check_c72ecc48ed37_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十六条（节选）　交通管理指挥人员应当保证承担执行紧急任务的车辆快速通行。
适用语境与履行义务
-/
def check_c72ecc48ed37_56 : Rule :=
  ⟨"交通管理指挥人员", "交通管理指挥人员", "", "保证承担执行紧急任务的车辆快速通行", .duty⟩
theorem rule_c72ecc48ed37_56 (e : Evidence) :
    review check_c72ecc48ed37_56 e = outcome check_c72ecc48ed37_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_56.context = .yes ∧ e.party check_c72ecc48ed37_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_56.action = .yes ∧ qualification check_c72ecc48ed37_56 e = .yes :=
  review_iff check_c72ecc48ed37_56 e
example : tests check_c72ecc48ed37_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十二条（节选）　自然保护区管理机构应当会同所在和毗邻的县、乡人民政府及有关单位，组成自然保护区联合保护委员会，制订保护公约，共同做好保护管理工作。
适用语境与履行义务
-/
def check_ad12079c27ff_12 : Rule :=
  ⟨"自然保护区管理机构", "自然保护区管理机构", "", "会同所在和毗邻的县、乡人民政府及有关单位，组成自然保护区联合保护委员会，制订保护公约，共同做好保护管理工作", .duty⟩
theorem rule_ad12079c27ff_12 (e : Evidence) :
    review check_ad12079c27ff_12 e = outcome check_ad12079c27ff_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad12079c27ff_12.context = .yes ∧ e.party check_ad12079c27ff_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad12079c27ff_12.action = .yes ∧ qualification check_ad12079c27ff_12 e = .yes :=
  review_iff check_ad12079c27ff_12 e
example : tests check_ad12079c27ff_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十条（节选）　各级人民政府应当加强对公民的法律知识普及教育，提高公民法律素质。
适用语境与履行义务
-/
def check_64d571494e35_10 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强对公民的法律知识普及教育，提高公民法律素质", .duty⟩
theorem rule_64d571494e35_10 (e : Evidence) :
    review check_64d571494e35_10 e = outcome check_64d571494e35_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_10.context = .yes ∧ e.party check_64d571494e35_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_10.action = .yes ∧ qualification check_64d571494e35_10 e = .yes :=
  review_iff check_64d571494e35_10 e
example : tests check_64d571494e35_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十九条（节选）　各级司法机关审理和执行民事案件、行政案件，应当坚持办案的法律效果和社会效果相统一，充分运用和解和协调等手段，依法化解矛盾纠纷，实现定纷止争，案结事了。
适用语境与履行义务
-/
def check_64d571494e35_29 : Rule :=
  ⟨"各级司法机关审理和执行民事案件、行政案件", "各级司法机关审理和执行民事案件、行政案件", "", "坚持办案的法律效果和社会效果相统一，充分运用和解和协调等手段，依法化解矛盾纠纷，实现定纷止争，案结事了", .duty⟩
theorem rule_64d571494e35_29 (e : Evidence) :
    review check_64d571494e35_29 e = outcome check_64d571494e35_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_29.context = .yes ∧ e.party check_64d571494e35_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_29.action = .yes ∧ qualification check_64d571494e35_29 e = .yes :=
  review_iff check_64d571494e35_29 e
example : tests check_64d571494e35_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十条（节选）　被建议单位应当及时进行整改。
限定方式与履行义务
-/
def check_64d571494e35_30 : Rule :=
  ⟨"被建议单位", "被建议单位", "及时", "进行整改", .duty⟩
theorem rule_64d571494e35_30 (e : Evidence) :
    review check_64d571494e35_30 e = outcome check_64d571494e35_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_30.context = .yes ∧ e.party check_64d571494e35_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_30.action = .yes ∧ qualification check_64d571494e35_30 e = .yes :=
  review_iff check_64d571494e35_30 e
example : tests check_64d571494e35_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处综治委办事机构应当配备专职或者兼职的工作人员。
适用语境与履行义务
-/
def check_64d571494e35_38 : Rule :=
  ⟨"乡镇人民政府、街道办事处综治委办事机构", "乡镇人民政府、街道办事处综治委办事机构", "", "配备专职或者兼职的工作人员", .duty⟩
theorem rule_64d571494e35_38 (e : Evidence) :
    review check_64d571494e35_38 e = outcome check_64d571494e35_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_38.context = .yes ∧ e.party check_64d571494e35_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_38.action = .yes ∧ qualification check_64d571494e35_38 e = .yes :=
  review_iff check_64d571494e35_38 e
example : tests check_64d571494e35_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十条（节选）　社区康复决定书应当送达本人及其家属，并通知社区康复执行地乡镇人民政府、街道办事处。
适用语境与履行义务
-/
def check_fc4f32a08667_50 : Rule :=
  ⟨"社区康复决定书", "社区康复决定书", "", "送达本人及其家属，并通知社区康复执行地乡镇人民政府、街道办事处", .duty⟩
theorem rule_fc4f32a08667_50 (e : Evidence) :
    review check_fc4f32a08667_50 e = outcome check_fc4f32a08667_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_50.context = .yes ∧ e.party check_fc4f32a08667_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_50.action = .yes ∧ qualification check_fc4f32a08667_50 e = .yes :=
  review_iff check_fc4f32a08667_50 e
example : tests check_fc4f32a08667_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第三条（节选）　本自治区行政区域内的一切单位和个人必须遵守本条例。
适用语境与履行义务
-/
def check_bb4dc76cee02_3 : Rule :=
  ⟨"本自治区行政区域内的一切单位和个人", "本自治区行政区域内的一切单位和个人", "", "遵守本条例", .duty⟩
theorem rule_bb4dc76cee02_3 (e : Evidence) :
    review check_bb4dc76cee02_3 e = outcome check_bb4dc76cee02_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4dc76cee02_3.context = .yes ∧ e.party check_bb4dc76cee02_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4dc76cee02_3.action = .yes ∧ qualification check_bb4dc76cee02_3 e = .yes :=
  review_iff check_bb4dc76cee02_3 e
example : tests check_bb4dc76cee02_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十二条（节选）　其他任何单位和个人不得出具鉴定结论书。
适用语境与禁止行为
-/
def check_bb4dc76cee02_12 : Rule :=
  ⟨"其他任何单位和个人", "其他任何单位和个人", "", "出具鉴定结论书", .ban⟩
theorem rule_bb4dc76cee02_12 (e : Evidence) :
    review check_bb4dc76cee02_12 e = outcome check_bb4dc76cee02_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4dc76cee02_12.context = .yes ∧ e.party check_bb4dc76cee02_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4dc76cee02_12.action = .yes ∧ qualification check_bb4dc76cee02_12 e = .yes :=
  review_iff check_bb4dc76cee02_12 e
example : tests check_bb4dc76cee02_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二条（节选）　在本自治区行政区域内边境地区、沿海地区居住、通行、生产或者从事其他活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_a3235f4120e7_2 : Rule :=
  ⟨"在本自治区行政区域内边境地区、沿海地区居住、通行、生产或者从事其他活动的单位和个人", "在本自治区行政区域内边境地区、沿海地区居住、通行、生产或者从事其他活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_a3235f4120e7_2 (e : Evidence) :
    review check_a3235f4120e7_2 e = outcome check_a3235f4120e7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_2.context = .yes ∧ e.party check_a3235f4120e7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_2.action = .yes ∧ qualification check_a3235f4120e7_2 e = .yes :=
  review_iff check_a3235f4120e7_2 e
example : tests check_a3235f4120e7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第九条（节选）　各级边海防委员会应当建立成员单位定期联席会议、重大情况通报和对外联系、合作等制度。
适用语境与履行义务
-/
def check_a3235f4120e7_9 : Rule :=
  ⟨"各级边海防委员会", "各级边海防委员会", "", "建立成员单位定期联席会议、重大情况通报和对外联系、合作等制度", .duty⟩
theorem rule_a3235f4120e7_9 (e : Evidence) :
    review check_a3235f4120e7_9 e = outcome check_a3235f4120e7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_9.context = .yes ∧ e.party check_a3235f4120e7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_9.action = .yes ∧ qualification check_a3235f4120e7_9 e = .yes :=
  review_iff check_a3235f4120e7_9 e
example : tests check_a3235f4120e7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十六条（节选）　边境地区居民因探亲访友、求医治病、从事边境贸易以及其他正常的民间往来活动，需要出境入境的，应当依照国家与邻国之间的协议、协定或者国家有关规定，持有效证件从边境开放口岸、国家与邻国商定的出境入境通道和国务院或者国务院授权的部门批准的其他地点通行，并在规定的范围和时限内活动。
适用语境与履行义务
-/
def check_a3235f4120e7_16 : Rule :=
  ⟨"边境地区居民因探亲访友、求医治病、从事边境贸易以及其他正常的民间往来活动，需要出境入境的", "边境地区居民因探亲访友、求医治病、从事边境贸易以及其他正常的民间往来活动，需要出境入境的", "", "依照国家与邻国之间的协议、协定或者国家有关规定，持有效证件从边境开放口岸、国家与邻国商定的出境入境通道和国务院或者国务院授权的部门批准的其他地点通行，并在规定的范围和时限内活动", .duty⟩
theorem rule_a3235f4120e7_16 (e : Evidence) :
    review check_a3235f4120e7_16 e = outcome check_a3235f4120e7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_16.context = .yes ∧ e.party check_a3235f4120e7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_16.action = .yes ∧ qualification check_a3235f4120e7_16 e = .yes :=
  review_iff check_a3235f4120e7_16 e
example : tests check_a3235f4120e7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十一条（节选）　县级以上人民政府可以对候鸟重要栖息地采取生态补偿、租赁以及股份合作等方式进行保护和管理。
适用语境与选择办理
-/
def check_f0b12360e673_11 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "对候鸟重要栖息地采取生态补偿、租赁以及股份合作等方式进行保护和管理", .choice⟩
theorem rule_f0b12360e673_11 (e : Evidence) :
    review check_f0b12360e673_11 e = outcome check_f0b12360e673_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_11.context = .yes ∧ e.party check_f0b12360e673_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_11.action = .yes ∧ qualification check_f0b12360e673_11 e = .yes :=
  review_iff check_f0b12360e673_11 e
example : tests check_f0b12360e673_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第九条（节选）　合作方式可以是合资经营、合作经营或者独资经营。
适用语境与选择办理
-/
def check_f121466f2ac8_9 : Rule :=
  ⟨"合作方式", "合作方式", "", "是合资经营、合作经营或者独资经营", .choice⟩
theorem rule_f121466f2ac8_9 (e : Evidence) :
    review check_f121466f2ac8_9 e = outcome check_f121466f2ac8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f121466f2ac8_9.context = .yes ∧ e.party check_f121466f2ac8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f121466f2ac8_9.action = .yes ∧ qualification check_f121466f2ac8_9 e = .yes :=
  review_iff check_f121466f2ac8_9 e
example : tests check_f121466f2ac8_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十三条（节选）　行政审批的事项、依据、条件、程序、时限应当公开。
适用语境与履行义务
-/
def check_f121466f2ac8_23 : Rule :=
  ⟨"行政审批的事项、依据、条件、程序、时限", "行政审批的事项、依据、条件、程序、时限", "", "公开", .duty⟩
theorem rule_f121466f2ac8_23 (e : Evidence) :
    review check_f121466f2ac8_23 e = outcome check_f121466f2ac8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f121466f2ac8_23.context = .yes ∧ e.party check_f121466f2ac8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f121466f2ac8_23.action = .yes ∧ qualification check_f121466f2ac8_23 e = .yes :=
  review_iff check_f121466f2ac8_23 e
example : tests check_f121466f2ac8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
