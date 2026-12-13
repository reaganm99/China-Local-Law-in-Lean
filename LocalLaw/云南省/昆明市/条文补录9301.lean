import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第四条（节选）　代表议案应当属于下列事项范围：（一）制定、修改、废止和解释本市地方性法规；（二）需要由市人民代表大会及其常务委员会决定的涉及法律、法规贯彻实施中的重大问题；（三）由市人民代表大会及其常务委员会对本级人民政府、人民法院和人民检察院的工作实施监督的事项；（四）涉及市人民代表大会及其常务委员会决议、决定在贯彻实施中的重大问题；（五）需要由市人民代表大会及其常务委员会列入会议议程进行审议、决定或者批准的其他事项。
按项核对办理要求
-/
def check_d6e0292b4402_4 : Rule :=
  ⟨"代表议案应当属于下列事项范围：", .duty, ["制定、修改、废止和解释本市地方性法规", "需要由市人民代表大会及其常务委员会决定的涉及法律、法规贯彻实施中的重大问题", "由市人民代表大会及其常务委员会对本级人民政府、人民法院和人民检察院的工作实施监督的事项", "涉及市人民代表大会及其常务委员会决议、决定在贯彻实施中的重大问题", "需要由市人民代表大会及其常务委员会列入会议议程进行审议、决定或者批准的其他事项"]⟩
theorem rule_d6e0292b4402_4 (i : Nat) (e : Evidence) :
    review check_d6e0292b4402_4 i e = positive check_d6e0292b4402_4.mode ↔
    e.scope check_d6e0292b4402_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6e0292b4402_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d6e0292b4402_4 i e
example : tests check_d6e0292b4402_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第四十八条（节选）　列入年度立法计划的地方性法规案，应当征求下列各方面的意见：（一）公众；（二）市人大代表、市政协委员；（三）市人民政府及其相关行政部门、市政协、市监察委员会、市中级人民法院、市人民检察院；（四）县（市、区）人民代表大会常务委员会；（五）有关社会团体；（六）基层立法联系点；（七）民主党派、工商联、有关人民团体和无党派人士；（八）地方性法规草案涉及的行政相对人或者利害关系人；（九）常务委员会立法专家库专家；（十）其他需要征求意见的单位或者个人。
按项核对办理要求
-/
def check_ad2f08168a05_48 : Rule :=
  ⟨"列入年度立法计划的地方性法规案，应当征求下列各方面的意见：", .duty, ["公众", "市人大代表、市政协委员", "市人民政府及其相关行政部门、市政协、市监察委员会、市中级人民法院、市人民检察院", "县（市、区）人民代表大会常务委员会", "有关社会团体", "基层立法联系点", "民主党派、工商联、有关人民团体和无党派人士", "地方性法规草案涉及的行政相对人或者利害关系人", "常务委员会立法专家库专家", "其他需要征求意见的单位或者个人"]⟩
theorem rule_ad2f08168a05_48 (i : Nat) (e : Evidence) :
    review check_ad2f08168a05_48 i e = positive check_ad2f08168a05_48.mode ↔
    e.scope check_ad2f08168a05_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad2f08168a05_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad2f08168a05_48 i e
example : tests check_ad2f08168a05_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第九条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：（一）决定会议召开日期和会期；（二）提出会议议程草案；（三）提出主席团和秘书长名单草案；（四）决定列席会议人员名单；（五）审议通过代表资格审查报告；（六）会议的其他准备事项。
按项核对列明工作
-/
def check_2a43a59234a9_9 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["决定会议召开日期和会期", "提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "审议通过代表资格审查报告", "会议的其他准备事项"]⟩
theorem rule_2a43a59234a9_9 (i : Nat) (e : Evidence) :
    review check_2a43a59234a9_9 i e = positive check_2a43a59234a9_9.mode ↔
    e.scope check_2a43a59234a9_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a43a59234a9_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a43a59234a9_9 i e
example : tests check_2a43a59234a9_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十五条（节选）　市人民代表大会预备会议决定下列事项：（一）选举市人民代表大会主席团和秘书长；（二）通过市人民代表大会会议议程；（三）通过市人民代表大会会议其他准备事项的决定。
按项核对审议与决定事项
-/
def check_2a43a59234a9_15 : Rule :=
  ⟨"市人民代表大会预备会议决定下列事项：", .agenda, ["选举市人民代表大会主席团和秘书长", "通过市人民代表大会会议议程", "通过市人民代表大会会议其他准备事项的决定"]⟩
theorem rule_2a43a59234a9_15 (i : Nat) (e : Evidence) :
    review check_2a43a59234a9_15 i e = positive check_2a43a59234a9_15.mode ↔
    e.scope check_2a43a59234a9_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a43a59234a9_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a43a59234a9_15 i e
example : tests check_2a43a59234a9_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十八条（节选）　主席团第一次会议推选主席团常务主席若干人和各次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）表决议案的办法；（四）代表提出议案截止时间；（五）会议的其他事项。
按项核对审议与决定事项
-/
def check_2a43a59234a9_18 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人和各次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "表决议案的办法", "代表提出议案截止时间", "会议的其他事项"]⟩
theorem rule_2a43a59234a9_18 (i : Nat) (e : Evidence) :
    review check_2a43a59234a9_18 i e = positive check_2a43a59234a9_18.mode ↔
    e.scope check_2a43a59234a9_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a43a59234a9_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a43a59234a9_18 i e
example : tests check_2a43a59234a9_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十六条（节选）　应当就以下事项制定政策措施：（一）完善产学研合作机制；（二）加快创新创业平台建设和政策支持；（三）引导资本服务于创新创业企业；（四）促进知识产权保护与成果转化应用；（五）培育科技型初创企业，推动小微企业创新和壮大；（六）鼓励社会资金和人员投入技术研发。
按项核对办理要求
-/
def check_fde551179e24_16 : Rule :=
  ⟨"应当就以下事项制定政策措施：", .duty, ["完善产学研合作机制", "加快创新创业平台建设和政策支持", "引导资本服务于创新创业企业", "促进知识产权保护与成果转化应用", "培育科技型初创企业，推动小微企业创新和壮大", "鼓励社会资金和人员投入技术研发"]⟩
theorem rule_fde551179e24_16 (i : Nat) (e : Evidence) :
    review check_fde551179e24_16 i e = positive check_fde551179e24_16.mode ↔
    e.scope check_fde551179e24_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fde551179e24_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fde551179e24_16 i e
example : tests check_fde551179e24_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第十三条（节选）　查处违反有关旅游法律、法规、规章的行为，依照下列程序进行：（一）登记立案；（二）调查取证；（三）听取申辩，符合听证规定的，举行听证；（四）依法作出处理决定；（五）送达处理决定文书。
按项核对办理规定
-/
def check_16951e37d460_13 : Rule :=
  ⟨"查处违反有关旅游法律、法规、规章的行为，依照下列程序进行：", .standard, ["登记立案", "调查取证", "听取申辩，符合听证规定的，举行听证", "依法作出处理决定", "送达处理决定文书"]⟩
theorem rule_16951e37d460_13 (i : Nat) (e : Evidence) :
    review check_16951e37d460_13 i e = positive check_16951e37d460_13.mode ↔
    e.scope check_16951e37d460_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16951e37d460_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16951e37d460_13 i e
example : tests check_16951e37d460_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二十一条（节选）　禁止在下列区域新建公墓：（一）未依法取得使用权的耕地、林地；（二）一级水源保护区、城市公园、风景名胜区、文物保护区和居民区；（三）滇池周边面山分水岭以内区域；（四）水库、河流堤坝管理区域；（五）铁路和公路主干线规划控制区域；（六）法律、法规规定禁止的其他区域。
按项核对明列禁止
-/
def check_966939bbf22f_21 : Rule :=
  ⟨"禁止在下列区域新建公墓：", .ban, ["未依法取得使用权的耕地、林地", "一级水源保护区、城市公园、风景名胜区、文物保护区和居民区", "滇池周边面山分水岭以内区域", "水库、河流堤坝管理区域", "铁路和公路主干线规划控制区域", "法律、法规规定禁止的其他区域"]⟩
theorem rule_966939bbf22f_21 (i : Nat) (e : Evidence) :
    review check_966939bbf22f_21 i e = positive check_966939bbf22f_21.mode ↔
    e.scope check_966939bbf22f_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_966939bbf22f_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_966939bbf22f_21 i e
example : tests check_966939bbf22f_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第十一条（节选）　业主在物业管理活动中，享有下列权利：（一）依法自行管理物业；（二）按照物业服务合同的约定，接受物业服务人提供的服务；（三）提议召开业主大会，并就物业管理的有关事项提出建议；（四）提出制定和修改管理规约、业主大会议事规则的建议；（五）参加业主大会会议，行使投票权；（六）选举业主委员会委员，并享有被选举权；（七）监督业主委员会和物业管理委员会的工作；（八）监督物业服务人履行物业服务合同；（九）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（十）监督物业共用部位、共用设施设备专项维修资金的管理和使用；（十一）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_d9b6de488bcc_11 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .right, ["依法自行管理物业", "按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主委员会和物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督物业共用部位、共用设施设备专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_d9b6de488bcc_11 (i : Nat) (e : Evidence) :
    review check_d9b6de488bcc_11 i e = positive check_d9b6de488bcc_11.mode ↔
    e.scope check_d9b6de488bcc_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d9b6de488bcc_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d9b6de488bcc_11 i e
example : tests check_d9b6de488bcc_11 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二十九条（节选）　生活垃圾应当按照下列规定分类处置：（一）可回收物由再生资源回收利用企业进行处理；（二）厨余垃圾、大件垃圾应当进行资源化利用、无害化处理；（三）有害垃圾应当按照国家有关规定进行无害化处理；（四）其他垃圾由生活垃圾处理企业进行无害化处理。
按项核对办理要求
-/
def check_8e05d4791ce3_29 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处置：", .duty, ["可回收物由再生资源回收利用企业进行处理", "厨余垃圾、大件垃圾应当进行资源化利用、无害化处理", "有害垃圾应当按照国家有关规定进行无害化处理", "其他垃圾由生活垃圾处理企业进行无害化处理"]⟩
theorem rule_8e05d4791ce3_29 (i : Nat) (e : Evidence) :
    review check_8e05d4791ce3_29 i e = positive check_8e05d4791ce3_29.mode ↔
    e.scope check_8e05d4791ce3_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e05d4791ce3_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8e05d4791ce3_29 i e
example : tests check_8e05d4791ce3_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十九条（节选）　在石林风景名胜区内进行下列活动，应当经石林风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_55771e4f3040_19 : Rule :=
  ⟨"在石林风景名胜区内进行下列活动，应当经石林风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_55771e4f3040_19 (i : Nat) (e : Evidence) :
    review check_55771e4f3040_19 i e = positive check_55771e4f3040_19.mode ↔
    e.scope check_55771e4f3040_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_55771e4f3040_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_55771e4f3040_19 i e
example : tests check_55771e4f3040_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十七条（节选）　财政性科学技术资金应当主要用于下列事项的投入：（一）科学技术基础条件与设施建设；（二）基础研究和前沿交叉学科研究；（三）对经济建设和社会发展具有战略性、基础性、前瞻性作用的前沿技术研究、社会公益性技术研究和重大关键共性技术研究；（四）重大关键共性技术应用和高新技术产业化示范；（五）关系生态环境和人民生命健康的科学技术研究开发和成果的应用、推广；（六）农业新品种、新技术的研究开发和农业科技成果的应用、推广；（七）科学技术人员的培养、吸引和使用；（八）科学技术普及。
按项核对办理要求
-/
def check_9a320f1e1525_37 : Rule :=
  ⟨"财政性科学技术资金应当主要用于下列事项的投入：", .duty, ["科学技术基础条件与设施建设", "基础研究和前沿交叉学科研究", "对经济建设和社会发展具有战略性、基础性、前瞻性作用的前沿技术研究、社会公益性技术研究和重大关键共性技术研究", "重大关键共性技术应用和高新技术产业化示范", "关系生态环境和人民生命健康的科学技术研究开发和成果的应用、推广", "农业新品种、新技术的研究开发和农业科技成果的应用、推广", "科学技术人员的培养、吸引和使用", "科学技术普及"]⟩
theorem rule_9a320f1e1525_37 (i : Nat) (e : Evidence) :
    review check_9a320f1e1525_37 i e = positive check_9a320f1e1525_37.mode ↔
    e.scope check_9a320f1e1525_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a320f1e1525_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a320f1e1525_37 i e
example : tests check_9a320f1e1525_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十五条（节选）　鼓励用能单位和个人实施下列节能措施：（一）推广热电联产、集中供热，发展热能梯级利用技术，热、电、冷联产技术，提高热能综合利用率；（二）采用高效节能电动机、风机、泵类设备，实施电机系统节能改造；（三）采用高效节电照明产品、照明系统和新型节电光源；（四）采用洁净煤燃烧技术及替代石油技术；（五）采用其他技术成熟、效益显著的先进节能技术、工艺、设备、材料、产品和先进管理方式。
按项核对政策支持
-/
def check_961704906fb9_35 : Rule :=
  ⟨"鼓励用能单位和个人实施下列节能措施：", .support, ["推广热电联产、集中供热，发展热能梯级利用技术，热、电、冷联产技术，提高热能综合利用率", "采用高效节能电动机、风机、泵类设备，实施电机系统节能改造", "采用高效节电照明产品、照明系统和新型节电光源", "采用洁净煤燃烧技术及替代石油技术", "采用其他技术成熟、效益显著的先进节能技术、工艺、设备、材料、产品和先进管理方式"]⟩
theorem rule_961704906fb9_35 (i : Nat) (e : Evidence) :
    review check_961704906fb9_35 i e = positive check_961704906fb9_35.mode ↔
    e.scope check_961704906fb9_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_961704906fb9_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_961704906fb9_35 i e
example : tests check_961704906fb9_35 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
