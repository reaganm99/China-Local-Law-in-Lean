import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《辽宁省国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
原文节选
第五条（节选）　乡、民族乡、镇的人民代表大会选举和通过的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由本级人民代表大会会议主席团组织：（一）人民代表大会主席、副主席；（二）乡长、副乡长，镇长、副镇长；（三）人民代表大会代表资格审查委员会主任委员、副主任委员、委员。
列举事项的分项归属
-/
def check_9c526e742e3f_5 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会选举和通过的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由本级人民代表大会会议主席团组织：", .candidate, ["人民代表大会主席、副主席", "乡长、副乡长，镇长、副镇长", "人民代表大会代表资格审查委员会主任委员、副主任委员、委员"]⟩
theorem rule_9c526e742e3f_5 (e : Evidence) :
    confirmed check_9c526e742e3f_5 e = true ↔ e.sameCase = true ∧ e.common check_9c526e742e3f_5.head = .yes ∧
      (∃ s ∈ check_9c526e742e3f_5.items, matched check_9c526e742e3f_5 e s = true) ∧
      (requiresAll check_9c526e742e3f_5.mode = true → ∀ s ∈ check_9c526e742e3f_5.items, accounted check_9c526e742e3f_5 e s = true) :=
  confirmed_iff check_9c526e742e3f_5 e
set_option maxRecDepth 4096 in
example : tests check_9c526e742e3f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
原文节选
第七条（节选）　县级以上地方各级人民代表大会常务委员会决定任命、任命的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由本级人民代表大会常务委员会主任会议组织：（一）副省长、副市长、副县长、副区长；（二）人民政府秘书长、厅长、局长、委员会（办公室）主任；（三）人民代表大会专门委员会副主任委员和委员；（四）人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员；（五）监察委员会副主任、委员；（六）人民法院副院长；（七）人民检察院副检察长；（八）其他人员。
列举事项的分项归属
-/
def check_9c526e742e3f_7 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会决定任命、任命的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由本级人民代表大会常务委员会主任会议组织：", .candidate, ["副省长、副市长、副县长、副区长", "人民政府秘书长、厅长、局长、委员会（办公室）主任", "人民代表大会专门委员会副主任委员和委员", "人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员", "监察委员会副主任、委员", "人民法院副院长", "人民检察院副检察长", "其他人员"]⟩
theorem rule_9c526e742e3f_7 (e : Evidence) :
    confirmed check_9c526e742e3f_7 e = true ↔ e.sameCase = true ∧ e.common check_9c526e742e3f_7.head = .yes ∧
      (∃ s ∈ check_9c526e742e3f_7.items, matched check_9c526e742e3f_7 e s = true) ∧
      (requiresAll check_9c526e742e3f_7.mode = true → ∀ s ∈ check_9c526e742e3f_7.items, accounted check_9c526e742e3f_7 e s = true) :=
  confirmed_iff check_9c526e742e3f_7 e
set_option maxRecDepth 4096 in
example : tests check_9c526e742e3f_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第七条（节选）　地名的命名应遵守下列原则：（一）有利于维护国家统一、领土主权完整、国家尊严和国内各民族的团结；（二）符合国家方针政策，不带有侮辱性质或庸俗内容；（三）符合城乡总体规划要求，反映当地历史、地理、文化、经济特征；（四）一般不用人名命名地名，不用外国地名命名地名；（五）一个县的各乡（镇）、街道办事处、居民委员会不重名；一个乡（镇）的村民委员会自然村（屯）不重名；一个城市的居民区、路、街、巷、广场不重名；（六）一个城市内的各种大型建筑物名称不重名；（七）著名的山脉、河流等自然地理实体跨出本行政区域的，不以其名称作为行政区域专名；（八）市以下行政区划名称应与驻地名称一致，以地名派生的单位名称应与主地名一致，各专业部门管理的台、站、港、场、桥、渡口等名称应与当地主地名一致；（九）地名用字必须规范，避免使用生僻字、同音字和字形、字音易混淆或易产生歧义的字。
逐项要求的履行记录
-/
def check_30a7c90e68c7_7 : Rule :=
  ⟨"地名的命名应遵守下列原则：", .duty, ["有利于维护国家统一、领土主权完整、国家尊严和国内各民族的团结", "符合国家方针政策，不带有侮辱性质或庸俗内容", "符合城乡总体规划要求，反映当地历史、地理、文化、经济特征", "一般不用人名命名地名，不用外国地名命名地名", "一个县的各乡（镇）、街道办事处、居民委员会不重名；一个乡（镇）的村民委员会自然村（屯）不重名；一个城市的居民区、路、街、巷、广场不重名", "一个城市内的各种大型建筑物名称不重名", "著名的山脉、河流等自然地理实体跨出本行政区域的，不以其名称作为行政区域专名", "市以下行政区划名称应与驻地名称一致，以地名派生的单位名称应与主地名一致，各专业部门管理的台、站、港、场、桥、渡口等名称应与当地主地名一致", "地名用字必须规范，避免使用生僻字、同音字和字形、字音易混淆或易产生歧义的字"]⟩
theorem rule_30a7c90e68c7_7 (e : Evidence) :
    confirmed check_30a7c90e68c7_7 e = true ↔ e.sameCase = true ∧ e.common check_30a7c90e68c7_7.head = .yes ∧
      (∃ s ∈ check_30a7c90e68c7_7.items, matched check_30a7c90e68c7_7 e s = true) ∧
      (requiresAll check_30a7c90e68c7_7.mode = true → ∀ s ∈ check_30a7c90e68c7_7.items, accounted check_30a7c90e68c7_7 e s = true) :=
  confirmed_iff check_30a7c90e68c7_7 e
set_option maxRecDepth 4096 in
example : tests check_30a7c90e68c7_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十五条（节选）　下列区域为大伙房水库输水工程保护范围：（一）西江水库、凤鸣水库有堤坝的，由其管理范围边界外延100米，无堤坝的，由其管理范围边界外延至分水岭脊线；大伙房水库由其管理范围边界外延至分水岭脊线；西江水库、凤鸣水库、大伙房水库坝下征收土地边界外延200米;（二）苏子河河段管理范围边界向河道上游延伸1000米，向两侧水平方向各延伸100米；（三）输水隧洞中心线向两侧水平方向各延伸50米；（四）地下输水管道中心线向两侧水平方向各延伸50米；（五）其他输水工程设施征收土地边界外延50米；（六）穿越河道由输水管道中心线向河道上游延伸1000米，下游延伸2000米。
列举事项的分项归属
-/
def check_f03923fd2e64_15 : Rule :=
  ⟨"下列区域为大伙房水库输水工程保护范围：", .candidate, ["西江水库、凤鸣水库有堤坝的，由其管理范围边界外延100米，无堤坝的，由其管理范围边界外延至分水岭脊线；大伙房水库由其管理范围边界外延至分水岭脊线；西江水库、凤鸣水库、大伙房水库坝下征收土地边界外延200米", "苏子河河段管理范围边界向河道上游延伸1000米，向两侧水平方向各延伸100米", "输水隧洞中心线向两侧水平方向各延伸50米", "地下输水管道中心线向两侧水平方向各延伸50米", "其他输水工程设施征收土地边界外延50米", "穿越河道由输水管道中心线向河道上游延伸1000米，下游延伸2000米"]⟩
theorem rule_f03923fd2e64_15 (e : Evidence) :
    confirmed check_f03923fd2e64_15 e = true ↔ e.sameCase = true ∧ e.common check_f03923fd2e64_15.head = .yes ∧
      (∃ s ∈ check_f03923fd2e64_15.items, matched check_f03923fd2e64_15 e s = true) ∧
      (requiresAll check_f03923fd2e64_15.mode = true → ∀ s ∈ check_f03923fd2e64_15.items, accounted check_f03923fd2e64_15 e s = true) :=
  confirmed_iff check_f03923fd2e64_15 e
set_option maxRecDepth 4096 in
example : tests check_f03923fd2e64_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第二十一条（节选）　常务委员会依法对下列财政经济工作事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准规划纲要、国民经济和社会发展计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）地方金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_2f9819b82902_21 : Rule :=
  ⟨"常务委员会依法对下列财政经济工作事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准规划纲要、国民经济和社会发展计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "地方金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_2f9819b82902_21 (e : Evidence) :
    confirmed check_2f9819b82902_21 e = true ↔ e.sameCase = true ∧ e.common check_2f9819b82902_21.head = .yes ∧
      (∃ s ∈ check_2f9819b82902_21.items, matched check_2f9819b82902_21 e s = true) ∧
      (requiresAll check_2f9819b82902_21.mode = true → ∀ s ∈ check_2f9819b82902_21.items, accounted check_2f9819b82902_21 e s = true) :=
  confirmed_iff check_2f9819b82902_21 e
set_option maxRecDepth 4096 in
example : tests check_2f9819b82902_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十条（节选）　居民会议的职权：（一）听取并审议居民委员会的工作报告和财务收支情况的报告；（二）讨论决定本居民区公共事务和公益事业等重大事项；（三）制定、修改居民公约；（四）撤换和补选居民委员会成员；（五）变更或撤销居民委员会不适当的决定；（六）讨论决定其他涉及全体居民利益的重大问题。
列举事项的分项归属
-/
def check_db8fea1af39f_10 : Rule :=
  ⟨"居民会议的职权：", .candidate, ["听取并审议居民委员会的工作报告和财务收支情况的报告", "讨论决定本居民区公共事务和公益事业等重大事项", "制定、修改居民公约", "撤换和补选居民委员会成员", "变更或撤销居民委员会不适当的决定", "讨论决定其他涉及全体居民利益的重大问题"]⟩
theorem rule_db8fea1af39f_10 (e : Evidence) :
    confirmed check_db8fea1af39f_10 e = true ↔ e.sameCase = true ∧ e.common check_db8fea1af39f_10.head = .yes ∧
      (∃ s ∈ check_db8fea1af39f_10.items, matched check_db8fea1af39f_10 e s = true) ∧
      (requiresAll check_db8fea1af39f_10.mode = true → ∀ s ∈ check_db8fea1af39f_10.items, accounted check_db8fea1af39f_10 e s = true) :=
  confirmed_iff check_db8fea1af39f_10 e
set_option maxRecDepth 4096 in
example : tests check_db8fea1af39f_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第三十五条（节选）　劳动关系三方共同研究解决如下劳动关系方面的重大事项：（一）推行和完善平等协商、集体合同制度以及劳动合同制度；（二）企业改制改组过程中的劳动关系；（三）企业工资收入分配；（四）最低工资、工作时间和休息休假、劳动安全卫生、女职工和未成年工特殊保护、生活福利待遇、职业技能培训等职工劳动权利的维护；（五）劳动争议的预防和处理；（六）职工民主管理和工会组织建设；（七）其他有关劳动关系调整的事项。
列举事项的分项归属
-/
def check_d70e081f13f4_35 : Rule :=
  ⟨"劳动关系三方共同研究解决如下劳动关系方面的重大事项：", .candidate, ["推行和完善平等协商、集体合同制度以及劳动合同制度", "企业改制改组过程中的劳动关系", "企业工资收入分配", "最低工资、工作时间和休息休假、劳动安全卫生、女职工和未成年工特殊保护、生活福利待遇、职业技能培训等职工劳动权利的维护", "劳动争议的预防和处理", "职工民主管理和工会组织建设", "其他有关劳动关系调整的事项"]⟩
theorem rule_d70e081f13f4_35 (e : Evidence) :
    confirmed check_d70e081f13f4_35 e = true ↔ e.sameCase = true ∧ e.common check_d70e081f13f4_35.head = .yes ∧
      (∃ s ∈ check_d70e081f13f4_35.items, matched check_d70e081f13f4_35 e s = true) ∧
      (requiresAll check_d70e081f13f4_35.mode = true → ∀ s ∈ check_d70e081f13f4_35.items, accounted check_d70e081f13f4_35 e s = true) :=
  confirmed_iff check_d70e081f13f4_35 e
set_option maxRecDepth 4096 in
example : tests check_d70e081f13f4_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第四十一条（节选）　消费者协会履行下列公益性职责：（一）宣传保护消费者合法权益的法律、法规和规章，开展消费知识教育，向消费者提供消费信息和咨询服务，提高消费者维护自身合法权益的能力，引导文明、健康、节约资源和保护环境的消费方式；（二）参与制定有关消费者权益的法律、法规、规章和强制性标准；（三）参与有关行政管理部门对商品和服务的监督、检查；（四）对商品和服务的质量、价格、售后服务和消费者的意见进行调查、比较试验和分析评议；（五）就有关消费者合法权益的问题，向有关部门反映、查询，提出建议；（六）受理消费者的投诉，并对投诉事项进行调查、调解；（七）投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人鉴定，鉴定人应当出具鉴定意见；（八）就损害消费者合法权益的行为，支持受损害的消费者依法提起诉讼；（九）对损害消费者合法权益的行为，通过大众传播媒介予以揭露、批评；（十）参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会，并独立发表意见；(十一)推动跨行政区域消费争议解决、信息互通共享；（十二）法律、法规规定的其他公益性职责。
职责清单中适用项目的记录
-/
def check_7a9adcfda7c8_41 : Rule :=
  ⟨"消费者协会履行下列公益性职责：", .role, ["宣传保护消费者合法权益的法律、法规和规章，开展消费知识教育，向消费者提供消费信息和咨询服务，提高消费者维护自身合法权益的能力，引导文明、健康、节约资源和保护环境的消费方式", "参与制定有关消费者权益的法律、法规、规章和强制性标准", "参与有关行政管理部门对商品和服务的监督、检查", "对商品和服务的质量、价格、售后服务和消费者的意见进行调查、比较试验和分析评议", "就有关消费者合法权益的问题，向有关部门反映、查询，提出建议", "受理消费者的投诉，并对投诉事项进行调查、调解", "投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人鉴定，鉴定人应当出具鉴定意见", "就损害消费者合法权益的行为，支持受损害的消费者依法提起诉讼", "对损害消费者合法权益的行为，通过大众传播媒介予以揭露、批评", "参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会，并独立发表意见", "推动跨行政区域消费争议解决、信息互通共享", "法律、法规规定的其他公益性职责"]⟩
theorem rule_7a9adcfda7c8_41 (e : Evidence) :
    confirmed check_7a9adcfda7c8_41 e = true ↔ e.sameCase = true ∧ e.common check_7a9adcfda7c8_41.head = .yes ∧
      (∃ s ∈ check_7a9adcfda7c8_41.items, matched check_7a9adcfda7c8_41 e s = true) ∧
      (requiresAll check_7a9adcfda7c8_41.mode = true → ∀ s ∈ check_7a9adcfda7c8_41.items, accounted check_7a9adcfda7c8_41 e s = true) :=
  confirmed_iff check_7a9adcfda7c8_41 e
set_option maxRecDepth 4096 in
example : tests check_7a9adcfda7c8_41 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第八条（节选）　各级爱卫会的职责：（一）宣传和贯彻有关爱国卫生工作的法律、法规、规章；（二）统一规划和部署本行政区域的爱国卫生工作；（三）指导、监督、检查、评价和协调本行政区域的爱国卫生工作；（四）动员和组织全社会成员参加除害防病的社会卫生活动；（五）组织开展全民健康教育活动。
职责清单中适用项目的记录
-/
def check_e67428e3329d_8 : Rule :=
  ⟨"各级爱卫会的职责：", .role, ["宣传和贯彻有关爱国卫生工作的法律、法规、规章", "统一规划和部署本行政区域的爱国卫生工作", "指导、监督、检查、评价和协调本行政区域的爱国卫生工作", "动员和组织全社会成员参加除害防病的社会卫生活动", "组织开展全民健康教育活动"]⟩
theorem rule_e67428e3329d_8 (e : Evidence) :
    confirmed check_e67428e3329d_8 e = true ↔ e.sameCase = true ∧ e.common check_e67428e3329d_8.head = .yes ∧
      (∃ s ∈ check_e67428e3329d_8.items, matched check_e67428e3329d_8 e s = true) ∧
      (requiresAll check_e67428e3329d_8.mode = true → ∀ s ∈ check_e67428e3329d_8.items, accounted check_e67428e3329d_8 e s = true) :=
  confirmed_iff check_e67428e3329d_8 e
set_option maxRecDepth 4096 in
example : tests check_e67428e3329d_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
