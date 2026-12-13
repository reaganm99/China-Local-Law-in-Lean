import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十三条（节选）　从事城市生活垃圾清扫、收集、运输和处理的服务企业应当按照住房和城乡建设行政主管部门规定的时间、地点，清扫、收集、运输、处理垃圾，做到日产日清，保持生活垃圾收集设施和周边环境卫生干净、整洁。
适用语境与履行义务
-/
def check_6b0da92686d8_13 : Rule :=
  ⟨"从事城市生活垃圾清扫、收集、运输和处理的服务企业", "从事城市生活垃圾清扫、收集、运输和处理的服务企业", "", "按照住房和城乡建设行政主管部门规定的时间、地点，清扫、收集、运输、处理垃圾，做到日产日清，保持生活垃圾收集设施和周边环境卫生干净、整洁", .duty⟩
theorem rule_6b0da92686d8_13 (e : Evidence) :
    review check_6b0da92686d8_13 e = outcome check_6b0da92686d8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_13.context = .yes ∧ e.party check_6b0da92686d8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_13.action = .yes ∧ qualification check_6b0da92686d8_13 e = .yes :=
  review_iff check_6b0da92686d8_13 e
example : tests check_6b0da92686d8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十六条（节选）　从事餐饮服务的企业和个人应当设置符合标准的餐厨垃圾收集容器、油水分离器或油水隔油池等设施，并保障设施的正常运行，产生的餐厨垃圾实行统一收运、集中处理，鼓励对餐厨垃圾进行资源化利用和无害化处理。
适用语境与履行义务
-/
def check_6b0da92686d8_16 : Rule :=
  ⟨"从事餐饮服务的企业和个人", "从事餐饮服务的企业和个人", "", "设置符合标准的餐厨垃圾收集容器、油水分离器或油水隔油池等设施，并保障设施的正常运行，产生的餐厨垃圾实行统一收运、集中处理，鼓励对餐厨垃圾进行资源化利用和无害化处理", .duty⟩
theorem rule_6b0da92686d8_16 (e : Evidence) :
    review check_6b0da92686d8_16 e = outcome check_6b0da92686d8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_16.context = .yes ∧ e.party check_6b0da92686d8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_16.action = .yes ∧ qualification check_6b0da92686d8_16 e = .yes :=
  review_iff check_6b0da92686d8_16 e
example : tests check_6b0da92686d8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十二条（节选）　村庄可腐烂垃圾采取堆肥还田、科学填埋等源头减量措施就近就地科学处置，不可腐烂垃圾应当集中处置。
适用语境与履行义务
-/
def check_6b0da92686d8_22 : Rule :=
  ⟨"村庄可腐烂垃圾采取堆肥还田、科学填埋等源头减量措施就近就地科学处置", "不可腐烂垃圾", "", "集中处置", .duty⟩
theorem rule_6b0da92686d8_22 (e : Evidence) :
    review check_6b0da92686d8_22 e = outcome check_6b0da92686d8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_22.context = .yes ∧ e.party check_6b0da92686d8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_22.action = .yes ∧ qualification check_6b0da92686d8_22 e = .yes :=
  review_iff check_6b0da92686d8_22 e
example : tests check_6b0da92686d8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十三条（节选）　乡（镇）人民政府所在地和有条件的集市应当对生活污水进行集中处理。
适用语境与履行义务
-/
def check_6b0da92686d8_23 : Rule :=
  ⟨"乡（镇）人民政府所在地和有条件的集市", "乡（镇）人民政府所在地和有条件的集市", "", "对生活污水进行集中处理", .duty⟩
theorem rule_6b0da92686d8_23 (e : Evidence) :
    review check_6b0da92686d8_23 e = outcome check_6b0da92686d8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_23.context = .yes ∧ e.party check_6b0da92686d8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_23.action = .yes ∧ qualification check_6b0da92686d8_23 e = .yes :=
  review_iff check_6b0da92686d8_23 e
example : tests check_6b0da92686d8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第六条（节选）　州人民政府应当制定怒江美丽公路路域环境总体规划。
适用语境与履行义务
-/
def check_c75d590da3b6_6 : Rule :=
  ⟨"州人民政府", "州人民政府", "", "制定怒江美丽公路路域环境总体规划", .duty⟩
theorem rule_c75d590da3b6_6 (e : Evidence) :
    review check_c75d590da3b6_6 e = outcome check_c75d590da3b6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c75d590da3b6_6.context = .yes ∧ e.party check_c75d590da3b6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c75d590da3b6_6.action = .yes ∧ qualification check_c75d590da3b6_6 e = .yes :=
  review_iff check_c75d590da3b6_6 e
example : tests check_c75d590da3b6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第九条（节选）　未经批准，不得设置各类户外宣传广告标牌标语。
适用语境与禁止行为
-/
def check_c75d590da3b6_9 : Rule :=
  ⟨"未经批准", "未经批准", "", "设置各类户外宣传广告标牌标语", .ban⟩
theorem rule_c75d590da3b6_9 (e : Evidence) :
    review check_c75d590da3b6_9 e = outcome check_c75d590da3b6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c75d590da3b6_9.context = .yes ∧ e.party check_c75d590da3b6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c75d590da3b6_9.action = .yes ∧ qualification check_c75d590da3b6_9 e = .yes :=
  review_iff check_c75d590da3b6_9 e
example : tests check_c75d590da3b6_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第八条（节选）　公民应当热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗、遵守居民公约、村规民约、行业规范以及其他文明行为规范。
适用语境与履行义务
-/
def check_52b1ad72c27d_8 : Rule :=
  ⟨"公民", "公民", "", "热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗、遵守居民公约、村规民约、行业规范以及其他文明行为规范", .duty⟩
theorem rule_52b1ad72c27d_8 (e : Evidence) :
    review check_52b1ad72c27d_8 e = outcome check_52b1ad72c27d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b1ad72c27d_8.context = .yes ∧ e.party check_52b1ad72c27d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b1ad72c27d_8.action = .yes ∧ qualification check_52b1ad72c27d_8 e = .yes :=
  review_iff check_52b1ad72c27d_8 e
example : tests check_52b1ad72c27d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第九条（节选）　村规民约、居民公约应当引导村（居）民摒弃不良习俗，破旧立新，嫁娶从简，反对封建迷信，文明开展祭祀祭奠活动。
适用语境与履行义务
-/
def check_52b1ad72c27d_9 : Rule :=
  ⟨"村规民约、居民公约", "村规民约、居民公约", "", "引导村（居）民摒弃不良习俗，破旧立新，嫁娶从简，反对封建迷信，文明开展祭祀祭奠活动", .duty⟩
theorem rule_52b1ad72c27d_9 (e : Evidence) :
    review check_52b1ad72c27d_9 e = outcome check_52b1ad72c27d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b1ad72c27d_9.context = .yes ∧ e.party check_52b1ad72c27d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b1ad72c27d_9.action = .yes ∧ qualification check_52b1ad72c27d_9 e = .yes :=
  review_iff check_52b1ad72c27d_9 e
example : tests check_52b1ad72c27d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十四条（节选）　餐饮服务经营者应当主动对消费者进行防止食品浪费提示提醒，配备公勺公筷，为消费者提供安全、卫生、环保、便携的打包服务。
适用语境与履行义务
-/
def check_52b1ad72c27d_24 : Rule :=
  ⟨"餐饮服务经营者", "餐饮服务经营者", "", "主动对消费者进行防止食品浪费提示提醒，配备公勺公筷，为消费者提供安全、卫生、环保、便携的打包服务", .duty⟩
theorem rule_52b1ad72c27d_24 (e : Evidence) :
    review check_52b1ad72c27d_24 e = outcome check_52b1ad72c27d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b1ad72c27d_24.context = .yes ∧ e.party check_52b1ad72c27d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b1ad72c27d_24.action = .yes ∧ qualification check_52b1ad72c27d_24 e = .yes :=
  review_iff check_52b1ad72c27d_24 e
example : tests check_52b1ad72c27d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十七条（节选）　公共媒体应当刊播公益广告，倡导文明理念，褒扬和宣传文明行为，加强对不文明行为的舆论监督，依法依规曝光和批评不文明行为，营造全社会鼓励和促进文明行为的舆论氛围。
适用语境与履行义务
-/
def check_52b1ad72c27d_27 : Rule :=
  ⟨"公共媒体", "公共媒体", "", "刊播公益广告，倡导文明理念，褒扬和宣传文明行为，加强对不文明行为的舆论监督，依法依规曝光和批评不文明行为，营造全社会鼓励和促进文明行为的舆论氛围", .duty⟩
theorem rule_52b1ad72c27d_27 (e : Evidence) :
    review check_52b1ad72c27d_27 e = outcome check_52b1ad72c27d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b1ad72c27d_27.context = .yes ∧ e.party check_52b1ad72c27d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b1ad72c27d_27.action = .yes ∧ qualification check_52b1ad72c27d_27 e = .yes :=
  review_iff check_52b1ad72c27d_27 e
example : tests check_52b1ad72c27d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十九条（节选）　文化行政主管部门对认定的本级非物质文化遗产代表性项目代表性传承人、保护责任单位，应当报本级人民政府批准、公布。
适用语境与履行义务
-/
def check_008e04bcb31b_19 : Rule :=
  ⟨"文化行政主管部门对认定的本级非物质文化遗产代表性项目代表性传承人、保护责任单位", "文化行政主管部门对认定的本级非物质文化遗产代表性项目代表性传承人、保护责任单位", "", "报本级人民政府批准、公布", .duty⟩
theorem rule_008e04bcb31b_19 (e : Evidence) :
    review check_008e04bcb31b_19 e = outcome check_008e04bcb31b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_008e04bcb31b_19.context = .yes ∧ e.party check_008e04bcb31b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_008e04bcb31b_19.action = .yes ∧ qualification check_008e04bcb31b_19 e = .yes :=
  review_iff check_008e04bcb31b_19 e
example : tests check_008e04bcb31b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十九条（节选）　民族传统文化生态保护区应当征求特定区域的居民意见，组织专家论证，科学合理制定专项保护规划，并纳入当地城乡建设规划。
适用语境与履行义务
-/
def check_008e04bcb31b_29 : Rule :=
  ⟨"民族传统文化生态保护区", "民族传统文化生态保护区", "", "征求特定区域的居民意见，组织专家论证，科学合理制定专项保护规划，并纳入当地城乡建设规划", .duty⟩
theorem rule_008e04bcb31b_29 (e : Evidence) :
    review check_008e04bcb31b_29 e = outcome check_008e04bcb31b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_008e04bcb31b_29.context = .yes ∧ e.party check_008e04bcb31b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_008e04bcb31b_29.action = .yes ∧ qualification check_008e04bcb31b_29 e = .yes :=
  review_iff check_008e04bcb31b_29 e
example : tests check_008e04bcb31b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十一条（节选）　鼓励有条件的保护区开展特色文化旅游和符合其特色的文化项目的开发经营活动，相关部门应当给予政策优惠和扶持。
适用语境与履行义务
-/
def check_008e04bcb31b_31 : Rule :=
  ⟨"鼓励有条件的保护区开展特色文化旅游和符合其特色的文化项目的开发经营活动", "相关部门", "", "给予政策优惠和扶持", .duty⟩
theorem rule_008e04bcb31b_31 (e : Evidence) :
    review check_008e04bcb31b_31 e = outcome check_008e04bcb31b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_008e04bcb31b_31.context = .yes ∧ e.party check_008e04bcb31b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_008e04bcb31b_31.action = .yes ∧ qualification check_008e04bcb31b_31 e = .yes :=
  review_iff check_008e04bcb31b_31 e
example : tests check_008e04bcb31b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十八条（节选）　非物质文化遗产资源丰富的地区，根据工作需要，经机构编制管理机关批准，依据法律法规可以设立非物质文化遗产保护机构，开展非物质文化遗产的保护工作。
适用语境与选择办理
-/
def check_008e04bcb31b_38 : Rule :=
  ⟨"非物质文化遗产资源丰富的地区，根据工作需要，经机构编制管理机关批准", "依据法律法规", "", "设立非物质文化遗产保护机构，开展非物质文化遗产的保护工作", .choice⟩
theorem rule_008e04bcb31b_38 (e : Evidence) :
    review check_008e04bcb31b_38 e = outcome check_008e04bcb31b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_008e04bcb31b_38.context = .yes ∧ e.party check_008e04bcb31b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_008e04bcb31b_38.action = .yes ∧ qualification check_008e04bcb31b_38 e = .yes :=
  review_iff check_008e04bcb31b_38 e
example : tests check_008e04bcb31b_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
