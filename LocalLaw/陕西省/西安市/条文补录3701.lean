import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十八条（节选）　本级人民政府在做出撤销决定前，应当事先进行论证或者听证，听取有关专家和公众的意见，并征得上一级文物行政部门同意。
事前履责分支核对
-/
def check_01dfc3440344_18 : Rule := ⟨"本级人民政府在做出撤销决定前", .before, "", .duty, "事先进行论证或者听证，听取有关专家和公众的意见，并征得上一级文物行政部门同意"⟩
theorem rule_01dfc3440344_18 (e : Evidence) :
    favorable (review check_01dfc3440344_18 e) ↔ supported check_01dfc3440344_18 e :=
  review_iff check_01dfc3440344_18 e
example : tests check_01dfc3440344_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十九条（节选）　对受伤害学生的伤残程度存在争议的，当事人可以委托具有相应鉴定资格的机构，依据国家规定的人体伤残标准进行鉴定。
条件授权分支核对
-/
def check_143a44566586_29 : Rule := ⟨"对受伤害学生的伤残程度存在争议的", .caseFact, "当事人", .permission, "委托具有相应鉴定资格的机构，依据国家规定的人体伤残标准进行鉴定"⟩
theorem rule_143a44566586_29 (e : Evidence) :
    favorable (review check_143a44566586_29 e) ↔ supported check_143a44566586_29 e :=
  review_iff check_143a44566586_29 e
example : tests check_143a44566586_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十六条（节选）　经营者从事经营性服务项目的，应当明示服务项目和服务价格，使用合格的服务用品，按照规定、约定或者商业惯例提供服务。
条件履责分支核对
-/
def check_7193f0a2cdcc_16 : Rule := ⟨"经营者从事经营性服务项目的", .caseFact, "", .duty, "明示服务项目和服务价格，使用合格的服务用品，按照规定、约定或者商业惯例提供服务"⟩
theorem rule_7193f0a2cdcc_16 (e : Evidence) :
    favorable (review check_7193f0a2cdcc_16 e) ↔ supported check_7193f0a2cdcc_16 e :=
  review_iff check_7193f0a2cdcc_16 e
example : tests check_7193f0a2cdcc_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二十四条（节选）　经营者提供商品或者服务存在质量、计量、价格等问题的，应当按照有关法律、法规和本条例的规定承担责任。
条件履责分支核对
-/
def check_7193f0a2cdcc_24 : Rule := ⟨"经营者提供商品或者服务存在质量、计量、价格等问题的", .caseFact, "", .duty, "按照有关法律、法规和本条例的规定承担责任"⟩
theorem rule_7193f0a2cdcc_24 (e : Evidence) :
    favorable (review check_7193f0a2cdcc_24 e) ↔ supported check_7193f0a2cdcc_24 e :=
  review_iff check_7193f0a2cdcc_24 e
example : tests check_7193f0a2cdcc_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第十四条（节选）　分期开发、分期交付使用的建设项目，在公共汽车客运服务设施建成前，应当根据需要设置过渡设施。
事前履责分支核对
-/
def check_deb1de553f84_14 : Rule := ⟨"分期开发、分期交付使用的建设项目，在公共汽车客运服务设施建成前", .before, "", .duty, "根据需要设置过渡设施"⟩
theorem rule_deb1de553f84_14 (e : Evidence) :
    favorable (review check_deb1de553f84_14 e) ↔ supported check_deb1de553f84_14 e :=
  review_iff check_deb1de553f84_14 e
example : tests check_deb1de553f84_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第十三条（节选）　已建成居住区无养老服务设施或者现有养老服务设施没有达到规划要求和建设标准的，市、区县人民政府应当制定规划和年度计划，按照就近方便的原则，通过购置、置换、租赁等方式设置。
条件履责分支核对
-/
def check_9d9c457ca49c_13 : Rule := ⟨"已建成居住区无养老服务设施或者现有养老服务设施没有达到规划要求和建设标准的", .caseFact, "市、区县人民政府", .duty, "制定规划和年度计划，按照就近方便的原则，通过购置、置换、租赁等方式设置"⟩
theorem rule_9d9c457ca49c_13 (e : Evidence) :
    favorable (review check_9d9c457ca49c_13 e) ↔ supported check_9d9c457ca49c_13 e :=
  review_iff check_9d9c457ca49c_13 e
example : tests check_9d9c457ca49c_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前，常务委员会工作机构可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_3c64ec771c33_44 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会工作机构", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_3c64ec771c33_44 (e : Evidence) :
    favorable (review check_3c64ec771c33_44 e) ↔ supported check_3c64ec771c33_44 e :=
  review_iff check_3c64ec771c33_44 e
example : tests check_3c64ec771c33_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三十三条（节选）　临时建（构）筑物及其他设施在使用期限内，因城乡建设需要拆除或者许可使用期届满的，建设单位应当在规定期限内无条件自行拆除。
条件履责分支核对
-/
def check_c9ea1e6622f2_33 : Rule := ⟨"临时建（构）筑物及其他设施在使用期限内，因城乡建设需要拆除或者许可使用期届满的", .caseFact, "建设单位", .duty, "在规定期限内无条件自行拆除"⟩
theorem rule_c9ea1e6622f2_33 (e : Evidence) :
    favorable (review check_c9ea1e6622f2_33 e) ↔ supported check_c9ea1e6622f2_33 e :=
  review_iff check_c9ea1e6622f2_33 e
example : tests check_c9ea1e6622f2_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十八条（节选）　当事人对规划行政管理部门、城市管理部门，镇人民政府作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_c9ea1e6622f2_78 : Rule := ⟨"当事人对规划行政管理部门、城市管理部门，镇人民政府作出的具体行政行为不服的", .caseFact, "", .permission, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c9ea1e6622f2_78 (e : Evidence) :
    favorable (review check_c9ea1e6622f2_78 e) ↔ supported check_c9ea1e6622f2_78 e :=
  review_iff check_c9ea1e6622f2_78 e
example : tests check_c9ea1e6622f2_78 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十三条（节选）　市、区县人民政府新建、改建、扩建城市道路时，需要配套建设城市公共供水管网工程的，应当同时建设。
条件履责分支核对
-/
def check_ae05c865e4a8_13 : Rule := ⟨"市、区县人民政府新建、改建、扩建城市道路时，需要配套建设城市公共供水管网工程的", .caseFact, "", .duty, "同时建设"⟩
theorem rule_ae05c865e4a8_13 (e : Evidence) :
    favorable (review check_ae05c865e4a8_13 e) ↔ supported check_ae05c865e4a8_13 e :=
  review_iff check_ae05c865e4a8_13 e
example : tests check_ae05c865e4a8_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十四条（节选）　建筑区划实行委托管理的，物业服务企业或者其他管理人应当按照约定，承担共用部位、共用设施设备的检查、维修、养护等日常管理责任，并建立相应的管理档案；
条件履责分支核对
-/
def check_6308d9e71cf0_14 : Rule := ⟨"建筑区划实行委托管理的", .caseFact, "物业服务企业或者其他管理人", .duty, "按照约定，承担共用部位、共用设施设备的检查、维修、养护等日常管理责任，并建立相应的管理档案"⟩
theorem rule_6308d9e71cf0_14 (e : Evidence) :
    favorable (review check_6308d9e71cf0_14 e) ↔ supported check_6308d9e71cf0_14 e :=
  review_iff check_6308d9e71cf0_14 e
example : tests check_6308d9e71cf0_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十条（节选）　房屋使用安全责任人拒绝或者未采取有效治理措施治理危险房屋，危及毗邻安全或者公共安全的，区县人民政府或者开发区管理委员会应当组织相关部门采取必要的应急排险措施。
条件履责分支核对
-/
def check_6308d9e71cf0_40 : Rule := ⟨"房屋使用安全责任人拒绝或者未采取有效治理措施治理危险房屋，危及毗邻安全或者公共安全的", .caseFact, "区县人民政府或者开发区管理委员会", .duty, "组织相关部门采取必要的应急排险措施"⟩
theorem rule_6308d9e71cf0_40 (e : Evidence) :
    favorable (review check_6308d9e71cf0_40 e) ↔ supported check_6308d9e71cf0_40 e :=
  review_iff check_6308d9e71cf0_40 e
example : tests check_6308d9e71cf0_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十九条（节选）　在大型公共建筑和超高层建筑中举行集会或者因人流密集，可能影响房屋使用安全的，物业服务企业或者其他管理人应当启动监测系统进行实时监测。
条件履责分支核对
-/
def check_6308d9e71cf0_49 : Rule := ⟨"在大型公共建筑和超高层建筑中举行集会或者因人流密集，可能影响房屋使用安全的", .caseFact, "物业服务企业或者其他管理人", .duty, "启动监测系统进行实时监测"⟩
theorem rule_6308d9e71cf0_49 (e : Evidence) :
    favorable (review check_6308d9e71cf0_49 e) ↔ supported check_6308d9e71cf0_49 e :=
  review_iff check_6308d9e71cf0_49 e
example : tests check_6308d9e71cf0_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十九条（节选）　出租人在房屋租赁期限内，拆除、改建、扩建出租房屋的，应当征得承租人同意。
条件履责分支核对
-/
def check_43c3ff0b4ddb_19 : Rule := ⟨"出租人在房屋租赁期限内，拆除、改建、扩建出租房屋的", .caseFact, "", .duty, "征得承租人同意"⟩
theorem rule_43c3ff0b4ddb_19 (e : Evidence) :
    favorable (review check_43c3ff0b4ddb_19 e) ↔ supported check_43c3ff0b4ddb_19 e :=
  review_iff check_43c3ff0b4ddb_19 e
example : tests check_43c3ff0b4ddb_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第三十二条（节选）　城管执法部门在调查取证过程中，需要有关行政管理部门提供有关资料的，有关行政管理部门应当积极配合。
条件履责分支核对
-/
def check_48651fa8bb4e_32 : Rule := ⟨"城管执法部门在调查取证过程中，需要有关行政管理部门提供有关资料的", .caseFact, "有关行政管理部门", .duty, "积极配合"⟩
theorem rule_48651fa8bb4e_32 (e : Evidence) :
    favorable (review check_48651fa8bb4e_32 e) ↔ supported check_48651fa8bb4e_32 e :=
  review_iff check_48651fa8bb4e_32 e
example : tests check_48651fa8bb4e_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第三十四条（节选）　城管执法部门和有关行政管理部门在执法过程中，发现违法行为不属于本部门管辖范围内的，应当告知或者移送有管辖权的部门处理。
条件履责分支核对
-/
def check_48651fa8bb4e_34 : Rule := ⟨"城管执法部门和有关行政管理部门在执法过程中，发现违法行为不属于本部门管辖范围内的", .caseFact, "", .duty, "告知或者移送有管辖权的部门处理"⟩
theorem rule_48651fa8bb4e_34 (e : Evidence) :
    favorable (review check_48651fa8bb4e_34 e) ↔ supported check_48651fa8bb4e_34 e :=
  review_iff check_48651fa8bb4e_34 e
example : tests check_48651fa8bb4e_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第三十九条（节选）　城管执法部门及其执法人员违法行使职权，损害公民、法人或者其他组织合法权益的，应当依法赔偿。
条件履责分支核对
-/
def check_48651fa8bb4e_39 : Rule := ⟨"城管执法部门及其执法人员违法行使职权，损害公民、法人或者其他组织合法权益的", .caseFact, "", .duty, "依法赔偿"⟩
theorem rule_48651fa8bb4e_39 (e : Evidence) :
    favorable (review check_48651fa8bb4e_39 e) ↔ supported check_48651fa8bb4e_39 e :=
  review_iff check_48651fa8bb4e_39 e
example : tests check_48651fa8bb4e_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十五条（节选）　新建、改建、扩建的建设工程项目，资源规划主管部门在核发建设工程规划许可证时，城市管理部门应当参与绿地控制指标和绿化设计方案审查。
当时履责分支核对
-/
def check_b6800c02fabb_15 : Rule := ⟨"新建、改建、扩建的建设工程项目，资源规划主管部门在核发建设工程规划许可证时", .atEvent, "城市管理部门", .duty, "参与绿地控制指标和绿化设计方案审查"⟩
theorem rule_b6800c02fabb_15 (e : Evidence) :
    favorable (review check_b6800c02fabb_15 e) ↔ supported check_b6800c02fabb_15 e :=
  review_iff check_b6800c02fabb_15 e
example : tests check_b6800c02fabb_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十六条（节选）　居住小区附属绿化工程竣工后，建设单位应当制作绿地平面图标牌，在显著位置进行永久公示。
事后履责分支核对
-/
def check_b6800c02fabb_16 : Rule := ⟨"居住小区附属绿化工程竣工后", .after, "建设单位", .duty, "制作绿地平面图标牌，在显著位置进行永久公示"⟩
theorem rule_b6800c02fabb_16 (e : Evidence) :
    favorable (review check_b6800c02fabb_16 e) ↔ supported check_b6800c02fabb_16 e :=
  review_iff check_b6800c02fabb_16 e
example : tests check_b6800c02fabb_16 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第三十五条（节选）　修剪、移植、砍伐树木和临时占用绿地施工期间，施工单位应当在施工现场设置绿化施工标牌，公示施工内容，接受公众监督。
期间履责分支核对
-/
def check_b6800c02fabb_35 : Rule := ⟨"修剪、移植、砍伐树木和临时占用绿地施工期间", .during, "施工单位", .duty, "在施工现场设置绿化施工标牌，公示施工内容，接受公众监督"⟩
theorem rule_b6800c02fabb_35 (e : Evidence) :
    favorable (review check_b6800c02fabb_35 e) ↔ supported check_b6800c02fabb_35 e :=
  review_iff check_b6800c02fabb_35 e
example : tests check_b6800c02fabb_35 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第十五条（节选）　在施工中发现文物的，应当采取相应保护措施，及时向文物主管部门报告。
条件履责分支核对
-/
def check_8b2372de0ece_15 : Rule := ⟨"在施工中发现文物的", .caseFact, "", .duty, "采取相应保护措施，及时向文物主管部门报告"⟩
theorem rule_8b2372de0ece_15 (e : Evidence) :
    favorable (review check_8b2372de0ece_15 e) ↔ supported check_8b2372de0ece_15 e :=
  review_iff check_8b2372de0ece_15 e
example : tests check_8b2372de0ece_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第三十二条（节选）　施工单位进行的非城市轨道交通建设的勘察、钻探，新建、改建、扩建建筑物、构筑物以及敷设管线等作业活动，需要跨越或者穿越城市轨道交通设施的，应当书面征求城市轨道交通管理机构的意见。
条件履责分支核对
-/
def check_8b2372de0ece_32 : Rule := ⟨"施工单位进行的非城市轨道交通建设的勘察、钻探，新建、改建、扩建建筑物、构筑物以及敷设管线等作业活动，需要跨越或者穿越城市轨道交通设施的", .caseFact, "", .duty, "书面征求城市轨道交通管理机构的意见"⟩
theorem rule_8b2372de0ece_32 (e : Evidence) :
    favorable (review check_8b2372de0ece_32 e) ↔ supported check_8b2372de0ece_32 e :=
  review_iff check_8b2372de0ece_32 e
example : tests check_8b2372de0ece_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十九条（节选）　排水用户修建排水设施，与城市排水管网连接的，资源规划主管部门在依法核发建设用地规划许可证时，应当征求市政工程设施管理部门意见。
当时履责分支核对
-/
def check_138cc67b1861_39 : Rule := ⟨"排水用户修建排水设施，与城市排水管网连接的，资源规划主管部门在依法核发建设用地规划许可证时", .atEvent, "", .duty, "征求市政工程设施管理部门意见"⟩
theorem rule_138cc67b1861_39 (e : Evidence) :
    favorable (review check_138cc67b1861_39 e) ↔ supported check_138cc67b1861_39 e :=
  review_iff check_138cc67b1861_39 e
example : tests check_138cc67b1861_39 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十二条（节选）　城市排水设施发生故障或者遇到险情需要断水抢修时，排水用户接到市政工程设施管理部门的通知后，应当采取措施，配合抢修。
事后履责分支核对
-/
def check_138cc67b1861_42 : Rule := ⟨"城市排水设施发生故障或者遇到险情需要断水抢修时，排水用户接到市政工程设施管理部门的通知后", .after, "", .duty, "采取措施，配合抢修"⟩
theorem rule_138cc67b1861_42 (e : Evidence) :
    favorable (review check_138cc67b1861_42 e) ↔ supported check_138cc67b1861_42 e :=
  review_iff check_138cc67b1861_42 e
example : tests check_138cc67b1861_42 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十八条（节选）　建设工程施工工地或者低洼地区改造需要用基建弃土或者拆迁工程残渣回填的，申请人提出申请后，城市管理部门应当提供相关信息、简化审批程序。
事后履责分支核对
-/
def check_d115a318d2bd_28 : Rule := ⟨"建设工程施工工地或者低洼地区改造需要用基建弃土或者拆迁工程残渣回填的，申请人提出申请后", .after, "城市管理部门", .duty, "提供相关信息、简化审批程序"⟩
theorem rule_d115a318d2bd_28 (e : Evidence) :
    favorable (review check_d115a318d2bd_28 e) ↔ supported check_d115a318d2bd_28 e :=
  review_iff check_d115a318d2bd_28 e
example : tests check_d115a318d2bd_28 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第三十五条（节选）　房屋建筑使用者进行住宅装饰装修，需要建设单位或者物业服务企业、其他管理人提供住宅水、电及其他管线线路图的，相关单位应当予以配合。
条件履责分支核对
-/
def check_f4013dba9c85_35 : Rule := ⟨"房屋建筑使用者进行住宅装饰装修，需要建设单位或者物业服务企业、其他管理人提供住宅水、电及其他管线线路图的", .caseFact, "相关单位", .duty, "予以配合"⟩
theorem rule_f4013dba9c85_35 (e : Evidence) :
    favorable (review check_f4013dba9c85_35 e) ↔ supported check_f4013dba9c85_35 e :=
  review_iff check_f4013dba9c85_35 e
example : tests check_f4013dba9c85_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十七条（节选）　发包方将整个建设项目的勘察、设计分别发包给几个勘察、设计单位时，必须选定其中一个承接方作为主体承包方，负责对整个建设工程项目勘察、设计的总体协调。
当时履责分支核对
-/
def check_09679902a487_17 : Rule := ⟨"发包方将整个建设项目的勘察、设计分别发包给几个勘察、设计单位时", .atEvent, "", .duty, "选定其中一个承接方作为主体承包方，负责对整个建设工程项目勘察、设计的总体协调"⟩
theorem rule_09679902a487_17 (e : Evidence) :
    favorable (review check_09679902a487_17 e) ↔ supported check_09679902a487_17 e :=
  review_iff check_09679902a487_17 e
example : tests check_09679902a487_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十三条（节选）　符合设置要求的，户外广告设置行政主管部门应当作出准予行政许可的决定，核发《户外广告设置许可证》。
条件履责分支核对
-/
def check_99a294d7202d_23 : Rule := ⟨"符合设置要求的", .caseFact, "户外广告设置行政主管部门", .duty, "作出准予行政许可的决定，核发《户外广告设置许可证》"⟩
theorem rule_99a294d7202d_23 (e : Evidence) :
    favorable (review check_99a294d7202d_23 e) ↔ supported check_99a294d7202d_23 e :=
  review_iff check_99a294d7202d_23 e
example : tests check_99a294d7202d_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十五条（节选）　俱乐部、车友会、教育机构、培训中介机构以及其他召集旅游者的单位和个人，未取得旅行社业务经营许可的，不得以营利为目的从事旅行社业务。
条件禁令分支核对
-/
def check_14146639e4df_35 : Rule := ⟨"俱乐部、车友会、教育机构、培训中介机构以及其他召集旅游者的单位和个人，未取得旅行社业务经营许可的", .caseFact, "", .ban, "以营利为目的从事旅行社业务"⟩
theorem rule_14146639e4df_35 (e : Evidence) :
    favorable (review check_14146639e4df_35 e) ↔ supported check_14146639e4df_35 e :=
  review_iff check_14146639e4df_35 e
example : tests check_14146639e4df_35 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十四条（节选）　气象灾害监测和防御设施、预警信号播发和接收设施因不可抗力遭受破坏时，当地人民政府应当采取紧急措施，及时组织力量修复，确保设施的正常运行。
当时履责分支核对
-/
def check_d54a50f9525d_14 : Rule := ⟨"气象灾害监测和防御设施、预警信号播发和接收设施因不可抗力遭受破坏时", .atEvent, "当地人民政府", .duty, "采取紧急措施，及时组织力量修复，确保设施的正常运行"⟩
theorem rule_d54a50f9525d_14 (e : Evidence) :
    favorable (review check_d54a50f9525d_14 e) ↔ supported check_d54a50f9525d_14 e :=
  review_iff check_d54a50f9525d_14 e
example : tests check_d54a50f9525d_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十二条（节选）　市、区县人民政府在开发利用水资源时，应当维持河流的合理流量和湖泊、水库、地下水的合理水位，重点保障枯水期生态基流，维护水体生态功能。
当时履责分支核对
-/
def check_13c7196527c7_52 : Rule := ⟨"市、区县人民政府在开发利用水资源时", .atEvent, "", .duty, "维持河流的合理流量和湖泊、水库、地下水的合理水位，重点保障枯水期生态基流，维护水体生态功能"⟩
theorem rule_13c7196527c7_52 (e : Evidence) :
    favorable (review check_13c7196527c7_52 e) ↔ supported check_13c7196527c7_52 e :=
  review_iff check_13c7196527c7_52 e
example : tests check_13c7196527c7_52 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十二条（节选）　燃气经营企业发现用户违反安全用气规定的，应当予以劝阻、制止，提出整改要求。
条件履责分支核对
-/
def check_4e370f67cd8c_42 : Rule := ⟨"燃气经营企业发现用户违反安全用气规定的", .caseFact, "", .duty, "予以劝阻、制止，提出整改要求"⟩
theorem rule_4e370f67cd8c_42 (e : Evidence) :
    favorable (review check_4e370f67cd8c_42 e) ↔ supported check_4e370f67cd8c_42 e :=
  review_iff check_4e370f67cd8c_42 e
example : tests check_4e370f67cd8c_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第五十二条（节选）　建设单位与物业服务企业恶意串通、弄虚作假，在承接查验过程中共同侵害业主利益的，应当共同承担赔偿责任。
条件履责分支核对
-/
def check_299bd6a0a564_52 : Rule := ⟨"建设单位与物业服务企业恶意串通、弄虚作假，在承接查验过程中共同侵害业主利益的", .caseFact, "", .duty, "共同承担赔偿责任"⟩
theorem rule_299bd6a0a564_52 (e : Evidence) :
    favorable (review check_299bd6a0a564_52 e) ↔ supported check_299bd6a0a564_52 e :=
  review_iff check_299bd6a0a564_52 e
example : tests check_299bd6a0a564_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第六十九条（节选）　专业经营单位委托物业服务企业负责专业经营设施设备日常维修、养护的，应当与物业服务企业签订委托协议，明确维修、养护的主要事项以及费用支付的标准和方式，并对其维修、养护工作进行监督。
条件履责分支核对
-/
def check_299bd6a0a564_69 : Rule := ⟨"专业经营单位委托物业服务企业负责专业经营设施设备日常维修、养护的", .caseFact, "", .duty, "与物业服务企业签订委托协议，明确维修、养护的主要事项以及费用支付的标准和方式，并对其维修、养护工作进行监督"⟩
theorem rule_299bd6a0a564_69 (e : Evidence) :
    favorable (review check_299bd6a0a564_69 e) ↔ supported check_299bd6a0a564_69 e :=
  review_iff check_299bd6a0a564_69 e
example : tests check_299bd6a0a564_69 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第九十一条（节选）　应急维修工程竣工验收后，应当将使用住宅专项维修资金总额及业主分摊情况，在物业管理区域内显著位置公示。
事后履责分支核对
-/
def check_299bd6a0a564_91 : Rule := ⟨"应急维修工程竣工验收后", .after, "", .duty, "将使用住宅专项维修资金总额及业主分摊情况，在物业管理区域内显著位置公示"⟩
theorem rule_299bd6a0a564_91 (e : Evidence) :
    favorable (review check_299bd6a0a564_91 e) ↔ supported check_299bd6a0a564_91 e :=
  review_iff check_299bd6a0a564_91 e
example : tests check_299bd6a0a564_91 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第二十条（节选）　在室内使用电器、乐器或者进行其他娱乐、体育锻炼等活动的，应当控制音量或者采取其他有效措施，避免干扰周围生活环境。
条件履责分支核对
-/
def check_0ca721803c3d_20 : Rule := ⟨"在室内使用电器、乐器或者进行其他娱乐、体育锻炼等活动的", .caseFact, "", .duty, "控制音量或者采取其他有效措施，避免干扰周围生活环境"⟩
theorem rule_0ca721803c3d_20 (e : Evidence) :
    favorable (review check_0ca721803c3d_20 e) ↔ supported check_0ca721803c3d_20 e :=
  review_iff check_0ca721803c3d_20 e
example : tests check_0ca721803c3d_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第二十三条（节选）　从事动物经营活动或者家庭饲养动物的，应当采取有效措施，防止产生噪声干扰周围生活环境。
条件履责分支核对
-/
def check_0ca721803c3d_23 : Rule := ⟨"从事动物经营活动或者家庭饲养动物的", .caseFact, "", .duty, "采取有效措施，防止产生噪声干扰周围生活环境"⟩
theorem rule_0ca721803c3d_23 (e : Evidence) :
    favorable (review check_0ca721803c3d_23 e) ↔ supported check_0ca721803c3d_23 e :=
  review_iff check_0ca721803c3d_23 e
example : tests check_0ca721803c3d_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十四条（节选）　无法避让的，应当采取修建野生动物通道、过鱼设施等措施，消除或者减少对野生动物的不利影响。
条件履责分支核对
-/
def check_d3c2dd0ec7f5_64 : Rule := ⟨"无法避让的", .caseFact, "", .duty, "采取修建野生动物通道、过鱼设施等措施，消除或者减少对野生动物的不利影响"⟩
theorem rule_d3c2dd0ec7f5_64 (e : Evidence) :
    favorable (review check_d3c2dd0ec7f5_64 e) ↔ supported check_d3c2dd0ec7f5_64 e :=
  review_iff check_d3c2dd0ec7f5_64 e
example : tests check_d3c2dd0ec7f5_64 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十五条（节选）　股份合作制企业合并或者分立，登记事项发生变更时，应当由股东大会作出决议，依法到承担市场主体登记工作的部门办理有关登记。
当时履责分支核对
-/
def check_76c98eb6d021_35 : Rule := ⟨"股份合作制企业合并或者分立，登记事项发生变更时", .atEvent, "", .duty, "由股东大会作出决议，依法到承担市场主体登记工作的部门办理有关登记"⟩
theorem rule_76c98eb6d021_35 (e : Evidence) :
    favorable (review check_76c98eb6d021_35 e) ↔ supported check_76c98eb6d021_35 e :=
  review_iff check_76c98eb6d021_35 e
example : tests check_76c98eb6d021_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四十一条（节选）　获得取水权的取用水户，通过调整产品和产业结构、改革工艺、节水改造等措施节约水资源的，可以按照国家和本省有关规定有偿转让相应取水权。
条件授权分支核对
-/
def check_4cd559c5f47e_41 : Rule := ⟨"获得取水权的取用水户，通过调整产品和产业结构、改革工艺、节水改造等措施节约水资源的", .caseFact, "", .permission, "按照国家和本省有关规定有偿转让相应取水权"⟩
theorem rule_4cd559c5f47e_41 (e : Evidence) :
    favorable (review check_4cd559c5f47e_41 e) ↔ supported check_4cd559c5f47e_41 e :=
  review_iff check_4cd559c5f47e_41 e
example : tests check_4cd559c5f47e_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第二十七条（节选）　具备集中供热条件的新建、改建、扩建民用建筑，申请用热户数达到总户数的60%以上的，供热企业应当予以供热。
条件履责分支核对
-/
def check_e4c0864c3966_27 : Rule := ⟨"具备集中供热条件的新建、改建、扩建民用建筑，申请用热户数达到总户数的60%以上的", .caseFact, "供热企业", .duty, "予以供热"⟩
theorem rule_e4c0864c3966_27 (e : Evidence) :
    favorable (review check_e4c0864c3966_27 e) ↔ supported check_e4c0864c3966_27 e :=
  review_iff check_e4c0864c3966_27 e
example : tests check_e4c0864c3966_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
