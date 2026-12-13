import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十四条（节选）　公民应当践行简约适度、绿色低碳的生活方式，珍惜水、电等资源能源，优先购买使用环保用品，减少使用一次性塑料制品，实行生活垃圾减量和分类，尽量采用公共交通方式出行。
适用语境与履行义务
-/
def check_ffdad61ffdf1_34 : Rule :=
  ⟨"公民", "公民", "", "践行简约适度、绿色低碳的生活方式，珍惜水、电等资源能源，优先购买使用环保用品，减少使用一次性塑料制品，实行生活垃圾减量和分类，尽量采用公共交通方式出行", .duty⟩
theorem rule_ffdad61ffdf1_34 (e : Evidence) :
    review check_ffdad61ffdf1_34 e = outcome check_ffdad61ffdf1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_34.context = .yes ∧ e.party check_ffdad61ffdf1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_34.action = .yes ∧ qualification check_ffdad61ffdf1_34 e = .yes :=
  review_iff check_ffdad61ffdf1_34 e
example : tests check_ffdad61ffdf1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十六条（节选）　家庭应当按照实际需要采买食品，采用适当方式加工、储存，减少食品浪费。
适用语境与履行义务
-/
def check_ffdad61ffdf1_36 : Rule :=
  ⟨"家庭", "家庭", "", "按照实际需要采买食品，采用适当方式加工、储存，减少食品浪费", .duty⟩
theorem rule_ffdad61ffdf1_36 (e : Evidence) :
    review check_ffdad61ffdf1_36 e = outcome check_ffdad61ffdf1_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_36.context = .yes ∧ e.party check_ffdad61ffdf1_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_36.action = .yes ∧ qualification check_ffdad61ffdf1_36 e = .yes :=
  review_iff check_ffdad61ffdf1_36 e
example : tests check_ffdad61ffdf1_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十七条（节选）　各级人民政府以及有关部门、新闻媒体应当加强心理健康科普宣传，传播自尊自信、理性平和、乐观积极的理念和相关知识，引导形成和谐向上的家庭和社会氛围。
适用语境与履行义务
-/
def check_ffdad61ffdf1_37 : Rule :=
  ⟨"各级人民政府以及有关部门、新闻媒体", "各级人民政府以及有关部门、新闻媒体", "", "加强心理健康科普宣传，传播自尊自信、理性平和、乐观积极的理念和相关知识，引导形成和谐向上的家庭和社会氛围", .duty⟩
theorem rule_ffdad61ffdf1_37 (e : Evidence) :
    review check_ffdad61ffdf1_37 e = outcome check_ffdad61ffdf1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_37.context = .yes ∧ e.party check_ffdad61ffdf1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_37.action = .yes ∧ qualification check_ffdad61ffdf1_37 e = .yes :=
  review_iff check_ffdad61ffdf1_37 e
example : tests check_ffdad61ffdf1_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十三条（节选）　爱卫会应当加强督导检查，及时掌握工作进展情况，督促成员单位履行爱国卫生工作职责。
适用语境与履行义务
-/
def check_ffdad61ffdf1_53 : Rule :=
  ⟨"爱卫会", "爱卫会", "", "加强督导检查，及时掌握工作进展情况，督促成员单位履行爱国卫生工作职责", .duty⟩
theorem rule_ffdad61ffdf1_53 (e : Evidence) :
    review check_ffdad61ffdf1_53 e = outcome check_ffdad61ffdf1_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_53.context = .yes ∧ e.party check_ffdad61ffdf1_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_53.action = .yes ∧ qualification check_ffdad61ffdf1_53 e = .yes :=
  review_iff check_ffdad61ffdf1_53 e
example : tests check_ffdad61ffdf1_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十五条（节选）　爱卫会应当建立投诉举报制度，公开投诉举报电话、信箱和电子邮箱。
适用语境与履行义务
-/
def check_ffdad61ffdf1_55 : Rule :=
  ⟨"爱卫会", "爱卫会", "", "建立投诉举报制度，公开投诉举报电话、信箱和电子邮箱", .duty⟩
theorem rule_ffdad61ffdf1_55 (e : Evidence) :
    review check_ffdad61ffdf1_55 e = outcome check_ffdad61ffdf1_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_55.context = .yes ∧ e.party check_ffdad61ffdf1_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_55.action = .yes ∧ qualification check_ffdad61ffdf1_55 e = .yes :=
  review_iff check_ffdad61ffdf1_55 e
example : tests check_ffdad61ffdf1_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十八条（节选）　在委员资格被罢免前，业主委员会应当暂停该委员履行职责，并向业主公告。
适用语境与履行义务
-/
def check_d2c63f5fc350_38 : Rule :=
  ⟨"在委员资格被罢免前", "业主委员会", "", "暂停该委员履行职责，并向业主公告", .duty⟩
theorem rule_d2c63f5fc350_38 (e : Evidence) :
    review check_d2c63f5fc350_38 e = outcome check_d2c63f5fc350_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_38.context = .yes ∧ e.party check_d2c63f5fc350_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_38.action = .yes ∧ qualification check_d2c63f5fc350_38 e = .yes :=
  review_iff check_d2c63f5fc350_38 e
example : tests check_d2c63f5fc350_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十五条（节选）　接受业主委托的物业服务企业应当具有独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力。
适用语境与履行义务
-/
def check_d2c63f5fc350_55 : Rule :=
  ⟨"接受业主委托的物业服务企业", "接受业主委托的物业服务企业", "", "具有独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力", .duty⟩
theorem rule_d2c63f5fc350_55 (e : Evidence) :
    review check_d2c63f5fc350_55 e = outcome check_d2c63f5fc350_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_55.context = .yes ∧ e.party check_d2c63f5fc350_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_55.action = .yes ∧ qualification check_d2c63f5fc350_55 e = .yes :=
  review_iff check_d2c63f5fc350_55 e
example : tests check_d2c63f5fc350_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十一条（节选）　物业服务人应当按照法律、法规规定和临时管理规约、管理规约、物业服务合同的约定以及有关物业管理的技术标准和行业规范提供服务，执行业主大会、业主委员会的决定。
适用语境与履行义务
-/
def check_d2c63f5fc350_61 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "按照法律、法规规定和临时管理规约、管理规约、物业服务合同的约定以及有关物业管理的技术标准和行业规范提供服务，执行业主大会、业主委员会的决定", .duty⟩
theorem rule_d2c63f5fc350_61 (e : Evidence) :
    review check_d2c63f5fc350_61 e = outcome check_d2c63f5fc350_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_61.context = .yes ∧ e.party check_d2c63f5fc350_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_61.action = .yes ∧ qualification check_d2c63f5fc350_61 e = .yes :=
  review_iff check_d2c63f5fc350_61 e
example : tests check_d2c63f5fc350_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十七条（节选）　移交各方应当做好查验记录。
适用语境与履行义务
-/
def check_d2c63f5fc350_67 : Rule :=
  ⟨"移交各方", "移交各方", "", "做好查验记录", .duty⟩
theorem rule_d2c63f5fc350_67 (e : Evidence) :
    review check_d2c63f5fc350_67 e = outcome check_d2c63f5fc350_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_67.context = .yes ∧ e.party check_d2c63f5fc350_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_67.action = .yes ∧ qualification check_d2c63f5fc350_67 e = .yes :=
  review_iff check_d2c63f5fc350_67 e
example : tests check_d2c63f5fc350_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十六条（节选）　业主出租或者转让物业的，可以在物业租赁或者转让合同中对物业费的支付作出约定，并在合同签订后十日内，将承租人或者受让人的姓名、联系方式、身份证复印件、租赁期限以及物业费、公共水电分摊支付等事项书面告知业主委员会和物业服务人。
适用语境与选择办理
-/
def check_d2c63f5fc350_76 : Rule :=
  ⟨"业主出租或者转让物业的", "业主出租或者转让物业的", "", "在物业租赁或者转让合同中对物业费的支付作出约定，并在合同签订后十日内，将承租人或者受让人的姓名、联系方式、身份证复印件、租赁期限以及物业费、公共水电分摊支付等事项书面告知业主委员会和物业服务人", .choice⟩
theorem rule_d2c63f5fc350_76 (e : Evidence) :
    review check_d2c63f5fc350_76 e = outcome check_d2c63f5fc350_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_76.context = .yes ∧ e.party check_d2c63f5fc350_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_76.action = .yes ∧ qualification check_d2c63f5fc350_76 e = .yes :=
  review_iff check_d2c63f5fc350_76 e
example : tests check_d2c63f5fc350_76 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十九条（节选）　新建住宅小区应当规划和配套建设电动汽车、电动自行车集中停放和集中充电设施。
适用语境与履行义务
-/
def check_d2c63f5fc350_79 : Rule :=
  ⟨"新建住宅小区", "新建住宅小区", "", "规划和配套建设电动汽车、电动自行车集中停放和集中充电设施", .duty⟩
theorem rule_d2c63f5fc350_79 (e : Evidence) :
    review check_d2c63f5fc350_79 e = outcome check_d2c63f5fc350_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_79.context = .yes ∧ e.party check_d2c63f5fc350_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_79.action = .yes ∧ qualification check_d2c63f5fc350_79 e = .yes :=
  review_iff check_d2c63f5fc350_79 e
example : tests check_d2c63f5fc350_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十一条（节选）　业主大会成立前，利用物业管理区域内道路、场地、架空层等业主共有部分划定公共车位停放车辆的，应当在前期物业服务合同和临时管理规约中明确约定。
适用语境与履行义务
-/
def check_d2c63f5fc350_81 : Rule :=
  ⟨"业主大会成立前，利用物业管理区域内道路、场地、架空层等业主共有部分划定公共车位停放车辆的", "业主大会成立前，利用物业管理区域内道路、场地、架空层等业主共有部分划定公共车位停放车辆的", "", "在前期物业服务合同和临时管理规约中明确约定", .duty⟩
theorem rule_d2c63f5fc350_81 (e : Evidence) :
    review check_d2c63f5fc350_81 e = outcome check_d2c63f5fc350_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_81.context = .yes ∧ e.party check_d2c63f5fc350_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_81.action = .yes ∧ qualification check_d2c63f5fc350_81 e = .yes :=
  review_iff check_d2c63f5fc350_81 e
example : tests check_d2c63f5fc350_81 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十二条（节选）　利用物业管理区域内物业共用部位、共用设施设备从事商业推广、停车、广告等经营活动的，应当按照前期物业服务合同约定或者经业主大会决定。
适用语境与履行义务
-/
def check_d2c63f5fc350_82 : Rule :=
  ⟨"利用物业管理区域内物业共用部位、共用设施设备从事商业推广、停车、广告等经营活动的", "利用物业管理区域内物业共用部位、共用设施设备从事商业推广、停车、广告等经营活动的", "", "按照前期物业服务合同约定或者经业主大会决定", .duty⟩
theorem rule_d2c63f5fc350_82 (e : Evidence) :
    review check_d2c63f5fc350_82 e = outcome check_d2c63f5fc350_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_82.context = .yes ∧ e.party check_d2c63f5fc350_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_82.action = .yes ∧ qualification check_d2c63f5fc350_82 e = .yes :=
  review_iff check_d2c63f5fc350_82 e
example : tests check_d2c63f5fc350_82 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十六条（节选）　设区的市、县级人民政府应当建立健全物业管理工作联席会议制度。
适用语境与履行义务
-/
def check_d2c63f5fc350_96 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "建立健全物业管理工作联席会议制度", .duty⟩
theorem rule_d2c63f5fc350_96 (e : Evidence) :
    review check_d2c63f5fc350_96 e = outcome check_d2c63f5fc350_96.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_96.context = .yes ∧ e.party check_d2c63f5fc350_96.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_96.action = .yes ∧ qualification check_d2c63f5fc350_96 e = .yes :=
  review_iff check_d2c63f5fc350_96 e
example : tests check_d2c63f5fc350_96 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十七条（节选）　街道办事处、乡镇人民政府应当建立健全物业管理纠纷的投诉、举报处理机制，配备或者确定专（兼）职人员，及时调解纠纷，处理相关投诉和举报。
适用语境与履行义务
-/
def check_d2c63f5fc350_97 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "街道办事处、乡镇人民政府", "", "建立健全物业管理纠纷的投诉、举报处理机制，配备或者确定专（兼）职人员，及时调解纠纷，处理相关投诉和举报", .duty⟩
theorem rule_d2c63f5fc350_97 (e : Evidence) :
    review check_d2c63f5fc350_97 e = outcome check_d2c63f5fc350_97.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_97.context = .yes ∧ e.party check_d2c63f5fc350_97.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_97.action = .yes ∧ qualification check_d2c63f5fc350_97 e = .yes :=
  review_iff check_d2c63f5fc350_97 e
example : tests check_d2c63f5fc350_97 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十一条（节选）　公民献血后，血站应当发给国务院卫生行政部门制作的无偿献血证书。
适用语境与履行义务
-/
def check_7bc53df7de51_11 : Rule :=
  ⟨"公民献血后", "血站", "", "发给国务院卫生行政部门制作的无偿献血证书", .duty⟩
theorem rule_7bc53df7de51_11 (e : Evidence) :
    review check_7bc53df7de51_11 e = outcome check_7bc53df7de51_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc53df7de51_11.context = .yes ∧ e.party check_7bc53df7de51_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc53df7de51_11.action = .yes ∧ qualification check_7bc53df7de51_11 e = .yes :=
  review_iff check_7bc53df7de51_11 e
example : tests check_7bc53df7de51_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三条（节选）　各级人民政府对本行政区域的环境质量负责，应当采取措施持续改善环境质量。
适用语境与履行义务
-/
def check_bb557d6e4999_3 : Rule :=
  ⟨"各级人民政府对本行政区域的环境质量负责", "各级人民政府对本行政区域的环境质量负责", "", "采取措施持续改善环境质量", .duty⟩
theorem rule_bb557d6e4999_3 (e : Evidence) :
    review check_bb557d6e4999_3 e = outcome check_bb557d6e4999_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_3.context = .yes ∧ e.party check_bb557d6e4999_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_3.action = .yes ∧ qualification check_bb557d6e4999_3 e = .yes :=
  review_iff check_bb557d6e4999_3 e
example : tests check_bb557d6e4999_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十一条（节选）　上报审批的环境保护规划应当附有公众意见以及对公众意见采纳和不采纳情况的说明。
适用语境与履行义务
-/
def check_bb557d6e4999_11 : Rule :=
  ⟨"上报审批的环境保护规划", "上报审批的环境保护规划", "", "附有公众意见以及对公众意见采纳和不采纳情况的说明", .duty⟩
theorem rule_bb557d6e4999_11 (e : Evidence) :
    review check_bb557d6e4999_11 e = outcome check_bb557d6e4999_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_11.context = .yes ∧ e.party check_bb557d6e4999_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_11.action = .yes ∧ qualification check_bb557d6e4999_11 e = .yes :=
  review_iff check_bb557d6e4999_11 e
example : tests check_bb557d6e4999_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十七条（节选）　环境监测机构应当按照法律规定和监测规范的要求开展环境监测工作。
适用语境与履行义务
-/
def check_bb557d6e4999_17 : Rule :=
  ⟨"环境监测机构", "环境监测机构", "", "按照法律规定和监测规范的要求开展环境监测工作", .duty⟩
theorem rule_bb557d6e4999_17 (e : Evidence) :
    review check_bb557d6e4999_17 e = outcome check_bb557d6e4999_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_17.context = .yes ∧ e.party check_bb557d6e4999_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_17.action = .yes ∧ qualification check_bb557d6e4999_17 e = .yes :=
  review_iff check_bb557d6e4999_17 e
example : tests check_bb557d6e4999_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十七条（节选）　任何单位和个人向水体排放、倾倒污水、废水等废弃物，应当符合国家和地方规定的标准。
适用语境与履行义务
-/
def check_bb557d6e4999_27 : Rule :=
  ⟨"任何单位和个人向水体排放、倾倒污水、废水等废弃物", "任何单位和个人向水体排放、倾倒污水、废水等废弃物", "", "符合国家和地方规定的标准", .duty⟩
theorem rule_bb557d6e4999_27 (e : Evidence) :
    review check_bb557d6e4999_27 e = outcome check_bb557d6e4999_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_27.context = .yes ∧ e.party check_bb557d6e4999_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_27.action = .yes ∧ qualification check_bb557d6e4999_27 e = .yes :=
  review_iff check_bb557d6e4999_27 e
example : tests check_bb557d6e4999_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十一条（节选）　大型电磁辐射发射设施或者高频设备电磁辐射超过国家规定限值的，应当采取措施降低电磁辐射值。
适用语境与履行义务
-/
def check_bb557d6e4999_31 : Rule :=
  ⟨"大型电磁辐射发射设施或者高频设备电磁辐射超过国家规定限值的", "大型电磁辐射发射设施或者高频设备电磁辐射超过国家规定限值的", "", "采取措施降低电磁辐射值", .duty⟩
theorem rule_bb557d6e4999_31 (e : Evidence) :
    review check_bb557d6e4999_31 e = outcome check_bb557d6e4999_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_31.context = .yes ∧ e.party check_bb557d6e4999_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_31.action = .yes ∧ qualification check_bb557d6e4999_31 e = .yes :=
  review_iff check_bb557d6e4999_31 e
example : tests check_bb557d6e4999_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十三条（节选）　公民、法人和其他组织应当按照规定对生活垃圾进行分类投放，减少日常生活废弃物对环境造成的损害。
适用语境与履行义务
-/
def check_bb557d6e4999_33 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "按照规定对生活垃圾进行分类投放，减少日常生活废弃物对环境造成的损害", .duty⟩
theorem rule_bb557d6e4999_33 (e : Evidence) :
    review check_bb557d6e4999_33 e = outcome check_bb557d6e4999_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_33.context = .yes ∧ e.party check_bb557d6e4999_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_33.action = .yes ∧ qualification check_bb557d6e4999_33 e = .yes :=
  review_iff check_bb557d6e4999_33 e
example : tests check_bb557d6e4999_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十七条（节选）　使用家用电器、乐器或者进行其他室内娱乐活动，应当控制音量或者采取其他有效措施，避免干扰周边居民正常生活。
适用语境与履行义务
-/
def check_bb557d6e4999_37 : Rule :=
  ⟨"使用家用电器、乐器或者进行其他室内娱乐活动", "使用家用电器、乐器或者进行其他室内娱乐活动", "", "控制音量或者采取其他有效措施，避免干扰周边居民正常生活", .duty⟩
theorem rule_bb557d6e4999_37 (e : Evidence) :
    review check_bb557d6e4999_37 e = outcome check_bb557d6e4999_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_37.context = .yes ∧ e.party check_bb557d6e4999_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_37.action = .yes ∧ qualification check_bb557d6e4999_37 e = .yes :=
  review_iff check_bb557d6e4999_37 e
example : tests check_bb557d6e4999_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十三条（节选）　重点排污单位应当按照县级以上人民政府生态环境主管部门的要求和国家环境监测规范的规定开展排污状况的自行监测或者委托环境监测机构监测，定期向社会公布监测结果。
适用语境与履行义务
-/
def check_bb557d6e4999_43 : Rule :=
  ⟨"重点排污单位", "重点排污单位", "", "按照县级以上人民政府生态环境主管部门的要求和国家环境监测规范的规定开展排污状况的自行监测或者委托环境监测机构监测，定期向社会公布监测结果", .duty⟩
theorem rule_bb557d6e4999_43 (e : Evidence) :
    review check_bb557d6e4999_43 e = outcome check_bb557d6e4999_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_43.context = .yes ∧ e.party check_bb557d6e4999_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_43.action = .yes ∧ qualification check_bb557d6e4999_43 e = .yes :=
  review_iff check_bb557d6e4999_43 e
example : tests check_bb557d6e4999_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十八条（节选）　建设项目应当符合相关环境保护规划、主体功能区规划、环境功能区划、生态功能区划以及污染物排放总量控制指标的要求。
适用语境与履行义务
-/
def check_bb557d6e4999_48 : Rule :=
  ⟨"建设项目", "建设项目", "", "符合相关环境保护规划、主体功能区规划、环境功能区划、生态功能区划以及污染物排放总量控制指标的要求", .duty⟩
theorem rule_bb557d6e4999_48 (e : Evidence) :
    review check_bb557d6e4999_48 e = outcome check_bb557d6e4999_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_48.context = .yes ∧ e.party check_bb557d6e4999_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_48.action = .yes ∧ qualification check_bb557d6e4999_48 e = .yes :=
  review_iff check_bb557d6e4999_48 e
example : tests check_bb557d6e4999_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四条（节选）　电信设施建设和保护应当遵循统筹规划、适度超前、合理布局、资源共享、安全可靠和绿色协调的原则。
适用语境与履行义务
-/
def check_26eca55bd551_4 : Rule :=
  ⟨"电信设施建设和保护", "电信设施建设和保护", "", "遵循统筹规划、适度超前、合理布局、资源共享、安全可靠和绿色协调的原则", .duty⟩
theorem rule_26eca55bd551_4 (e : Evidence) :
    review check_26eca55bd551_4 e = outcome check_26eca55bd551_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eca55bd551_4.context = .yes ∧ e.party check_26eca55bd551_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eca55bd551_4.action = .yes ∧ qualification check_26eca55bd551_4 e = .yes :=
  review_iff check_26eca55bd551_4 e
example : tests check_26eca55bd551_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十二条（节选）　自治区电信管理机构应当会同自治区人民政府城乡规划、国土资源、环境保护等有关部门组织编制全区电信设施专项规划。
适用语境与履行义务
-/
def check_26eca55bd551_12 : Rule :=
  ⟨"自治区电信管理机构", "自治区电信管理机构", "", "会同自治区人民政府城乡规划、国土资源、环境保护等有关部门组织编制全区电信设施专项规划", .duty⟩
theorem rule_26eca55bd551_12 (e : Evidence) :
    review check_26eca55bd551_12 e = outcome check_26eca55bd551_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eca55bd551_12.context = .yes ∧ e.party check_26eca55bd551_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eca55bd551_12.action = .yes ∧ qualification check_26eca55bd551_12 e = .yes :=
  review_iff check_26eca55bd551_12 e
example : tests check_26eca55bd551_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十六条（节选）　电信管线与其他地下管线设施进行平行、交叉建设时，应当符合城市地下管线设施建设的有关要求，采取适当措施，确保已建设施的安全，并承担相关费用。
适用语境与履行义务
-/
def check_26eca55bd551_36 : Rule :=
  ⟨"电信管线与其他地下管线设施进行平行、交叉建设时", "电信管线与其他地下管线设施进行平行、交叉建设时", "", "符合城市地下管线设施建设的有关要求，采取适当措施，确保已建设施的安全，并承担相关费用", .duty⟩
theorem rule_26eca55bd551_36 (e : Evidence) :
    review check_26eca55bd551_36 e = outcome check_26eca55bd551_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eca55bd551_36.context = .yes ∧ e.party check_26eca55bd551_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eca55bd551_36.action = .yes ∧ qualification check_26eca55bd551_36 e = .yes :=
  review_iff check_26eca55bd551_36 e
example : tests check_26eca55bd551_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十九条（节选）　对危害电信设施违法行为进行举报的单位和个人，电信设施产权人可以给予奖励。
适用语境与选择办理
-/
def check_26eca55bd551_39 : Rule :=
  ⟨"对危害电信设施违法行为进行举报的单位和个人", "电信设施产权人", "", "给予奖励", .choice⟩
theorem rule_26eca55bd551_39 (e : Evidence) :
    review check_26eca55bd551_39 e = outcome check_26eca55bd551_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eca55bd551_39.context = .yes ∧ e.party check_26eca55bd551_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eca55bd551_39.action = .yes ∧ qualification check_26eca55bd551_39 e = .yes :=
  review_iff check_26eca55bd551_39 e
example : tests check_26eca55bd551_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第九条（节选）　电梯的设计应当符合电梯安全技术规范以及相关标准要求。
适用语境与履行义务
-/
def check_aa9480b84d91_9 : Rule :=
  ⟨"电梯的设计", "电梯的设计", "", "符合电梯安全技术规范以及相关标准要求", .duty⟩
theorem rule_aa9480b84d91_9 (e : Evidence) :
    review check_aa9480b84d91_9 e = outcome check_aa9480b84d91_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_9.context = .yes ∧ e.party check_aa9480b84d91_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_9.action = .yes ∧ qualification check_aa9480b84d91_9 e = .yes :=
  review_iff check_aa9480b84d91_9 e
example : tests check_aa9480b84d91_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十八条（节选）　电梯使用管理单位应当对电梯使用履行安全管理义务、承担安全管理责任。
适用语境与履行义务
-/
def check_aa9480b84d91_18 : Rule :=
  ⟨"电梯使用管理单位", "电梯使用管理单位", "", "对电梯使用履行安全管理义务、承担安全管理责任", .duty⟩
theorem rule_aa9480b84d91_18 (e : Evidence) :
    review check_aa9480b84d91_18 e = outcome check_aa9480b84d91_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_18.context = .yes ∧ e.party check_aa9480b84d91_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_18.action = .yes ∧ qualification check_aa9480b84d91_18 e = .yes :=
  review_iff check_aa9480b84d91_18 e
example : tests check_aa9480b84d91_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十四条（节选）　公众聚集场所使用的电梯应当安装符合电梯安全技术规范以及相关标准要求的电梯安全运行监测系统。
适用语境与履行义务
-/
def check_aa9480b84d91_24 : Rule :=
  ⟨"公众聚集场所使用的电梯", "公众聚集场所使用的电梯", "", "安装符合电梯安全技术规范以及相关标准要求的电梯安全运行监测系统", .duty⟩
theorem rule_aa9480b84d91_24 (e : Evidence) :
    review check_aa9480b84d91_24 e = outcome check_aa9480b84d91_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_24.context = .yes ∧ e.party check_aa9480b84d91_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_24.action = .yes ∧ qualification check_aa9480b84d91_24 e = .yes :=
  review_iff check_aa9480b84d91_24 e
example : tests check_aa9480b84d91_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十六条（节选）　乘用的电梯发生故障时，乘客应当及时与电梯安全管理人员取得联系，服从电梯安全管理人员的指挥。
适用语境与履行义务
-/
def check_aa9480b84d91_26 : Rule :=
  ⟨"乘用的电梯发生故障时", "乘客", "", "及时与电梯安全管理人员取得联系，服从电梯安全管理人员的指挥", .duty⟩
theorem rule_aa9480b84d91_26 (e : Evidence) :
    review check_aa9480b84d91_26 e = outcome check_aa9480b84d91_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_26.context = .yes ∧ e.party check_aa9480b84d91_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_26.action = .yes ∧ qualification check_aa9480b84d91_26 e = .yes :=
  review_iff check_aa9480b84d91_26 e
example : tests check_aa9480b84d91_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十三条（节选）　电梯使用管理单位应当在电梯的显著位置公布安全评估结论。
适用语境与履行义务
-/
def check_aa9480b84d91_33 : Rule :=
  ⟨"电梯使用管理单位", "电梯使用管理单位", "", "在电梯的显著位置公布安全评估结论", .duty⟩
theorem rule_aa9480b84d91_33 (e : Evidence) :
    review check_aa9480b84d91_33 e = outcome check_aa9480b84d91_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_33.context = .yes ∧ e.party check_aa9480b84d91_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_33.action = .yes ∧ qualification check_aa9480b84d91_33 e = .yes :=
  review_iff check_aa9480b84d91_33 e
example : tests check_aa9480b84d91_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十七条（节选）　自治区和设区的市人民政府特种设备安全监督管理部门应当会同有关部门每年向社会发布本行政区域电梯安全状况报告。
适用语境与履行义务
-/
def check_aa9480b84d91_37 : Rule :=
  ⟨"自治区和设区的市人民政府特种设备安全监督管理部门", "自治区和设区的市人民政府特种设备安全监督管理部门", "", "会同有关部门每年向社会发布本行政区域电梯安全状况报告", .duty⟩
theorem rule_aa9480b84d91_37 (e : Evidence) :
    review check_aa9480b84d91_37 e = outcome check_aa9480b84d91_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_37.context = .yes ∧ e.party check_aa9480b84d91_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_37.action = .yes ∧ qualification check_aa9480b84d91_37 e = .yes :=
  review_iff check_aa9480b84d91_37 e
example : tests check_aa9480b84d91_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十八条（节选）　自治区人民政府知识产权主管部门应当会同有关部门建立数据知识产权保护机制，探索开展数据知识产权登记，依法保护数据收集、存储、加工、使用等活动中形成的知识产权，促进数据知识产权价值实现。
适用语境与履行义务
-/
def check_ce6ed26cd901_28 : Rule :=
  ⟨"自治区人民政府知识产权主管部门", "自治区人民政府知识产权主管部门", "", "会同有关部门建立数据知识产权保护机制，探索开展数据知识产权登记，依法保护数据收集、存储、加工、使用等活动中形成的知识产权，促进数据知识产权价值实现", .duty⟩
theorem rule_ce6ed26cd901_28 (e : Evidence) :
    review check_ce6ed26cd901_28 e = outcome check_ce6ed26cd901_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce6ed26cd901_28.context = .yes ∧ e.party check_ce6ed26cd901_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce6ed26cd901_28.action = .yes ∧ qualification check_ce6ed26cd901_28 e = .yes :=
  review_iff check_ce6ed26cd901_28 e
example : tests check_ce6ed26cd901_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十六条（节选）　自治区人民政府知识产权主管部门应当会同统计部门建立健全知识产权指标统计监测和评价制度，定期对知识产权发展情况开展统计监测和分析研判，规范知识产权统计数据的发布和共享。
适用语境与履行义务
-/
def check_ce6ed26cd901_36 : Rule :=
  ⟨"自治区人民政府知识产权主管部门", "自治区人民政府知识产权主管部门", "", "会同统计部门建立健全知识产权指标统计监测和评价制度，定期对知识产权发展情况开展统计监测和分析研判，规范知识产权统计数据的发布和共享", .duty⟩
theorem rule_ce6ed26cd901_36 (e : Evidence) :
    review check_ce6ed26cd901_36 e = outcome check_ce6ed26cd901_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce6ed26cd901_36.context = .yes ∧ e.party check_ce6ed26cd901_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce6ed26cd901_36.action = .yes ∧ qualification check_ce6ed26cd901_36 e = .yes :=
  review_iff check_ce6ed26cd901_36 e
example : tests check_ce6ed26cd901_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二条（节选）　在自治区行政区域内从事矿产资源勘查、开采和管理的单位和个人，必须遵守本条例。
适用语境与履行义务
-/
def check_965f39e06827_2 : Rule :=
  ⟨"在自治区行政区域内从事矿产资源勘查、开采和管理的单位和个人", "在自治区行政区域内从事矿产资源勘查、开采和管理的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_965f39e06827_2 (e : Evidence) :
    review check_965f39e06827_2 e = outcome check_965f39e06827_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_965f39e06827_2.context = .yes ∧ e.party check_965f39e06827_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_965f39e06827_2.action = .yes ∧ qualification check_965f39e06827_2 e = .yes :=
  review_iff check_965f39e06827_2 e
example : tests check_965f39e06827_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第三条（节选）　一卡通应用、服务与管理应当遵循统一规范、协作共享、高效便民、保障安全的原则。
适用语境与履行义务
-/
def check_65ff37285e87_3 : Rule :=
  ⟨"一卡通应用、服务与管理", "一卡通应用、服务与管理", "", "遵循统一规范、协作共享、高效便民、保障安全的原则", .duty⟩
theorem rule_65ff37285e87_3 (e : Evidence) :
    review check_65ff37285e87_3 e = outcome check_65ff37285e87_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ff37285e87_3.context = .yes ∧ e.party check_65ff37285e87_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ff37285e87_3.action = .yes ∧ qualification check_65ff37285e87_3 e = .yes :=
  review_iff check_65ff37285e87_3 e
example : tests check_65ff37285e87_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十五条（节选）　持卡人可以持社会保障卡享受列入一卡通应用目录的图书馆、博物馆、科技馆、美术馆、旅游景区等场所提供的便利服务。
适用语境与选择办理
-/
def check_65ff37285e87_15 : Rule :=
  ⟨"持卡人", "持卡人", "", "持社会保障卡享受列入一卡通应用目录的图书馆、博物馆、科技馆、美术馆、旅游景区等场所提供的便利服务", .choice⟩
theorem rule_65ff37285e87_15 (e : Evidence) :
    review check_65ff37285e87_15 e = outcome check_65ff37285e87_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ff37285e87_15.context = .yes ∧ e.party check_65ff37285e87_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ff37285e87_15.action = .yes ∧ qualification check_65ff37285e87_15 e = .yes :=
  review_iff check_65ff37285e87_15 e
example : tests check_65ff37285e87_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第二十一条（节选）　持卡人不得非法出租、出借、转让本人社会保障卡。
适用语境与禁止行为
-/
def check_65ff37285e87_21 : Rule :=
  ⟨"持卡人", "持卡人", "", "非法出租、出借、转让本人社会保障卡", .ban⟩
theorem rule_65ff37285e87_21 (e : Evidence) :
    review check_65ff37285e87_21 e = outcome check_65ff37285e87_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ff37285e87_21.context = .yes ∧ e.party check_65ff37285e87_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ff37285e87_21.action = .yes ∧ qualification check_65ff37285e87_21 e = .yes :=
  review_iff check_65ff37285e87_21 e
example : tests check_65ff37285e87_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四条（节选）　社会信用体系建设应当遵循政府推动、社会共建、统筹规划、信息共享、奖惩结合、权益保护的原则。
适用语境与履行义务
-/
def check_c7b050c547da_4 : Rule :=
  ⟨"社会信用体系建设", "社会信用体系建设", "", "遵循政府推动、社会共建、统筹规划、信息共享、奖惩结合、权益保护的原则", .duty⟩
theorem rule_c7b050c547da_4 (e : Evidence) :
    review check_c7b050c547da_4 e = outcome check_c7b050c547da_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_4.context = .yes ∧ e.party check_c7b050c547da_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_4.action = .yes ∧ qualification check_c7b050c547da_4 e = .yes :=
  review_iff check_c7b050c547da_4 e
example : tests check_c7b050c547da_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第七条（节选）　自治区、设区的市人民政府应当建设信用信息共享平台，汇集信用信息，提供信用信息服务，支撑信用信息应用等，发挥信用信息共享平台的枢纽作用，推动实现信用信息跨地区、跨部门、跨领域互联互通、共享共用。
适用语境与履行义务
-/
def check_c7b050c547da_7 : Rule :=
  ⟨"自治区、设区的市人民政府", "自治区、设区的市人民政府", "", "建设信用信息共享平台，汇集信用信息，提供信用信息服务，支撑信用信息应用等，发挥信用信息共享平台的枢纽作用，推动实现信用信息跨地区、跨部门、跨领域互联互通、共享共用", .duty⟩
theorem rule_c7b050c547da_7 (e : Evidence) :
    review check_c7b050c547da_7 e = outcome check_c7b050c547da_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_7.context = .yes ∧ e.party check_c7b050c547da_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_7.action = .yes ∧ qualification check_c7b050c547da_7 e = .yes :=
  review_iff check_c7b050c547da_7 e
example : tests check_c7b050c547da_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十三条（节选）　社会成员之间应当以诚相待、以信为本、信守承诺。
适用语境与履行义务
-/
def check_c7b050c547da_13 : Rule :=
  ⟨"社会成员之间", "社会成员之间", "", "以诚相待、以信为本、信守承诺", .duty⟩
theorem rule_c7b050c547da_13 (e : Evidence) :
    review check_c7b050c547da_13 e = outcome check_c7b050c547da_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_13.context = .yes ∧ e.party check_c7b050c547da_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_13.action = .yes ∧ qualification check_c7b050c547da_13 e = .yes :=
  review_iff check_c7b050c547da_13 e
example : tests check_c7b050c547da_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十四条（节选）　自治区、设区的市人民政府应当加强组织协调，运用互联网、大数据、人工智能等技术手段进行信用管理，促进社会信用体系与大数据融合发展，推动信用信息共享平台与金融信用信息基础数据库合作开放，与政务服务平台、企业信用信息公示系统以及其他重要业务应用系统实现互联互通、信息共享。
适用语境与履行义务
-/
def check_c7b050c547da_24 : Rule :=
  ⟨"自治区、设区的市人民政府", "自治区、设区的市人民政府", "", "加强组织协调，运用互联网、大数据、人工智能等技术手段进行信用管理，促进社会信用体系与大数据融合发展，推动信用信息共享平台与金融信用信息基础数据库合作开放，与政务服务平台、企业信用信息公示系统以及其他重要业务应用系统实现互联互通、信息共享", .duty⟩
theorem rule_c7b050c547da_24 (e : Evidence) :
    review check_c7b050c547da_24 e = outcome check_c7b050c547da_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_24.context = .yes ∧ e.party check_c7b050c547da_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_24.action = .yes ∧ qualification check_c7b050c547da_24 e = .yes :=
  review_iff check_c7b050c547da_24 e
example : tests check_c7b050c547da_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十六条（节选）　市场信用信息可以通过依法公开、信用主体主动公开、市场信用信息采集单位依法提供或者与信用主体约定的其他方式披露。
适用语境与选择办理
-/
def check_c7b050c547da_26 : Rule :=
  ⟨"市场信用信息", "市场信用信息", "", "通过依法公开、信用主体主动公开、市场信用信息采集单位依法提供或者与信用主体约定的其他方式披露", .choice⟩
theorem rule_c7b050c547da_26 (e : Evidence) :
    review check_c7b050c547da_26 e = outcome check_c7b050c547da_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_26.context = .yes ∧ e.party check_c7b050c547da_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_26.action = .yes ∧ qualification check_c7b050c547da_26 e = .yes :=
  review_iff check_c7b050c547da_26 e
example : tests check_c7b050c547da_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十八条（节选）　守信激励措施清单应当明确守信激励的实施对象、实施方式、实施主体等内容。
适用语境与履行义务
-/
def check_c7b050c547da_38 : Rule :=
  ⟨"守信激励措施清单", "守信激励措施清单", "", "明确守信激励的实施对象、实施方式、实施主体等内容", .duty⟩
theorem rule_c7b050c547da_38 (e : Evidence) :
    review check_c7b050c547da_38 e = outcome check_c7b050c547da_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_38.context = .yes ∧ e.party check_c7b050c547da_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_38.action = .yes ∧ qualification check_c7b050c547da_38 e = .yes :=
  review_iff check_c7b050c547da_38 e
example : tests check_c7b050c547da_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十一条（节选）　在执行全国失信惩戒措施基础清单的同时，地方性法规对失信惩戒措施有补充规定的，因社会治理、市场监督管理和公共服务的需要，自治区、设区的市人民政府发展改革部门会同有关部门可以制定适用于本地区的失信惩戒措施补充清单，并根据全国失信惩戒措施基础清单的更新情况和工作需要适时更新。
适用语境与选择办理
-/
def check_c7b050c547da_41 : Rule :=
  ⟨"在执行全国失信惩戒措施基础清单的同时，地方性法规对失信惩戒措施有补充规定的，因社会治理、市场监督管理和公共服务的需要", "自治区、设区的市人民政府发展改革部门会同有关部门", "", "制定适用于本地区的失信惩戒措施补充清单，并根据全国失信惩戒措施基础清单的更新情况和工作需要适时更新", .choice⟩
theorem rule_c7b050c547da_41 (e : Evidence) :
    review check_c7b050c547da_41 e = outcome check_c7b050c547da_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_41.context = .yes ∧ e.party check_c7b050c547da_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_41.action = .yes ∧ qualification check_c7b050c547da_41 e = .yes :=
  review_iff check_c7b050c547da_41 e
example : tests check_c7b050c547da_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十条（节选）　严重失信主体是法人或者非法人组织的，在记录其严重失信信息的同时，认定机关应当在其法定代表人、主要负责人、实际控制人和其他直接责任人员的个人信用记录中同步标注，并实施相应的惩戒措施。
适用语境与履行义务
-/
def check_c7b050c547da_50 : Rule :=
  ⟨"严重失信主体是法人或者非法人组织的，在记录其严重失信信息的同时", "认定机关", "", "在其法定代表人、主要负责人、实际控制人和其他直接责任人员的个人信用记录中同步标注，并实施相应的惩戒措施", .duty⟩
theorem rule_c7b050c547da_50 (e : Evidence) :
    review check_c7b050c547da_50 e = outcome check_c7b050c547da_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_50.context = .yes ∧ e.party check_c7b050c547da_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_50.action = .yes ∧ qualification check_c7b050c547da_50 e = .yes :=
  review_iff check_c7b050c547da_50 e
example : tests check_c7b050c547da_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十八条（节选）　任何向信用主体提供服务的单位和个人，不得将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体提供与该服务无关的信用信息。
适用语境与禁止行为
-/
def check_c7b050c547da_58 : Rule :=
  ⟨"任何向信用主体提供服务的单位和个人", "任何向信用主体提供服务的单位和个人", "", "将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体提供与该服务无关的信用信息", .ban⟩
theorem rule_c7b050c547da_58 (e : Evidence) :
    review check_c7b050c547da_58 e = outcome check_c7b050c547da_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_58.context = .yes ∧ e.party check_c7b050c547da_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_58.action = .yes ∧ qualification check_c7b050c547da_58 e = .yes :=
  review_iff check_c7b050c547da_58 e
example : tests check_c7b050c547da_58 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十九条（节选）　信用主体有权通过信用信息共享平台免费查询自身信用信息。
适用语境与行使权利
-/
def check_c7b050c547da_59 : Rule :=
  ⟨"信用主体", "信用主体", "", "通过信用信息共享平台免费查询自身信用信息", .right⟩
theorem rule_c7b050c547da_59 (e : Evidence) :
    review check_c7b050c547da_59 e = outcome check_c7b050c547da_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b050c547da_59.context = .yes ∧ e.party check_c7b050c547da_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b050c547da_59.action = .yes ∧ qualification check_c7b050c547da_59 e = .yes :=
  review_iff check_c7b050c547da_59 e
example : tests check_c7b050c547da_59 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三条（节选）　社会科学普及应当坚持中国共产党的领导，贯彻中国共产党的路线、方针、政策，培育和践行社会主义核心价值观。
适用语境与履行义务
-/
def check_9bac753f9712_3 : Rule :=
  ⟨"社会科学普及", "社会科学普及", "", "坚持中国共产党的领导，贯彻中国共产党的路线、方针、政策，培育和践行社会主义核心价值观", .duty⟩
theorem rule_9bac753f9712_3 (e : Evidence) :
    review check_9bac753f9712_3 e = outcome check_9bac753f9712_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bac753f9712_3.context = .yes ∧ e.party check_9bac753f9712_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bac753f9712_3.action = .yes ∧ qualification check_9bac753f9712_3 e = .yes :=
  review_iff check_9bac753f9712_3 e
example : tests check_9bac753f9712_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十条（节选）　社会科学普及工作应当坚持正确方向、科学态度，反对和抵制伪科学、封建迷信和邪教学说。
适用语境与履行义务
-/
def check_9bac753f9712_10 : Rule :=
  ⟨"社会科学普及工作", "社会科学普及工作", "", "坚持正确方向、科学态度，反对和抵制伪科学、封建迷信和邪教学说", .duty⟩
theorem rule_9bac753f9712_10 (e : Evidence) :
    review check_9bac753f9712_10 e = outcome check_9bac753f9712_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bac753f9712_10.context = .yes ∧ e.party check_9bac753f9712_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bac753f9712_10.action = .yes ∧ qualification check_9bac753f9712_10 e = .yes :=
  review_iff check_9bac753f9712_10 e
example : tests check_9bac753f9712_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十八条（节选）　各级干部教育培训机构应当将社会科学知识教育纳入培训计划，开设社会科学知识课程或者举办社会科学知识专题讲座。
适用语境与履行义务
-/
def check_9bac753f9712_18 : Rule :=
  ⟨"各级干部教育培训机构", "各级干部教育培训机构", "", "将社会科学知识教育纳入培训计划，开设社会科学知识课程或者举办社会科学知识专题讲座", .duty⟩
theorem rule_9bac753f9712_18 (e : Evidence) :
    review check_9bac753f9712_18 e = outcome check_9bac753f9712_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bac753f9712_18.context = .yes ∧ e.party check_9bac753f9712_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bac753f9712_18.action = .yes ∧ qualification check_9bac753f9712_18 e = .yes :=
  review_iff check_9bac753f9712_18 e
example : tests check_9bac753f9712_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十一条（节选）　社会科学普及基地应当充分发挥示范和辐射作用，普及社会科学知识。
适用语境与履行义务
-/
def check_9bac753f9712_21 : Rule :=
  ⟨"社会科学普及基地", "社会科学普及基地", "", "充分发挥示范和辐射作用，普及社会科学知识", .duty⟩
theorem rule_9bac753f9712_21 (e : Evidence) :
    review check_9bac753f9712_21 e = outcome check_9bac753f9712_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bac753f9712_21.context = .yes ∧ e.party check_9bac753f9712_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bac753f9712_21.action = .yes ∧ qualification check_9bac753f9712_21 e = .yes :=
  review_iff check_9bac753f9712_21 e
example : tests check_9bac753f9712_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十五条（节选）　社会科学工作者应当参与社会科学普及活动。
适用语境与履行义务
-/
def check_9bac753f9712_25 : Rule :=
  ⟨"社会科学工作者", "社会科学工作者", "", "参与社会科学普及活动", .duty⟩
theorem rule_9bac753f9712_25 (e : Evidence) :
    review check_9bac753f9712_25 e = outcome check_9bac753f9712_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bac753f9712_25.context = .yes ∧ e.party check_9bac753f9712_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bac753f9712_25.action = .yes ∧ qualification check_9bac753f9712_25 e = .yes :=
  review_iff check_9bac753f9712_25 e
example : tests check_9bac753f9712_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十九条（节选）　各级人民政府以及人民团体等可以采取购买服务、项目补贴或者奖励等方式，鼓励和支持企业事业单位、社会组织和个人提供社会科学普及服务。
适用语境与选择办理
-/
def check_9bac753f9712_29 : Rule :=
  ⟨"各级人民政府以及人民团体等", "各级人民政府以及人民团体等", "", "采取购买服务、项目补贴或者奖励等方式，鼓励和支持企业事业单位、社会组织和个人提供社会科学普及服务", .choice⟩
theorem rule_9bac753f9712_29 (e : Evidence) :
    review check_9bac753f9712_29 e = outcome check_9bac753f9712_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bac753f9712_29.context = .yes ∧ e.party check_9bac753f9712_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bac753f9712_29.action = .yes ∧ qualification check_9bac753f9712_29 e = .yes :=
  review_iff check_9bac753f9712_29 e
example : tests check_9bac753f9712_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十二条（节选）　任何单位和个人不得伪造或者出具虚假的施行人工终止妊娠手术需要的证明文件。
适用语境与禁止行为
-/
def check_ff5086ee6d4a_12 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "伪造或者出具虚假的施行人工终止妊娠手术需要的证明文件", .ban⟩
theorem rule_ff5086ee6d4a_12 (e : Evidence) :
    review check_ff5086ee6d4a_12 e = outcome check_ff5086ee6d4a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_12.context = .yes ∧ e.party check_ff5086ee6d4a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_12.action = .yes ∧ qualification check_ff5086ee6d4a_12 e = .yes :=
  review_iff check_ff5086ee6d4a_12 e
example : tests check_ff5086ee6d4a_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十四条（节选）　卫生行政部门或者人口和计划生育行政部门在接受备案时，应当书面告知购置人管理、使用该设备的有关规定和要求。
适用语境与履行义务
-/
def check_ff5086ee6d4a_14 : Rule :=
  ⟨"卫生行政部门或者人口和计划生育行政部门在接受备案时", "卫生行政部门或者人口和计划生育行政部门在接受备案时", "", "书面告知购置人管理、使用该设备的有关规定和要求", .duty⟩
theorem rule_ff5086ee6d4a_14 (e : Evidence) :
    review check_ff5086ee6d4a_14 e = outcome check_ff5086ee6d4a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_14.context = .yes ∧ e.party check_ff5086ee6d4a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_14.action = .yes ∧ qualification check_ff5086ee6d4a_14 e = .yes :=
  review_iff check_ff5086ee6d4a_14 e
example : tests check_ff5086ee6d4a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十条（节选）　举报内容经查证属实的，应当给予举报人奖励。
适用语境与履行义务
-/
def check_ff5086ee6d4a_20 : Rule :=
  ⟨"举报内容经查证属实的", "举报内容经查证属实的", "", "给予举报人奖励", .duty⟩
theorem rule_ff5086ee6d4a_20 (e : Evidence) :
    review check_ff5086ee6d4a_20 e = outcome check_ff5086ee6d4a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_20.context = .yes ∧ e.party check_ff5086ee6d4a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_20.action = .yes ∧ qualification check_ff5086ee6d4a_20 e = .yes :=
  review_iff check_ff5086ee6d4a_20 e
example : tests check_ff5086ee6d4a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十四条（节选）　私营企业依法可以与外来投资者举办合资经营企业、合作经营企业，承揽来料加工、来样定制、来件装配业务，从事补偿贸易，开展贸易业务。
适用语境与选择办理
-/
def check_7a9b32ae00ee_14 : Rule :=
  ⟨"私营企业依法", "私营企业依法", "", "与外来投资者举办合资经营企业、合作经营企业，承揽来料加工、来样定制、来件装配业务，从事补偿贸易，开展贸易业务", .choice⟩
theorem rule_7a9b32ae00ee_14 (e : Evidence) :
    review check_7a9b32ae00ee_14 e = outcome check_7a9b32ae00ee_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9b32ae00ee_14.context = .yes ∧ e.party check_7a9b32ae00ee_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9b32ae00ee_14.action = .yes ∧ qualification check_7a9b32ae00ee_14 e = .yes :=
  review_iff check_7a9b32ae00ee_14 e
example : tests check_7a9b32ae00ee_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十七条（节选）　私营企业从业人员有权申报并依法取得相应的专业技术任职资格。
适用语境与行使权利
-/
def check_7a9b32ae00ee_17 : Rule :=
  ⟨"私营企业从业人员", "私营企业从业人员", "", "申报并依法取得相应的专业技术任职资格", .right⟩
theorem rule_7a9b32ae00ee_17 (e : Evidence) :
    review check_7a9b32ae00ee_17 e = outcome check_7a9b32ae00ee_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9b32ae00ee_17.context = .yes ∧ e.party check_7a9b32ae00ee_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9b32ae00ee_17.action = .yes ∧ qualification check_7a9b32ae00ee_17 e = .yes :=
  review_iff check_7a9b32ae00ee_17 e
example : tests check_7a9b32ae00ee_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第五条（节选）　科协应当组织和团结科学技术工作者贯彻国家科学技术工作的法律、法规和基本方针。
适用语境与履行义务
-/
def check_bcadcf823a91_5 : Rule :=
  ⟨"科协", "科协", "", "组织和团结科学技术工作者贯彻国家科学技术工作的法律、法规和基本方针", .duty⟩
theorem rule_bcadcf823a91_5 (e : Evidence) :
    review check_bcadcf823a91_5 e = outcome check_bcadcf823a91_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcadcf823a91_5.context = .yes ∧ e.party check_bcadcf823a91_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcadcf823a91_5.action = .yes ∧ qualification check_bcadcf823a91_5 e = .yes :=
  review_iff check_bcadcf823a91_5 e
example : tests check_bcadcf823a91_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第七条（节选）　科协应当开展国内、国际民间学术交流与科学技术合作，发展同国际科学技术组织和境外学术团体及科学技术工作者的友好交往。
适用语境与履行义务
-/
def check_bcadcf823a91_7 : Rule :=
  ⟨"科协", "科协", "", "开展国内、国际民间学术交流与科学技术合作，发展同国际科学技术组织和境外学术团体及科学技术工作者的友好交往", .duty⟩
theorem rule_bcadcf823a91_7 (e : Evidence) :
    review check_bcadcf823a91_7 e = outcome check_bcadcf823a91_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcadcf823a91_7.context = .yes ∧ e.party check_bcadcf823a91_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcadcf823a91_7.action = .yes ∧ qualification check_bcadcf823a91_7 e = .yes :=
  review_iff check_bcadcf823a91_7 e
example : tests check_bcadcf823a91_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第八条（节选）　科协应当普及科学知识，推广先进科学技术，开展青少年科学技术教育活动，协同有关部门开展继续教育和技术培训工作。
适用语境与履行义务
-/
def check_bcadcf823a91_8 : Rule :=
  ⟨"科协", "科协", "", "普及科学知识，推广先进科学技术，开展青少年科学技术教育活动，协同有关部门开展继续教育和技术培训工作", .duty⟩
theorem rule_bcadcf823a91_8 (e : Evidence) :
    review check_bcadcf823a91_8 e = outcome check_bcadcf823a91_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcadcf823a91_8.context = .yes ∧ e.party check_bcadcf823a91_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcadcf823a91_8.action = .yes ∧ qualification check_bcadcf823a91_8 e = .yes :=
  review_iff check_bcadcf823a91_8 e
example : tests check_bcadcf823a91_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十八条（节选）　科协的经费支出应当执行国家有关规定，主要用于科协章程所规定的业务活动和事业发展，并接受人民政府有关部门的审计、检查和监督。
适用语境与履行义务
-/
def check_bcadcf823a91_18 : Rule :=
  ⟨"科协的经费支出", "科协的经费支出", "", "执行国家有关规定，主要用于科协章程所规定的业务活动和事业发展，并接受人民政府有关部门的审计、检查和监督", .duty⟩
theorem rule_bcadcf823a91_18 (e : Evidence) :
    review check_bcadcf823a91_18 e = outcome check_bcadcf823a91_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcadcf823a91_18.context = .yes ∧ e.party check_bcadcf823a91_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcadcf823a91_18.action = .yes ∧ qualification check_bcadcf823a91_18 e = .yes :=
  review_iff check_bcadcf823a91_18 e
example : tests check_bcadcf823a91_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第二十条（节选）　科协的合法财产受法律保护，任何组织和个人不得侵占。
适用语境与禁止行为
-/
def check_bcadcf823a91_20 : Rule :=
  ⟨"科协的合法财产受法律保护", "任何组织和个人", "", "侵占", .ban⟩
theorem rule_bcadcf823a91_20 (e : Evidence) :
    review check_bcadcf823a91_20 e = outcome check_bcadcf823a91_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcadcf823a91_20.context = .yes ∧ e.party check_bcadcf823a91_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcadcf823a91_20.action = .yes ∧ qualification check_bcadcf823a91_20 e = .yes :=
  review_iff check_bcadcf823a91_20 e
example : tests check_bcadcf823a91_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十一条（节选）　科研开发机构、高等院校、科学类社会团体、文化卫生等单位，应当组织、支持和鼓励科技人员、教师、文艺工作者、卫生医务人员及其他志愿者深入基层开展各种科普活动。
适用语境与履行义务
-/
def check_a2780e125de7_11 : Rule :=
  ⟨"科研开发机构、高等院校、科学类社会团体、文化卫生等单位", "科研开发机构、高等院校、科学类社会团体、文化卫生等单位", "", "组织、支持和鼓励科技人员、教师、文艺工作者、卫生医务人员及其他志愿者深入基层开展各种科普活动", .duty⟩
theorem rule_a2780e125de7_11 (e : Evidence) :
    review check_a2780e125de7_11 e = outcome check_a2780e125de7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2780e125de7_11.context = .yes ∧ e.party check_a2780e125de7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2780e125de7_11.action = .yes ∧ qualification check_a2780e125de7_11 e = .yes :=
  review_iff check_a2780e125de7_11 e
example : tests check_a2780e125de7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十五条（节选）　自治区人民政府应当统筹规划科学技术研究开发机构的布局，完善科学技术研究开发体系，整合符合相关条件、科研内容相同或者相近的科学技术研究事业单位，优化调整科研院所规模结构，健全科学技术研究开发机构运行和稳定支持机制，组建具有广西特色和优势的科学技术研究开发机构，提升科学技术研究开发机构创新能力。
适用语境与履行义务
-/
def check_54b7a84fb807_25 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "统筹规划科学技术研究开发机构的布局，完善科学技术研究开发体系，整合符合相关条件、科研内容相同或者相近的科学技术研究事业单位，优化调整科研院所规模结构，健全科学技术研究开发机构运行和稳定支持机制，组建具有广西特色和优势的科学技术研究开发机构，提升科学技术研究开发机构创新能力", .duty⟩
theorem rule_54b7a84fb807_25 (e : Evidence) :
    review check_54b7a84fb807_25 e = outcome check_54b7a84fb807_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_25.context = .yes ∧ e.party check_54b7a84fb807_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_25.action = .yes ∧ qualification check_54b7a84fb807_25 e = .yes :=
  review_iff check_54b7a84fb807_25 e
example : tests check_54b7a84fb807_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十九条（节选）　自治区人民政府及其有关部门应当完善利用财政性资金设立的科学技术研究开发机构的评估制度，建立综合评估与年度抽查评估相结合的长效评估机制，根据科学技术研究开发机构的性质、从事科研活动的类型，分类建立评估指标和评估方式。
适用语境与履行义务
-/
def check_54b7a84fb807_29 : Rule :=
  ⟨"自治区人民政府及其有关部门", "自治区人民政府及其有关部门", "", "完善利用财政性资金设立的科学技术研究开发机构的评估制度，建立综合评估与年度抽查评估相结合的长效评估机制，根据科学技术研究开发机构的性质、从事科研活动的类型，分类建立评估指标和评估方式", .duty⟩
theorem rule_54b7a84fb807_29 (e : Evidence) :
    review check_54b7a84fb807_29 e = outcome check_54b7a84fb807_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_29.context = .yes ∧ e.party check_54b7a84fb807_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_29.action = .yes ∧ qualification check_54b7a84fb807_29 e = .yes :=
  review_iff check_54b7a84fb807_29 e
example : tests check_54b7a84fb807_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十条（节选）　自治区人民政府和有关设区的市人民政府应当支持高等院校建设一流大学和一流学科，创建各类科技创新平台和科学技术研究开发机构。
适用语境与履行义务
-/
def check_54b7a84fb807_30 : Rule :=
  ⟨"自治区人民政府和有关设区的市人民政府", "自治区人民政府和有关设区的市人民政府", "", "支持高等院校建设一流大学和一流学科，创建各类科技创新平台和科学技术研究开发机构", .duty⟩
theorem rule_54b7a84fb807_30 (e : Evidence) :
    review check_54b7a84fb807_30 e = outcome check_54b7a84fb807_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_30.context = .yes ∧ e.party check_54b7a84fb807_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_30.action = .yes ∧ qualification check_54b7a84fb807_30 e = .yes :=
  review_iff check_54b7a84fb807_30 e
example : tests check_54b7a84fb807_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十二条（节选）　高等院校应当以促进产学研用融合为导向，增设特色型科技创新人才专业。
适用语境与履行义务
-/
def check_54b7a84fb807_32 : Rule :=
  ⟨"高等院校", "高等院校", "", "以促进产学研用融合为导向，增设特色型科技创新人才专业", .duty⟩
theorem rule_54b7a84fb807_32 (e : Evidence) :
    review check_54b7a84fb807_32 e = outcome check_54b7a84fb807_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_32.context = .yes ∧ e.party check_54b7a84fb807_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_32.action = .yes ∧ qualification check_54b7a84fb807_32 e = .yes :=
  review_iff check_54b7a84fb807_32 e
example : tests check_54b7a84fb807_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十一条（节选）　有关县级以上人民政府应当健全传统产业改造提升机制，加快企业技术改造和设备更新，推动糖业、有色金属、机械、汽车、冶金、建材、石化化工、食品等传统优势产业向高端化、智能化、绿色化转型升级。
适用语境与履行义务
-/
def check_54b7a84fb807_51 : Rule :=
  ⟨"有关县级以上人民政府", "有关县级以上人民政府", "", "健全传统产业改造提升机制，加快企业技术改造和设备更新，推动糖业、有色金属、机械、汽车、冶金、建材、石化化工、食品等传统优势产业向高端化、智能化、绿色化转型升级", .duty⟩
theorem rule_54b7a84fb807_51 (e : Evidence) :
    review check_54b7a84fb807_51 e = outcome check_54b7a84fb807_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_51.context = .yes ∧ e.party check_54b7a84fb807_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_51.action = .yes ∧ qualification check_54b7a84fb807_51 e = .yes :=
  review_iff check_54b7a84fb807_51 e
example : tests check_54b7a84fb807_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十五条（节选）　税务机关依法查询从事生产、经营的纳税人开立的账户、利息总额、期末余额信息以及数额较大的单笔资金往来相关信息，有关银行和其他金融机构应当予以支持并依法提供。
适用语境与履行义务
-/
def check_7fee84fa050b_25 : Rule :=
  ⟨"税务机关依法查询从事生产、经营的纳税人开立的账户、利息总额、期末余额信息以及数额较大的单笔资金往来相关信息", "有关银行和其他金融机构", "", "予以支持并依法提供", .duty⟩
theorem rule_7fee84fa050b_25 (e : Evidence) :
    review check_7fee84fa050b_25 e = outcome check_7fee84fa050b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fee84fa050b_25.context = .yes ∧ e.party check_7fee84fa050b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fee84fa050b_25.action = .yes ∧ qualification check_7fee84fa050b_25 e = .yes :=
  review_iff check_7fee84fa050b_25 e
example : tests check_7fee84fa050b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十五条（节选）　检举的违反税收法律法规行为，经税务机关查证属实的，应当按照有关规定对检举人给予奖励。
适用语境与履行义务
-/
def check_7fee84fa050b_35 : Rule :=
  ⟨"检举的违反税收法律法规行为，经税务机关查证属实的", "检举的违反税收法律法规行为，经税务机关查证属实的", "", "按照有关规定对检举人给予奖励", .duty⟩
theorem rule_7fee84fa050b_35 (e : Evidence) :
    review check_7fee84fa050b_35 e = outcome check_7fee84fa050b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fee84fa050b_35.context = .yes ∧ e.party check_7fee84fa050b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fee84fa050b_35.action = .yes ∧ qualification check_7fee84fa050b_35 e = .yes :=
  review_iff check_7fee84fa050b_35 e
example : tests check_7fee84fa050b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十条（节选）　公民应当重视自身心理健康，学习心理健康知识，提高心理健康素养。
适用语境与履行义务
-/
def check_84890e31113d_10 : Rule :=
  ⟨"公民", "公民", "", "重视自身心理健康，学习心理健康知识，提高心理健康素养", .duty⟩
theorem rule_84890e31113d_10 (e : Evidence) :
    review check_84890e31113d_10 e = outcome check_84890e31113d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_10.context = .yes ∧ e.party check_84890e31113d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_10.action = .yes ∧ qualification check_84890e31113d_10 e = .yes :=
  review_iff check_84890e31113d_10 e
example : tests check_84890e31113d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十二条（节选）　村（居）民委员会应当为精神障碍患者家庭提供帮助，为精神障碍患者融入社会创造条件。
适用语境与履行义务
-/
def check_84890e31113d_22 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "为精神障碍患者家庭提供帮助，为精神障碍患者融入社会创造条件", .duty⟩
theorem rule_84890e31113d_22 (e : Evidence) :
    review check_84890e31113d_22 e = outcome check_84890e31113d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_22.context = .yes ∧ e.party check_84890e31113d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_22.action = .yes ∧ qualification check_84890e31113d_22 e = .yes :=
  review_iff check_84890e31113d_22 e
example : tests check_84890e31113d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十六条（节选）　精神障碍患者有意愿在精神障碍社区康复机构从事生产劳动的，精神障碍社区康复机构可以根据患者的实际情况，安排其从事力所能及的工作，并保障其获得相应报酬。
适用语境与选择办理
-/
def check_84890e31113d_26 : Rule :=
  ⟨"精神障碍患者有意愿在精神障碍社区康复机构从事生产劳动的", "精神障碍社区康复机构", "", "根据患者的实际情况，安排其从事力所能及的工作，并保障其获得相应报酬", .choice⟩
theorem rule_84890e31113d_26 (e : Evidence) :
    review check_84890e31113d_26 e = outcome check_84890e31113d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_26.context = .yes ∧ e.party check_84890e31113d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_26.action = .yes ∧ qualification check_84890e31113d_26 e = .yes :=
  review_iff check_84890e31113d_26 e
example : tests check_84890e31113d_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二十七条（节选）　成年家庭成员应当协助监护人对精神障碍患者进行照护。
适用语境与履行义务
-/
def check_84890e31113d_27 : Rule :=
  ⟨"成年家庭成员", "成年家庭成员", "", "协助监护人对精神障碍患者进行照护", .duty⟩
theorem rule_84890e31113d_27 (e : Evidence) :
    review check_84890e31113d_27 e = outcome check_84890e31113d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_27.context = .yes ∧ e.party check_84890e31113d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_27.action = .yes ∧ qualification check_84890e31113d_27 e = .yes :=
  review_iff check_84890e31113d_27 e
example : tests check_84890e31113d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十一条（节选）　乡镇卫生院、社区卫生服务中心、社区卫生服务站、村卫生室应当按照规定，配合有关部门定期开展辖区内严重精神障碍患者筛查工作。
适用语境与履行义务
-/
def check_84890e31113d_31 : Rule :=
  ⟨"乡镇卫生院、社区卫生服务中心、社区卫生服务站、村卫生室", "乡镇卫生院、社区卫生服务中心、社区卫生服务站、村卫生室", "", "按照规定，配合有关部门定期开展辖区内严重精神障碍患者筛查工作", .duty⟩
theorem rule_84890e31113d_31 (e : Evidence) :
    review check_84890e31113d_31 e = outcome check_84890e31113d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_31.context = .yes ∧ e.party check_84890e31113d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_31.action = .yes ∧ qualification check_84890e31113d_31 e = .yes :=
  review_iff check_84890e31113d_31 e
example : tests check_84890e31113d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十四条（节选）　县级以上人民政府应当采取措施，加强精神卫生专门人才队伍建设。
适用语境与履行义务
-/
def check_84890e31113d_34 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取措施，加强精神卫生专门人才队伍建设", .duty⟩
theorem rule_84890e31113d_34 (e : Evidence) :
    review check_84890e31113d_34 e = outcome check_84890e31113d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_34.context = .yes ∧ e.party check_84890e31113d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_34.action = .yes ∧ qualification check_84890e31113d_34 e = .yes :=
  review_iff check_84890e31113d_34 e
example : tests check_84890e31113d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十五条（节选）　全社会应当尊重精神卫生工作人员。
适用语境与履行义务
-/
def check_84890e31113d_35 : Rule :=
  ⟨"全社会", "全社会", "", "尊重精神卫生工作人员", .duty⟩
theorem rule_84890e31113d_35 (e : Evidence) :
    review check_84890e31113d_35 e = outcome check_84890e31113d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_35.context = .yes ∧ e.party check_84890e31113d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_35.action = .yes ∧ qualification check_84890e31113d_35 e = .yes :=
  review_iff check_84890e31113d_35 e
example : tests check_84890e31113d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第三条（节选）　红树林资源保护和管理应当遵循生态优先、科学规划、社会参与、合理利用和可持续发展的原则。
适用语境与履行义务
-/
def check_22f85990662f_3 : Rule :=
  ⟨"红树林资源保护和管理", "红树林资源保护和管理", "", "遵循生态优先、科学规划、社会参与、合理利用和可持续发展的原则", .duty⟩
theorem rule_22f85990662f_3 (e : Evidence) :
    review check_22f85990662f_3 e = outcome check_22f85990662f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_22f85990662f_3.context = .yes ∧ e.party check_22f85990662f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22f85990662f_3.action = .yes ∧ qualification check_22f85990662f_3 e = .yes :=
  review_iff check_22f85990662f_3 e
example : tests check_22f85990662f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十一条（节选）　在自然保护区实验区、自然公园采摘红树林果实，应当按照所在地县级人民政府林业主管部门或者自然保护地管理机构规定的时间、范围、方式和数量进行。
适用语境与履行义务
-/
def check_22f85990662f_21 : Rule :=
  ⟨"在自然保护区实验区、自然公园采摘红树林果实", "在自然保护区实验区、自然公园采摘红树林果实", "", "按照所在地县级人民政府林业主管部门或者自然保护地管理机构规定的时间、范围、方式和数量进行", .duty⟩
theorem rule_22f85990662f_21 (e : Evidence) :
    review check_22f85990662f_21 e = outcome check_22f85990662f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_22f85990662f_21.context = .yes ∧ e.party check_22f85990662f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22f85990662f_21.action = .yes ∧ qualification check_22f85990662f_21 e = .yes :=
  review_iff check_22f85990662f_21 e
example : tests check_22f85990662f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第九条（节选）　县级以上人民政府对列入名录的红色资源应当登记建档、妥善管理。
适用语境与履行义务
-/
def check_0e52eec342f2_9 : Rule :=
  ⟨"县级以上人民政府对列入名录的红色资源", "县级以上人民政府对列入名录的红色资源", "", "登记建档、妥善管理", .duty⟩
theorem rule_0e52eec342f2_9 (e : Evidence) :
    review check_0e52eec342f2_9 e = outcome check_0e52eec342f2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_9.context = .yes ∧ e.party check_0e52eec342f2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_9.action = .yes ∧ qualification check_0e52eec342f2_9 e = .yes :=
  review_iff check_0e52eec342f2_9 e
example : tests check_0e52eec342f2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十条（节选）　红色资源名录应当载明红色资源的名称、类型、产权归属、文化内涵、历史价值、保护责任人。
适用语境与履行义务
-/
def check_0e52eec342f2_10 : Rule :=
  ⟨"红色资源名录", "红色资源名录", "", "载明红色资源的名称、类型、产权归属、文化内涵、历史价值、保护责任人", .duty⟩
theorem rule_0e52eec342f2_10 (e : Evidence) :
    review check_0e52eec342f2_10 e = outcome check_0e52eec342f2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_10.context = .yes ∧ e.party check_0e52eec342f2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_10.action = .yes ∧ qualification check_0e52eec342f2_10 e = .yes :=
  review_iff check_0e52eec342f2_10 e
example : tests check_0e52eec342f2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十七条（节选）　县级以上人民政府在编制历史文化名城名镇名村、历史文化街区、历史建筑、风景名胜区、传统村落、乡村振兴以及文化和旅游等专项规划时，应当体现红色资源保护传承的要求。
适用语境与履行义务
-/
def check_0e52eec342f2_17 : Rule :=
  ⟨"县级以上人民政府在编制历史文化名城名镇名村、历史文化街区、历史建筑、风景名胜区、传统村落、乡村振兴以及文化和旅游等专项规划时", "县级以上人民政府在编制历史文化名城名镇名村、历史文化街区、历史建筑、风景名胜区、传统村落、乡村振兴以及文化和旅游等专项规划时", "", "体现红色资源保护传承的要求", .duty⟩
theorem rule_0e52eec342f2_17 (e : Evidence) :
    review check_0e52eec342f2_17 e = outcome check_0e52eec342f2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_17.context = .yes ∧ e.party check_0e52eec342f2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_17.action = .yes ∧ qualification check_0e52eec342f2_17 e = .yes :=
  review_iff check_0e52eec342f2_17 e
example : tests check_0e52eec342f2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十三条（节选）　机关、团体、乡村、社区、学校、企业事业单位等应当根据实际情况，结合重大历史事件、重要历史人物纪念日和中华民族传统节日等时间节点，依托红色资源组织开展红色主题活动或者纪念活动。
适用语境与履行义务
-/
def check_0e52eec342f2_33 : Rule :=
  ⟨"机关、团体、乡村、社区、学校、企业事业单位等", "机关、团体、乡村、社区、学校、企业事业单位等", "", "根据实际情况，结合重大历史事件、重要历史人物纪念日和中华民族传统节日等时间节点，依托红色资源组织开展红色主题活动或者纪念活动", .duty⟩
theorem rule_0e52eec342f2_33 (e : Evidence) :
    review check_0e52eec342f2_33 e = outcome check_0e52eec342f2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_33.context = .yes ∧ e.party check_0e52eec342f2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_33.action = .yes ∧ qualification check_0e52eec342f2_33 e = .yes :=
  review_iff check_0e52eec342f2_33 e
example : tests check_0e52eec342f2_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十六条（节选）　红色资源展陈内容和解说词应当经红色资源管理部门审查，把好政治关和史实关，确保准确性、完整性和权威性。
适用语境与履行义务
-/
def check_0e52eec342f2_36 : Rule :=
  ⟨"红色资源展陈内容和解说词", "红色资源展陈内容和解说词", "", "经红色资源管理部门审查，把好政治关和史实关，确保准确性、完整性和权威性", .duty⟩
theorem rule_0e52eec342f2_36 (e : Evidence) :
    review check_0e52eec342f2_36 e = outcome check_0e52eec342f2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_36.context = .yes ∧ e.party check_0e52eec342f2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_36.action = .yes ∧ qualification check_0e52eec342f2_36 e = .yes :=
  review_iff check_0e52eec342f2_36 e
example : tests check_0e52eec342f2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第四条（节选）　统计调查对象不得拒报、迟报和提供不真实的统计资料。
适用语境与禁止行为
-/
def check_a95482820f0a_4 : Rule :=
  ⟨"统计调查对象", "统计调查对象", "", "拒报、迟报和提供不真实的统计资料", .ban⟩
theorem rule_a95482820f0a_4 (e : Evidence) :
    review check_a95482820f0a_4 e = outcome check_a95482820f0a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95482820f0a_4.context = .yes ∧ e.party check_a95482820f0a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95482820f0a_4.action = .yes ∧ qualification check_a95482820f0a_4 e = .yes :=
  review_iff check_a95482820f0a_4 e
example : tests check_a95482820f0a_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第五条（节选）　统计人员应当具有执行统计任务所需的专业知识。
适用语境与履行义务
-/
def check_a95482820f0a_5 : Rule :=
  ⟨"统计人员", "统计人员", "", "具有执行统计任务所需的专业知识", .duty⟩
theorem rule_a95482820f0a_5 (e : Evidence) :
    review check_a95482820f0a_5 e = outcome check_a95482820f0a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95482820f0a_5.context = .yes ∧ e.party check_a95482820f0a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95482820f0a_5.action = .yes ∧ qualification check_a95482820f0a_5 e = .yes :=
  review_iff check_a95482820f0a_5 e
example : tests check_a95482820f0a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第十七条（节选）　各级人民政府统计机构和各主管部门、各企业事业组织，对在统计工作中取得显著成绩或者控告、检举、抵制统计违法行为表现突出的单位和个人，应当给予表彰或者奖励。
适用语境与履行义务
-/
def check_a95482820f0a_17 : Rule :=
  ⟨"各级人民政府统计机构和各主管部门、各企业事业组织，对在统计工作中取得显著成绩或者控告、检举、抵制统计违法行为表现突出的单位和个人", "各级人民政府统计机构和各主管部门、各企业事业组织，对在统计工作中取得显著成绩或者控告、检举、抵制统计违法行为表现突出的单位和个人", "", "给予表彰或者奖励", .duty⟩
theorem rule_a95482820f0a_17 (e : Evidence) :
    review check_a95482820f0a_17 e = outcome check_a95482820f0a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95482820f0a_17.context = .yes ∧ e.party check_a95482820f0a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95482820f0a_17.action = .yes ∧ qualification check_a95482820f0a_17 e = .yes :=
  review_iff check_a95482820f0a_17 e
example : tests check_a95482820f0a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十八条（节选）　职业学校、职业培训机构终止的，审批机关应当收回其办学许可证，销毁印章，注销登记，并监督处理好善后事宜。
适用语境与履行义务
-/
def check_389391b7d573_18 : Rule :=
  ⟨"职业学校、职业培训机构终止的", "审批机关", "", "收回其办学许可证，销毁印章，注销登记，并监督处理好善后事宜", .duty⟩
theorem rule_389391b7d573_18 (e : Evidence) :
    review check_389391b7d573_18 e = outcome check_389391b7d573_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_389391b7d573_18.context = .yes ∧ e.party check_389391b7d573_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_389391b7d573_18.action = .yes ∧ qualification check_389391b7d573_18 e = .yes :=
  review_iff check_389391b7d573_18 e
example : tests check_389391b7d573_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十八条（节选）　企业应当建立职工培训制度，配置与本企业职工职业教育相适应的培训设施、设备，合理安排职工培训时间，保证职工培训经费。
适用语境与履行义务
-/
def check_389391b7d573_38 : Rule :=
  ⟨"企业", "企业", "", "建立职工培训制度，配置与本企业职工职业教育相适应的培训设施、设备，合理安排职工培训时间，保证职工培训经费", .duty⟩
theorem rule_389391b7d573_38 (e : Evidence) :
    review check_389391b7d573_38 e = outcome check_389391b7d573_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_389391b7d573_38.context = .yes ∧ e.party check_389391b7d573_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_389391b7d573_38.action = .yes ∧ qualification check_389391b7d573_38 e = .yes :=
  review_iff check_389391b7d573_38 e
example : tests check_389391b7d573_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十九条（节选）　企业、事业单位应当充分利用自身的条件和设备，免费接收职业学校、职业培训机构的学生、学员实习锻炼。
适用语境与履行义务
-/
def check_389391b7d573_39 : Rule :=
  ⟨"企业、事业单位", "企业、事业单位", "", "充分利用自身的条件和设备，免费接收职业学校、职业培训机构的学生、学员实习锻炼", .duty⟩
theorem rule_389391b7d573_39 (e : Evidence) :
    review check_389391b7d573_39 e = outcome check_389391b7d573_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_389391b7d573_39.context = .yes ∧ e.party check_389391b7d573_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_389391b7d573_39.action = .yes ∧ qualification check_389391b7d573_39 e = .yes :=
  review_iff check_389391b7d573_39 e
example : tests check_389391b7d573_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第五条（节选）　航道规划、建设、养护和保护应当坚持生态环保、资源节约优先，科学确定航道开发强度，合理布局水上接收设施或者水上服务区，接收、处理船舶污染物、废弃物，减少对自然资源和生态环境的影响，维护通航与生态系统的和谐统一。
适用语境与履行义务
-/
def check_d04208e346a6_5 : Rule :=
  ⟨"航道规划、建设、养护和保护", "航道规划、建设、养护和保护", "", "坚持生态环保、资源节约优先，科学确定航道开发强度，合理布局水上接收设施或者水上服务区，接收、处理船舶污染物、废弃物，减少对自然资源和生态环境的影响，维护通航与生态系统的和谐统一", .duty⟩
theorem rule_d04208e346a6_5 (e : Evidence) :
    review check_d04208e346a6_5 e = outcome check_d04208e346a6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_5.context = .yes ∧ e.party check_d04208e346a6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_5.action = .yes ∧ qualification check_d04208e346a6_5 e = .yes :=
  review_iff check_d04208e346a6_5 e
example : tests check_d04208e346a6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第八条（节选）　航道应当划分技术等级，航道技术等级包括现状技术等级和发展规划技术等级。
适用语境与履行义务
-/
def check_d04208e346a6_8 : Rule :=
  ⟨"航道", "航道", "", "划分技术等级，航道技术等级包括现状技术等级和发展规划技术等级", .duty⟩
theorem rule_d04208e346a6_8 (e : Evidence) :
    review check_d04208e346a6_8 e = outcome check_d04208e346a6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_8.context = .yes ∧ e.party check_d04208e346a6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_8.action = .yes ∧ qualification check_d04208e346a6_8 e = .yes :=
  review_iff check_d04208e346a6_8 e
example : tests check_d04208e346a6_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十一条（节选）　港航机构依法从事勘测、疏浚、抛泥、吹填、清障、维修航道设施和设置航标等航道建设、养护作业，任何单位或者个人不得非法阻挠、干涉或者索取费用。
适用语境与禁止行为
-/
def check_d04208e346a6_11 : Rule :=
  ⟨"港航机构依法从事勘测、疏浚、抛泥、吹填、清障、维修航道设施和设置航标等航道建设、养护作业", "任何单位或者个人", "", "非法阻挠、干涉或者索取费用", .ban⟩
theorem rule_d04208e346a6_11 (e : Evidence) :
    review check_d04208e346a6_11 e = outcome check_d04208e346a6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_11.context = .yes ∧ e.party check_d04208e346a6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_11.action = .yes ∧ qualification check_d04208e346a6_11 e = .yes :=
  review_iff check_d04208e346a6_11 e
example : tests check_d04208e346a6_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十三条（节选）　在通航河流上建设永久性拦河闸坝，建设单位应当按照航道发展规划技术等级建设通航建筑物。
适用语境与履行义务
-/
def check_d04208e346a6_13 : Rule :=
  ⟨"在通航河流上建设永久性拦河闸坝", "建设单位", "", "按照航道发展规划技术等级建设通航建筑物", .duty⟩
theorem rule_d04208e346a6_13 (e : Evidence) :
    review check_d04208e346a6_13 e = outcome check_d04208e346a6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_13.context = .yes ∧ e.party check_d04208e346a6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_13.action = .yes ∧ qualification check_d04208e346a6_13 e = .yes :=
  review_iff check_d04208e346a6_13 e
example : tests check_d04208e346a6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十九条（节选）　在航道和航道保护范围内采砂，不得损害航道通航条件。
适用语境与禁止行为
-/
def check_d04208e346a6_29 : Rule :=
  ⟨"在航道和航道保护范围内采砂", "在航道和航道保护范围内采砂", "", "损害航道通航条件", .ban⟩
theorem rule_d04208e346a6_29 (e : Evidence) :
    review check_d04208e346a6_29 e = outcome check_d04208e346a6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_29.context = .yes ∧ e.party check_d04208e346a6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_29.action = .yes ∧ qualification check_d04208e346a6_29 e = .yes :=
  review_iff check_d04208e346a6_29 e
example : tests check_d04208e346a6_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
