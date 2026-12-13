import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十一条（节选）　县（市）人民政府农业农村行政部门应当会同生态环境行政部门科学划定畜禽养殖区、限养区、禁养区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d069bc92b48a_21 : Rule :=
  ⟨"县（市）人民政府农业农村行政部门", "县（市）人民政府农业农村行政部门", "", "会同生态环境行政部门科学划定畜禽养殖区、限养区、禁养区", .duty⟩
theorem rule_d069bc92b48a_21 (e : Evidence) :
    review check_d069bc92b48a_21 e = outcome check_d069bc92b48a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_21.context = .yes ∧ e.party check_d069bc92b48a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_21.action = .yes ∧ qualification check_d069bc92b48a_21 e = .yes :=
  review_iff check_d069bc92b48a_21 e
example : tests check_d069bc92b48a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十条（节选）　乡村集贸市场、公共活动场所、畜禽养殖场（小区）、废旧物品收购点、旅游景点、商店、餐馆等场所的经营管理者，应当负责各自的环境整治和清洁工作，并做好防范、灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物的工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d069bc92b48a_30 : Rule :=
  ⟨"乡村集贸市场、公共活动场所、畜禽养殖场（小区）、废旧物品收购点、旅游景点、商店、餐馆等场所的经营管理者，", "本分句依上下文确定的适用主体", "", "负责各自的环境整治和清洁工作，并做好防范、灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物的工作", .duty⟩
theorem rule_d069bc92b48a_30 (e : Evidence) :
    review check_d069bc92b48a_30 e = outcome check_d069bc92b48a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_30.context = .yes ∧ e.party check_d069bc92b48a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_30.action = .yes ∧ qualification check_d069bc92b48a_30 e = .yes :=
  review_iff check_d069bc92b48a_30 e
example : tests check_d069bc92b48a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十一条（节选）　农业生产者应当及时清理、回收农药、化肥等包装物和农用薄膜、育苗器具等农业废弃包装物，并将废弃包装物交由专门机构或者组织进行无害化处理或综合利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d069bc92b48a_31 : Rule :=
  ⟨"农业生产者", "本分句依上下文确定的适用主体", "及时", "清理、回收农药、化肥等包装物和农用薄膜、育苗器具等农业废弃包装物，并将废弃包装物交由专门机构或者组织进行无害化处理或综合利用", .duty⟩
theorem rule_d069bc92b48a_31 (e : Evidence) :
    review check_d069bc92b48a_31 e = outcome check_d069bc92b48a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_31.context = .yes ∧ e.party check_d069bc92b48a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_31.action = .yes ∧ qualification check_d069bc92b48a_31 e = .yes :=
  review_iff check_d069bc92b48a_31 e
example : tests check_d069bc92b48a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十二条（节选）　乡村医疗废弃物应当由卫生行政部门指定的专门机构按照规定收集、贮存、运送、处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d069bc92b48a_32 : Rule :=
  ⟨"乡村医疗废弃物", "本分句依上下文确定的适用主体", "", "由卫生行政部门指定的专门机构按照规定收集、贮存、运送、处理", .duty⟩
theorem rule_d069bc92b48a_32 (e : Evidence) :
    review check_d069bc92b48a_32 e = outcome check_d069bc92b48a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_32.context = .yes ∧ e.party check_d069bc92b48a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_32.action = .yes ∧ qualification check_d069bc92b48a_32 e = .yes :=
  review_iff check_d069bc92b48a_32 e
example : tests check_d069bc92b48a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十六条（节选）　州、地区、县(市)人民政府（行政公署）应当建立旅游信息数据互联、互通的共享平台以及旅游运行监管和安全应急管理联动指挥平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fa4ed44f19b_56 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", "本分句依上下文确定的适用主体", "", "建立旅游信息数据互联、互通的共享平台以及旅游运行监管和安全应急管理联动指挥平台", .duty⟩
theorem rule_9fa4ed44f19b_56 (e : Evidence) :
    review check_9fa4ed44f19b_56 e = outcome check_9fa4ed44f19b_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_56.context = .yes ∧ e.party check_9fa4ed44f19b_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_56.action = .yes ∧ qualification check_9fa4ed44f19b_56 e = .yes :=
  review_iff check_9fa4ed44f19b_56 e
example : tests check_9fa4ed44f19b_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十七条（节选）　县（市）文化和旅游、应急管理行政部门及相关部门应当做好公众旅游安全知识、救助知识的宣传教育；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fa4ed44f19b_57 : Rule :=
  ⟨"县（市）文化和旅游、应急管理行政部门及相关部门", "县（市）文化和旅游、应急管理行政部门及相关部门", "", "做好公众旅游安全知识、救助知识的宣传教育", .duty⟩
theorem rule_9fa4ed44f19b_57 (e : Evidence) :
    review check_9fa4ed44f19b_57 e = outcome check_9fa4ed44f19b_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_57.context = .yes ∧ e.party check_9fa4ed44f19b_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_57.action = .yes ∧ qualification check_9fa4ed44f19b_57 e = .yes :=
  review_iff check_9fa4ed44f19b_57 e
example : tests check_9fa4ed44f19b_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第九条（节选）　各级人民政府应当做好军地、军（警）民、兵地、援疆省市与地方的民族团结进步工作，共同开展促进各民族交往交流交融活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276688aa370e_9 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "做好军地、军（警）民、兵地、援疆省市与地方的民族团结进步工作，共同开展促进各民族交往交流交融活动", .duty⟩
theorem rule_276688aa370e_9 (e : Evidence) :
    review check_276688aa370e_9 e = outcome check_276688aa370e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_276688aa370e_9.context = .yes ∧ e.party check_276688aa370e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276688aa370e_9.action = .yes ∧ qualification check_276688aa370e_9 e = .yes :=
  review_iff check_276688aa370e_9 e
example : tests check_276688aa370e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十六条（节选）　各级人民政府应当推动铸牢中华民族共同体意识宣传教育进机关、进学校、进企业、进乡镇（街道）、进村（社区）、进军（警）营、进团场连队、进宗教活动场所、进景区、进窗口单位、进其他社会组织。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276688aa370e_16 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "推动铸牢中华民族共同体意识宣传教育进机关、进学校、进企业、进乡镇（街道）、进村（社区）、进军（警）营、进团场连队、进宗教活动场所、进景区、进窗口单位、进其他社会组织", .duty⟩
theorem rule_276688aa370e_16 (e : Evidence) :
    review check_276688aa370e_16 e = outcome check_276688aa370e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_276688aa370e_16.context = .yes ∧ e.party check_276688aa370e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276688aa370e_16.action = .yes ∧ qualification check_276688aa370e_16 e = .yes :=
  review_iff check_276688aa370e_16 e
example : tests check_276688aa370e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十条（节选）　任何单位和个人不得擅自移动或者破坏保护区的区碑、界碑、界桩和标识。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08700f950505_10 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "移动或者破坏保护区的区碑、界碑、界桩和标识", .ban⟩
theorem rule_08700f950505_10 (e : Evidence) :
    review check_08700f950505_10 e = outcome check_08700f950505_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_10.context = .yes ∧ e.party check_08700f950505_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_10.action = .yes ∧ qualification check_08700f950505_10 e = .yes :=
  review_iff check_08700f950505_10 e
example : tests check_08700f950505_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十九条（节选）　农业农村主管部门应当在三日内开展现场检测，采取相应技术措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08700f950505_19 : Rule :=
  ⟨"农业农村主管部门", "农业农村主管部门", "", "在三日内开展现场检测，采取相应技术措施", .duty⟩
theorem rule_08700f950505_19 (e : Evidence) :
    review check_08700f950505_19 e = outcome check_08700f950505_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_19.context = .yes ∧ e.party check_08700f950505_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_19.action = .yes ∧ qualification check_08700f950505_19 e = .yes :=
  review_iff check_08700f950505_19 e
example : tests check_08700f950505_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二十二条（节选）　尼勒克县农业农村主管部门应当会同林业和草原、畜牧兽医主管部门在保护区定期开展蜜源植物资源调查，建立蜜源植物档案，掌握资源消长情况，及时公布信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08700f950505_22 : Rule :=
  ⟨"尼勒克县农业农村主管部门", "尼勒克县农业农村主管部门", "", "会同林业和草原、畜牧兽医主管部门在保护区定期开展蜜源植物资源调查，建立蜜源植物档案，掌握资源消长情况，及时公布信息", .duty⟩
theorem rule_08700f950505_22 (e : Evidence) :
    review check_08700f950505_22 e = outcome check_08700f950505_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_22.context = .yes ∧ e.party check_08700f950505_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_22.action = .yes ∧ qualification check_08700f950505_22 e = .yes :=
  review_iff check_08700f950505_22 e
example : tests check_08700f950505_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二十三条（节选）　尼勒克县人民政府在制定农业、林业、牧草种植计划，开展轮作、园林绿化、天然林保护与更新等工作时，应当考虑蜜源植物种植的需要，增加蜜源植物种类和数量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08700f950505_23 : Rule :=
  ⟨"尼勒克县人民政府在制定农业、林业、牧草种植计划，开展轮作、园林绿化、天然林保护与更新等工作时，", "本分句依上下文确定的适用主体", "", "考虑蜜源植物种植的需要，增加蜜源植物种类和数量", .duty⟩
theorem rule_08700f950505_23 (e : Evidence) :
    review check_08700f950505_23 e = outcome check_08700f950505_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_23.context = .yes ∧ e.party check_08700f950505_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_23.action = .yes ∧ qualification check_08700f950505_23 e = .yes :=
  review_iff check_08700f950505_23 e
example : tests check_08700f950505_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第九条（节选）　利用其他建筑改造的民宿，其消防安全应当符合相应规范和标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_524ed0691548_9 : Rule :=
  ⟨"利用其他建筑改造的民宿，其消防安全", "本分句依上下文确定的适用主体", "", "符合相应规范和标准", .duty⟩
theorem rule_524ed0691548_9 (e : Evidence) :
    review check_524ed0691548_9 e = outcome check_524ed0691548_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_524ed0691548_9.context = .yes ∧ e.party check_524ed0691548_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_524ed0691548_9.action = .yes ∧ qualification check_524ed0691548_9 e = .yes :=
  review_iff check_524ed0691548_9 e
example : tests check_524ed0691548_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二十八条（节选）　发现养殖生物被污染的，应当及时进行无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44a28eeead2a_28 : Rule :=
  ⟨"发现养殖生物被污染的，", "本分句依上下文确定的适用主体", "及时", "进行无害化处理", .duty⟩
theorem rule_44a28eeead2a_28 (e : Evidence) :
    review check_44a28eeead2a_28 e = outcome check_44a28eeead2a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_44a28eeead2a_28.context = .yes ∧ e.party check_44a28eeead2a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44a28eeead2a_28.action = .yes ∧ qualification check_44a28eeead2a_28 e = .yes :=
  review_iff check_44a28eeead2a_28 e
example : tests check_44a28eeead2a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十三条（节选）　县（市）城市绿化、林业和草原或者自然资源主管部门应当根据气候和地域条件，制定适宜本地推广种植的绿化树种与植被名录，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b92641bdabe_13 : Rule :=
  ⟨"县（市）城市绿化、林业和草原或者自然资源主管部门", "县（市）城市绿化、林业和草原或者自然资源主管部门", "", "根据气候和地域条件，制定适宜本地推广种植的绿化树种与植被名录，并向社会公布", .duty⟩
theorem rule_8b92641bdabe_13 (e : Evidence) :
    review check_8b92641bdabe_13 e = outcome check_8b92641bdabe_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b92641bdabe_13.context = .yes ∧ e.party check_8b92641bdabe_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b92641bdabe_13.action = .yes ∧ qualification check_8b92641bdabe_13 e = .yes :=
  review_iff check_8b92641bdabe_13 e
example : tests check_8b92641bdabe_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二十一条（节选）　州、地区的城市绿化、林业和草原或者自然资源主管部门应当制定绿化养护技术规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b92641bdabe_21 : Rule :=
  ⟨"州、地区的城市绿化、林业和草原或者自然资源主管部门", "州、地区的城市绿化、林业和草原或者自然资源主管部门", "", "制定绿化养护技术规范", .duty⟩
theorem rule_8b92641bdabe_21 (e : Evidence) :
    review check_8b92641bdabe_21 e = outcome check_8b92641bdabe_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b92641bdabe_21.context = .yes ∧ e.party check_8b92641bdabe_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b92641bdabe_21.action = .yes ∧ qualification check_8b92641bdabe_21 e = .yes :=
  review_iff check_8b92641bdabe_21 e
example : tests check_8b92641bdabe_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第十一条（节选）　县（市）人民政府林业和草原主管部门对生长受到威胁的野生果林资源应当采取人工抚育、更新、迁地保护等拯救措施，保护或者恢复其生长环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11aac358acc0_11 : Rule :=
  ⟨"县（市）人民政府林业和草原主管部门对生长受到威胁的野生果林资源", "本分句依上下文确定的适用主体", "", "采取人工抚育、更新、迁地保护等拯救措施，保护或者恢复其生长环境", .duty⟩
theorem rule_11aac358acc0_11 (e : Evidence) :
    review check_11aac358acc0_11 e = outcome check_11aac358acc0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_11aac358acc0_11.context = .yes ∧ e.party check_11aac358acc0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11aac358acc0_11.action = .yes ∧ qualification check_11aac358acc0_11 e = .yes :=
  review_iff check_11aac358acc0_11 e
example : tests check_11aac358acc0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二十七条（节选）　县级以上人民政府有关主管部门应当加强河湖等天然水域生物多样性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9019dab9155_27 : Rule :=
  ⟨"县级以上人民政府有关主管部门", "县级以上人民政府有关主管部门", "", "加强河湖等天然水域生物多样性保护", .duty⟩
theorem rule_b9019dab9155_27 (e : Evidence) :
    review check_b9019dab9155_27 e = outcome check_b9019dab9155_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_27.context = .yes ∧ e.party check_b9019dab9155_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_27.action = .yes ∧ qualification check_b9019dab9155_27 e = .yes :=
  review_iff check_b9019dab9155_27 e
example : tests check_b9019dab9155_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十三条（节选）　河谷内的农牧业生产者应当使用符合国家标准的农药、化肥以及可降解回收的农用地膜。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9019dab9155_33 : Rule :=
  ⟨"河谷内的农牧业生产者", "本分句依上下文确定的适用主体", "", "使用符合国家标准的农药、化肥以及可降解回收的农用地膜", .duty⟩
theorem rule_b9019dab9155_33 (e : Evidence) :
    review check_b9019dab9155_33 e = outcome check_b9019dab9155_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_33.context = .yes ∧ e.party check_b9019dab9155_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_33.action = .yes ∧ qualification check_b9019dab9155_33 e = .yes :=
  review_iff check_b9019dab9155_33 e
example : tests check_b9019dab9155_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十二条（节选）　交通建设项目的选址选线，应当避让自然保护区域、野生动物集中栖息区和迁徙洄游通道；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9019dab9155_42 : Rule :=
  ⟨"交通建设项目的选址选线，", "本分句依上下文确定的适用主体", "", "避让自然保护区域、野生动物集中栖息区和迁徙洄游通道", .duty⟩
theorem rule_b9019dab9155_42 (e : Evidence) :
    review check_b9019dab9155_42 e = outcome check_b9019dab9155_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_42.context = .yes ∧ e.party check_b9019dab9155_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_42.action = .yes ∧ qualification check_b9019dab9155_42 e = .yes :=
  review_iff check_b9019dab9155_42 e
example : tests check_b9019dab9155_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
