import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第三条（节选）　省人民代表大会常务委员会主任会议可以根据需要，决定省人民代表大会常务委员会会议安排公民旁听，并决定旁听会议的范围。
机构身份与可选事项记录
-/
def check_709ceb54c78c_3 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议", "根据需要，决定省人民代表大会常务委员会会议安排公民旁听，并决定旁听会议的范围", .permission⟩
theorem rule_709ceb54c78c_3 (e : Evidence) :
    review check_709ceb54c78c_3 e = finding check_709ceb54c78c_3.role true ↔ e.sameCase = true ∧
    e.identity check_709ceb54c78c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_709ceb54c78c_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_709ceb54c78c_3.office check_709ceb54c78c_3.remit = .yes :=
  seen_iff check_709ceb54c78c_3 e
example : tests check_709ceb54c78c_3 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第五条（节选）　县级以上人民政府地方金融监管机构负责本行政区域内金融服务、金融发展的综合协调和指导工作，并依照本条例规定对地方金融组织和相关金融活动实施监管。
机构身份与职责记录
-/
def check_071ecaa0feff_5 : Rule :=
  ⟨"县级以上人民政府地方金融监管机构", "本行政区域内金融服务、金融发展的综合协调和指导工作，并依照本条例规定对地方金融组织和相关金融活动实施监管", .responsible⟩
theorem rule_071ecaa0feff_5 (e : Evidence) :
    review check_071ecaa0feff_5 e = finding check_071ecaa0feff_5.role true ↔ e.sameCase = true ∧
    e.identity check_071ecaa0feff_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_071ecaa0feff_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_071ecaa0feff_5.office check_071ecaa0feff_5.remit = .yes :=
  seen_iff check_071ecaa0feff_5 e
example : tests check_071ecaa0feff_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第八条（节选）　人民法院应当依法履行审判职责，建立健全诉讼与非诉讼对接的纠纷化解机制，促进在程序适用、效力确认、法律指导等方面的有机衔接，推动纠纷多元化解。
机构身份与应办事项记录
-/
def check_9c7edd3960be_8 : Rule :=
  ⟨"人民法院", "依法履行审判职责，建立健全诉讼与非诉讼对接的纠纷化解机制，促进在程序适用、效力确认、法律指导等方面的有机衔接，推动纠纷多元化解", .duty⟩
theorem rule_9c7edd3960be_8 (e : Evidence) :
    review check_9c7edd3960be_8 e = finding check_9c7edd3960be_8.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_8.office check_9c7edd3960be_8.remit = .yes :=
  seen_iff check_9c7edd3960be_8 e
example : tests check_9c7edd3960be_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第九条（节选）　人民检察院应当依法履行法律监督职责，健全检察建议、检察宣告等制度，建立完善参与纠纷化解工作机制，做好相关工作。
机构身份与应办事项记录
-/
def check_9c7edd3960be_9 : Rule :=
  ⟨"人民检察院", "依法履行法律监督职责，健全检察建议、检察宣告等制度，建立完善参与纠纷化解工作机制，做好相关工作", .duty⟩
theorem rule_9c7edd3960be_9 (e : Evidence) :
    review check_9c7edd3960be_9 e = finding check_9c7edd3960be_9.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_9.office check_9c7edd3960be_9.remit = .yes :=
  seen_iff check_9c7edd3960be_9 e
example : tests check_9c7edd3960be_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十一条（节选）　司法行政部门负责指导人民调解工作，推动设立行业性、专业性人民调解组织，加强人民调解组织网络化建设，完善人民调解工作机制，促进人民调解与行政调解、司法调解的衔接联动，推动律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务组织参与纠纷化解。
机构身份与职责记录
-/
def check_9c7edd3960be_11 : Rule :=
  ⟨"司法行政部门", "指导人民调解工作，推动设立行业性、专业性人民调解组织，加强人民调解组织网络化建设，完善人民调解工作机制，促进人民调解与行政调解、司法调解的衔接联动，推动律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务组织参与纠纷化解", .responsible⟩
theorem rule_9c7edd3960be_11 (e : Evidence) :
    review check_9c7edd3960be_11 e = finding check_9c7edd3960be_11.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_11.office check_9c7edd3960be_11.remit = .yes :=
  seen_iff check_9c7edd3960be_11 e
example : tests check_9c7edd3960be_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十五条（节选）　村民委员会、居民委员会应当坚持村民会议、居民会议、村民代表会议、居民代表会议制度，健全人民调解组织，积极预防和化解矛盾纠纷。
机构身份与应办事项记录
-/
def check_9c7edd3960be_15 : Rule :=
  ⟨"村民委员会、居民委员会", "坚持村民会议、居民会议、村民代表会议、居民代表会议制度，健全人民调解组织，积极预防和化解矛盾纠纷", .duty⟩
theorem rule_9c7edd3960be_15 (e : Evidence) :
    review check_9c7edd3960be_15 e = finding check_9c7edd3960be_15.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_15.office check_9c7edd3960be_15.remit = .yes :=
  seen_iff check_9c7edd3960be_15 e
example : tests check_9c7edd3960be_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四十七条（节选）　妇女联合会应当充分发挥在婚姻家庭方面的工作优势，会同司法行政部门推动建立婚姻家庭纠纷人民调解委员会，参与调解涉及妇女合法权益的纠纷。
机构身份与应办事项记录
-/
def check_9c7edd3960be_47 : Rule :=
  ⟨"妇女联合会", "充分发挥在婚姻家庭方面的工作优势，会同司法行政部门推动建立婚姻家庭纠纷人民调解委员会，参与调解涉及妇女合法权益的纠纷", .duty⟩
theorem rule_9c7edd3960be_47 (e : Evidence) :
    review check_9c7edd3960be_47 e = finding check_9c7edd3960be_47.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_47.office check_9c7edd3960be_47.remit = .yes :=
  seen_iff check_9c7edd3960be_47 e
example : tests check_9c7edd3960be_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十三条（节选）　中级人民法院、基层人民法院应当构建诉讼与非诉讼对接平台。
机构身份与应办事项记录
-/
def check_9c7edd3960be_53 : Rule :=
  ⟨"中级人民法院、基层人民法院", "构建诉讼与非诉讼对接平台", .duty⟩
theorem rule_9c7edd3960be_53 (e : Evidence) :
    review check_9c7edd3960be_53 e = finding check_9c7edd3960be_53.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_53.office check_9c7edd3960be_53.remit = .yes :=
  seen_iff check_9c7edd3960be_53 e
example : tests check_9c7edd3960be_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十五条（节选）　国家机关、人民团体可以通过购买社会服务方式，将适合的纠纷化解工作委托社会力量办理，所需社会服务纳入本级人民政府购买服务指导性目录。
机构身份与可选事项记录
-/
def check_9c7edd3960be_55 : Rule :=
  ⟨"国家机关、人民团体", "通过购买社会服务方式，将适合的纠纷化解工作委托社会力量办理，所需社会服务纳入本级人民政府购买服务指导性目录", .permission⟩
theorem rule_9c7edd3960be_55 (e : Evidence) :
    review check_9c7edd3960be_55 e = finding check_9c7edd3960be_55.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_55.office check_9c7edd3960be_55.remit = .yes :=
  seen_iff check_9c7edd3960be_55 e
example : tests check_9c7edd3960be_55 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十七条（节选）　有关国家机关、人民团体和其他社会组织应当完善调解员培训机制，定期组织业务培训，提高其职业道德水平，推动调解员专业化建设。
机构身份与应办事项记录
-/
def check_9c7edd3960be_57 : Rule :=
  ⟨"有关国家机关、人民团体和其他社会组织", "完善调解员培训机制，定期组织业务培训，提高其职业道德水平，推动调解员专业化建设", .duty⟩
theorem rule_9c7edd3960be_57 (e : Evidence) :
    review check_9c7edd3960be_57 e = finding check_9c7edd3960be_57.role true ↔ e.sameCase = true ∧
    e.identity check_9c7edd3960be_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c7edd3960be_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c7edd3960be_57.office check_9c7edd3960be_57.remit = .yes :=
  seen_iff check_9c7edd3960be_57 e
example : tests check_9c7edd3960be_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第五条（节选）　县级以上人民政府教育行政部门主管本行政区域内的学生体质健康促进工作，负责对学生体质健康促进工作的监督、检查和指导。
机构身份与职责记录
-/
def check_a63d5fe1ef8c_5 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "本行政区域内的学生体质健康促进工作，负责对学生体质健康促进工作的监督、检查和指导", .responsible⟩
theorem rule_a63d5fe1ef8c_5 (e : Evidence) :
    review check_a63d5fe1ef8c_5 e = finding check_a63d5fe1ef8c_5.role true ↔ e.sameCase = true ∧
    e.identity check_a63d5fe1ef8c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a63d5fe1ef8c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a63d5fe1ef8c_5.office check_a63d5fe1ef8c_5.remit = .yes :=
  seen_iff check_a63d5fe1ef8c_5 e
example : tests check_a63d5fe1ef8c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十一条（节选）　县级以上发展改革、经贸、建设、交通、水利等有关行政监督部门应当按照职责分工，加强对招标投标活动的监督，依法查处招标投标活动中的违法行为，保证招标投标活动正常进行。
机构身份与应办事项记录
-/
def check_6abcebca8cd5_41 : Rule :=
  ⟨"县级以上发展改革、经贸、建设、交通、水利等有关行政监督部门", "按照职责分工，加强对招标投标活动的监督，依法查处招标投标活动中的违法行为，保证招标投标活动正常进行", .duty⟩
theorem rule_6abcebca8cd5_41 (e : Evidence) :
    review check_6abcebca8cd5_41 e = finding check_6abcebca8cd5_41.role true ↔ e.sameCase = true ∧
    e.identity check_6abcebca8cd5_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6abcebca8cd5_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6abcebca8cd5_41.office check_6abcebca8cd5_41.remit = .yes :=
  seen_iff check_6abcebca8cd5_41 e
example : tests check_6abcebca8cd5_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第十条（节选）　省和设区的市人民政府应当根据当地经济发展水平、产业结构、节能潜力及重大生产力布局等因素，将能源消费总量、用水总量、主要污染物排放总量控制指标分解落实到下级人民政府、重点单位。
机构身份与应办事项记录
-/
def check_9a5819594652_10 : Rule :=
  ⟨"省和设区的市人民政府", "根据当地经济发展水平、产业结构、节能潜力及重大生产力布局等因素，将能源消费总量、用水总量、主要污染物排放总量控制指标分解落实到下级人民政府、重点单位", .duty⟩
theorem rule_9a5819594652_10 (e : Evidence) :
    review check_9a5819594652_10 e = finding check_9a5819594652_10.role true ↔ e.sameCase = true ∧
    e.identity check_9a5819594652_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a5819594652_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a5819594652_10.office check_9a5819594652_10.remit = .yes :=
  seen_iff check_9a5819594652_10 e
example : tests check_9a5819594652_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第十八条（节选）　县级以上人民政府应当按照国家和省有关规定，制定并组织实施既有建筑节能改造规划和年度改造计划，对不符合建筑节能标准且具有改造价值的既有建筑物进行节能改造。
机构身份与应办事项记录
-/
def check_9a5819594652_18 : Rule :=
  ⟨"县级以上人民政府", "按照国家和省有关规定，制定并组织实施既有建筑节能改造规划和年度改造计划，对不符合建筑节能标准且具有改造价值的既有建筑物进行节能改造", .duty⟩
theorem rule_9a5819594652_18 (e : Evidence) :
    review check_9a5819594652_18 e = finding check_9a5819594652_18.role true ↔ e.sameCase = true ∧
    e.identity check_9a5819594652_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a5819594652_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a5819594652_18.office check_9a5819594652_18.remit = .yes :=
  seen_iff check_9a5819594652_18 e
example : tests check_9a5819594652_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第三十四条（节选）　具备条件的水泥、电力和钢铁等企业可以与政府或者产生废弃物的企业签订协议，协同处理城市及产业废弃物，实现废弃物资源化利用和无害化处理。
机构身份与可选事项记录
-/
def check_9a5819594652_34 : Rule :=
  ⟨"具备条件的水泥、电力和钢铁等企业", "与政府或者产生废弃物的企业签订协议，协同处理城市及产业废弃物，实现废弃物资源化利用和无害化处理", .permission⟩
theorem rule_9a5819594652_34 (e : Evidence) :
    review check_9a5819594652_34 e = finding check_9a5819594652_34.role true ↔ e.sameCase = true ∧
    e.identity check_9a5819594652_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a5819594652_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a5819594652_34.office check_9a5819594652_34.remit = .yes :=
  seen_iff check_9a5819594652_34 e
example : tests check_9a5819594652_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第四十三条（节选）　省人民政府循环经济主管部门应当会同统计、环境保护等有关主管部门制定循环经济评价指标体系，报省人民政府批准后实施。
机构身份与应办事项记录
-/
def check_9a5819594652_43 : Rule :=
  ⟨"省人民政府循环经济主管部门", "会同统计、环境保护等有关主管部门制定循环经济评价指标体系，报省人民政府批准后实施", .duty⟩
theorem rule_9a5819594652_43 (e : Evidence) :
    review check_9a5819594652_43 e = finding check_9a5819594652_43.role true ↔ e.sameCase = true ∧
    e.identity check_9a5819594652_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a5819594652_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a5819594652_43.office check_9a5819594652_43.remit = .yes :=
  seen_iff check_9a5819594652_43 e
example : tests check_9a5819594652_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十四条（节选）　县级以上人民政府可以根据港口总体规划组织开发建设公用港区，并由开发单位出租经营。
机构身份与可选事项记录
-/
def check_4d5da570eeed_24 : Rule :=
  ⟨"县级以上人民政府", "根据港口总体规划组织开发建设公用港区，并由开发单位出租经营", .permission⟩
theorem rule_4d5da570eeed_24 (e : Evidence) :
    review check_4d5da570eeed_24 e = finding check_4d5da570eeed_24.role true ↔ e.sameCase = true ∧
    e.identity check_4d5da570eeed_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d5da570eeed_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d5da570eeed_24.office check_4d5da570eeed_24.remit = .yes :=
  seen_iff check_4d5da570eeed_24 e
example : tests check_4d5da570eeed_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第四十七条（节选）　有关部门和单位应当服从当地人民政府的组织和调度。
机构身份与应办事项记录
-/
def check_4d5da570eeed_47 : Rule :=
  ⟨"有关部门和单位", "服从当地人民政府的组织和调度", .duty⟩
theorem rule_4d5da570eeed_47 (e : Evidence) :
    review check_4d5da570eeed_47 e = finding check_4d5da570eeed_47.role true ↔ e.sameCase = true ∧
    e.identity check_4d5da570eeed_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d5da570eeed_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d5da570eeed_47.office check_4d5da570eeed_47.remit = .yes :=
  seen_iff check_4d5da570eeed_47 e
example : tests check_4d5da570eeed_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第六条（节选）　省人民政府水行政主管部门负责胶东调水工作的监督管理，其所属的胶东调水运行管理单位履行工程建设、管理维护、水质保护等职责。
机构身份与职责记录
-/
def check_9575b7730ced_6 : Rule :=
  ⟨"省人民政府水行政主管部门", "胶东调水工作的监督管理，其所属的胶东调水运行管理单位履行工程建设、管理维护、水质保护等职责", .responsible⟩
theorem rule_9575b7730ced_6 (e : Evidence) :
    review check_9575b7730ced_6 e = finding check_9575b7730ced_6.role true ↔ e.sameCase = true ∧
    e.identity check_9575b7730ced_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9575b7730ced_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9575b7730ced_6.office check_9575b7730ced_6.remit = .yes :=
  seen_iff check_9575b7730ced_6 e
example : tests check_9575b7730ced_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第四条（节选）　各级人民政府应当对承担普遍服务义务的邮政企业给予必要的财政扶持和政策优惠。
机构身份与应办事项记录
-/
def check_e6384622f691_4 : Rule :=
  ⟨"各级人民政府", "对承担普遍服务义务的邮政企业给予必要的财政扶持和政策优惠", .duty⟩
theorem rule_e6384622f691_4 (e : Evidence) :
    review check_e6384622f691_4 e = finding check_e6384622f691_4.role true ↔ e.sameCase = true ∧
    e.identity check_e6384622f691_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6384622f691_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6384622f691_4.office check_e6384622f691_4.remit = .yes :=
  seen_iff check_e6384622f691_4 e
example : tests check_e6384622f691_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十六条（节选）　省、设区的市、县（市、区）人民政府应当建立本级非物质文化遗产代表性项目名录。
机构身份与应办事项记录
-/
def check_362e5db5185c_16 : Rule :=
  ⟨"省、设区的市、县（市、区）人民政府", "建立本级非物质文化遗产代表性项目名录", .duty⟩
theorem rule_362e5db5185c_16 (e : Evidence) :
    review check_362e5db5185c_16 e = finding check_362e5db5185c_16.role true ↔ e.sameCase = true ∧
    e.identity check_362e5db5185c_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_362e5db5185c_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_362e5db5185c_16.office check_362e5db5185c_16.remit = .yes :=
  seen_iff check_362e5db5185c_16 e
example : tests check_362e5db5185c_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十七条（节选）　县级以上人民政府可以将本级非物质文化遗产代表性项目名录中的项目，推荐列入上一级非物质文化遗产代表性项目名录，并依法提交有关材料。
机构身份与可选事项记录
-/
def check_362e5db5185c_17 : Rule :=
  ⟨"县级以上人民政府", "将本级非物质文化遗产代表性项目名录中的项目，推荐列入上一级非物质文化遗产代表性项目名录，并依法提交有关材料", .permission⟩
theorem rule_362e5db5185c_17 (e : Evidence) :
    review check_362e5db5185c_17 e = finding check_362e5db5185c_17.role true ↔ e.sameCase = true ∧
    e.identity check_362e5db5185c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_362e5db5185c_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_362e5db5185c_17.office check_362e5db5185c_17.remit = .yes :=
  seen_iff check_362e5db5185c_17 e
example : tests check_362e5db5185c_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十三条（节选）　县级以上人民政府可以在传统文化历史积淀深厚、非物质文化遗产代表性项目集中、形式和内涵保持完整的区域设立本级文化生态保护区，实行非物质文化遗产区域性整体保护。
机构身份与可选事项记录
-/
def check_362e5db5185c_33 : Rule :=
  ⟨"县级以上人民政府", "在传统文化历史积淀深厚、非物质文化遗产代表性项目集中、形式和内涵保持完整的区域设立本级文化生态保护区，实行非物质文化遗产区域性整体保护", .permission⟩
theorem rule_362e5db5185c_33 (e : Evidence) :
    review check_362e5db5185c_33 e = finding check_362e5db5185c_33.role true ↔ e.sameCase = true ∧
    e.identity check_362e5db5185c_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_362e5db5185c_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_362e5db5185c_33.office check_362e5db5185c_33.remit = .yes :=
  seen_iff check_362e5db5185c_33 e
example : tests check_362e5db5185c_33 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十四条（节选）　设区的市、县(市、区)人民政府可以申请设立省级文化生态保护区。
机构身份与可选事项记录
-/
def check_362e5db5185c_34 : Rule :=
  ⟨"设区的市、县(市、区)人民政府", "申请设立省级文化生态保护区", .permission⟩
theorem rule_362e5db5185c_34 (e : Evidence) :
    review check_362e5db5185c_34 e = finding check_362e5db5185c_34.role true ↔ e.sameCase = true ∧
    e.identity check_362e5db5185c_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_362e5db5185c_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_362e5db5185c_34.office check_362e5db5185c_34.remit = .yes :=
  seen_iff check_362e5db5185c_34 e
example : tests check_362e5db5185c_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
