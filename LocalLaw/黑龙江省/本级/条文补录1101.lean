import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第四十七条（节选）　省人民政府中医药主管部门应当建立中医药专业人才评价机制，组织开展省级名中医评选活动。
并列两项任务
-/
def check_ff926fcc50f5_47 : Rule := ⟨"省人民政府中医药主管部门", "建立中医药专业人才评价机制", "组织开展省级名中医评选活动", []⟩
theorem rule_ff926fcc50f5_47 (x : Record) :
    review check_ff926fcc50f5_47 x = .missing ↔ gap check_ff926fcc50f5_47 x :=
  missing_iff check_ff926fcc50f5_47 x
example : tests check_ff926fcc50f5_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第十一条（节选）　各级人民政府应当加大高标准农田建设投入和管护力度，推进高标准农田建设；
并列两项任务
-/
def check_2774f6746c99_11 : Rule := ⟨"各级人民政府", "加大高标准农田建设投入和管护力度", "推进高标准农田建设", []⟩
theorem rule_2774f6746c99_11 (x : Record) :
    review check_2774f6746c99_11 x = .missing ↔ gap check_2774f6746c99_11 x :=
  missing_iff check_2774f6746c99_11 x
example : tests check_2774f6746c99_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第十二条（节选）　县级以上人民政府应当加强农业种质资源收集、保护和开发利用，支持国家和省级种质资源库建设；
并列两项任务
-/
def check_2774f6746c99_12 : Rule := ⟨"县级以上人民政府", "加强农业种质资源收集、保护和开发利用", "支持国家和省级种质资源库建设", []⟩
theorem rule_2774f6746c99_12 (x : Record) :
    review check_2774f6746c99_12 x = .missing ↔ gap check_2774f6746c99_12 x :=
  missing_iff check_2774f6746c99_12 x
example : tests check_2774f6746c99_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第四十二条（节选）　各级人民政府应当加强教育引导、实践养成和制度保障，推动社会主义核心价值观融入农村发展和农民生活；
并列两项任务
-/
def check_2774f6746c99_42 : Rule := ⟨"各级人民政府", "加强教育引导、实践养成和制度保障", "推动社会主义核心价值观融入农村发展和农民生活", []⟩
theorem rule_2774f6746c99_42 (x : Record) :
    review check_2774f6746c99_42 x = .missing ↔ gap check_2774f6746c99_42 x :=
  missing_iff check_2774f6746c99_42 x
example : tests check_2774f6746c99_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第五十三条（节选）　各级人民政府应当加强法治乡村建设宣传教育，培育法治文化，引导基层干部和村民尊法、学法、守法、用法；
并列三项任务
-/
def check_2774f6746c99_53 : Rule := ⟨"各级人民政府", "加强法治乡村建设宣传教育", "培育法治文化", ["引导基层干部和村民尊法、学法、守法、用法"]⟩
theorem rule_2774f6746c99_53 (x : Record) :
    review check_2774f6746c99_53 x = .missing ↔ gap check_2774f6746c99_53 x :=
  missing_iff check_2774f6746c99_53 x
example : tests check_2774f6746c99_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第五十七条（节选）　县级以上人民政府应当合理配置教育资源，推进县域义务教育优质均衡发展，改善农村义务教育学校基本办学条件；
并列三项任务
-/
def check_2774f6746c99_57 : Rule := ⟨"县级以上人民政府", "合理配置教育资源", "推进县域义务教育优质均衡发展", ["改善农村义务教育学校基本办学条件"]⟩
theorem rule_2774f6746c99_57 (x : Record) :
    review check_2774f6746c99_57 x = .missing ↔ gap check_2774f6746c99_57 x :=
  missing_iff check_2774f6746c99_57 x
example : tests check_2774f6746c99_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第五十八条（节选）　县级以上人民政府应当落实城乡统筹的社会保障制度，支持农民按照规定参加城乡居民基本养老保险、基本医疗保险，推进城乡最低生活保障制度统筹发展，提高农村特困人员供养等社会救助水平，加强对农村留守儿童、妇女和老年人以及残疾人、困境儿童等群体的关爱服务，支持发展农村普惠型养老服务和互助性养老。
并列六项任务
-/
def check_2774f6746c99_58 : Rule := ⟨"县级以上人民政府", "落实城乡统筹的社会保障制度", "支持农民按照规定参加城乡居民基本养老保险、基本医疗保险", ["推进城乡最低生活保障制度统筹发展", "提高农村特困人员供养等社会救助水平", "加强对农村留守儿童、妇女和老年人以及残疾人、困境儿童等群体的关爱服务", "支持发展农村普惠型养老服务和互助性养老"]⟩
theorem rule_2774f6746c99_58 (x : Record) :
    review check_2774f6746c99_58 x = .missing ↔ gap check_2774f6746c99_58 x :=
  missing_iff check_2774f6746c99_58 x
example : tests check_2774f6746c99_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十三条（节选）　企业、事业单位应当制定落实职工代表大会制度的具体规定，建立健全考核、检查、奖惩及档案管理等工作制度。
并列两项任务
-/
def check_6093593b1cdf_13 : Rule := ⟨"企业、事业单位", "制定落实职工代表大会制度的具体规定", "建立健全考核、检查、奖惩及档案管理等工作制度", []⟩
theorem rule_6093593b1cdf_13 (x : Record) :
    review check_6093593b1cdf_13 x = .missing ↔ gap check_6093593b1cdf_13 x :=
  missing_iff check_6093593b1cdf_13 x
example : tests check_6093593b1cdf_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第六十九条（节选）　人民法院应当探索建立重整识别、预重整等破产拯救机制，完善破产案件繁简分流、简易破产案件快速审理机制，提高破产案件办理效率。
并列三项任务
-/
def check_d525f3e32ae3_69 : Rule := ⟨"人民法院", "探索建立重整识别、预重整等破产拯救机制", "完善破产案件繁简分流、简易破产案件快速审理机制", ["提高破产案件办理效率"]⟩
theorem rule_d525f3e32ae3_69 (x : Record) :
    review check_d525f3e32ae3_69 x = .missing ↔ gap check_d525f3e32ae3_69 x :=
  missing_iff check_d525f3e32ae3_69 x
example : tests check_d525f3e32ae3_69 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第三十六条（节选）　县级以上人民政府有关部门应当推进体育与旅游相互融合，支持企业开发市场需求大、适应性强的体育旅游和健身休闲器材装备，完善公共服务，提高服务水平；
并列四项任务
-/
def check_1d49744e4d96_36 : Rule := ⟨"县级以上人民政府有关部门", "推进体育与旅游相互融合", "支持企业开发市场需求大、适应性强的体育旅游和健身休闲器材装备", ["完善公共服务", "提高服务水平"]⟩
theorem rule_1d49744e4d96_36 (x : Record) :
    review check_1d49744e4d96_36 x = .missing ↔ gap check_1d49744e4d96_36 x :=
  missing_iff check_1d49744e4d96_36 x
example : tests check_1d49744e4d96_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第四十条（节选）　县级以上人民政府有关部门应当推动博物馆、古籍展示馆、考古遗址、非物质文化遗产传习基地和传统民俗活动场所等纳入旅游线路，推进研究成果转化为旅游讲解内容；
并列两项任务
-/
def check_1d49744e4d96_40 : Rule := ⟨"县级以上人民政府有关部门", "推动博物馆、古籍展示馆、考古遗址、非物质文化遗产传习基地和传统民俗活动场所等纳入旅游线路", "推进研究成果转化为旅游讲解内容", []⟩
theorem rule_1d49744e4d96_40 (x : Record) :
    review check_1d49744e4d96_40 x = .missing ↔ gap check_1d49744e4d96_40 x :=
  missing_iff check_1d49744e4d96_40 x
example : tests check_1d49744e4d96_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第二十九条（节选）　县级以上人民政府应当建立日常运行保障和绩效奖励相结合的经费支持机制，支持建立区域性、行业性技术市场机构；
并列两项任务
-/
def check_e2406d99cb28_29 : Rule := ⟨"县级以上人民政府", "建立日常运行保障和绩效奖励相结合的经费支持机制", "支持建立区域性、行业性技术市场机构", []⟩
theorem rule_e2406d99cb28_29 (x : Record) :
    review check_e2406d99cb28_29 x = .missing ↔ gap check_e2406d99cb28_29 x :=
  missing_iff check_e2406d99cb28_29 x
example : tests check_e2406d99cb28_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十六条（节选）　农村公路建设、设计、施工和监理单位应当明确安全和质量管理责任，落实安全和质量保证措施。
并列两项任务
-/
def check_9f51e910a6a9_16 : Rule := ⟨"农村公路建设、设计、施工和监理单位", "明确安全和质量管理责任", "落实安全和质量保证措施", []⟩
theorem rule_9f51e910a6a9_16 (x : Record) :
    review check_9f51e910a6a9_16 x = .missing ↔ gap check_9f51e910a6a9_16 x :=
  missing_iff check_9f51e910a6a9_16 x
example : tests check_9f51e910a6a9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十二条（节选）　各级农业行政主管部门应当组织沼气生产单位和个人对沼渣、沼液实行综合利用，发展有机、绿色和无公害农产品。
并列两项任务
-/
def check_fbffbd5cd8bd_12 : Rule := ⟨"各级农业行政主管部门", "组织沼气生产单位和个人对沼渣、沼液实行综合利用", "发展有机、绿色和无公害农产品", []⟩
theorem rule_fbffbd5cd8bd_12 (x : Record) :
    review check_fbffbd5cd8bd_12 x = .missing ↔ gap check_fbffbd5cd8bd_12 x :=
  missing_iff check_fbffbd5cd8bd_12 x
example : tests check_fbffbd5cd8bd_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第十二条（节选）　县级以上教育主管部门应当实施教育扶贫工程，全面落实贫困地区农村学生学前教育、义务教育、高中教育、职业教育、高等教育各项优惠政策。
并列两项任务
-/
def check_3fe91283670b_12 : Rule := ⟨"县级以上教育主管部门", "实施教育扶贫工程", "全面落实贫困地区农村学生学前教育、义务教育、高中教育、职业教育、高等教育各项优惠政策", []⟩
theorem rule_3fe91283670b_12 (x : Record) :
    review check_3fe91283670b_12 x = .missing ↔ gap check_3fe91283670b_12 x :=
  missing_iff check_3fe91283670b_12 x
example : tests check_3fe91283670b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十七条（节选）　项目建设单位应当建立健全质量管理和监督机制，实行质量责任制。
并列两项任务
-/
def check_342de8a767b8_17 : Rule := ⟨"项目建设单位", "建立健全质量管理和监督机制", "实行质量责任制", []⟩
theorem rule_342de8a767b8_17 (x : Record) :
    review check_342de8a767b8_17 x = .missing ↔ gap check_342de8a767b8_17 x :=
  missing_iff check_342de8a767b8_17 x
example : tests check_342de8a767b8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第七条（节选）　医疗机构、药品经营单位（以下统称医药机构）等单位和医药卫生行业协会应当加强行业自律，规范医药服务行为，促进行业规范和自我约束，引导依法、合理使用医疗保障基金。
并列四项任务
-/
def check_afcbd31cdcbd_7 : Rule := ⟨"医疗机构、药品经营单位（以下统称医药机构）等单位和医药卫生行业协会", "加强行业自律", "规范医药服务行为", ["促进行业规范和自我约束", "引导依法、合理使用医疗保障基金"]⟩
theorem rule_afcbd31cdcbd_7 (x : Record) :
    review check_afcbd31cdcbd_7 x = .missing ↔ gap check_afcbd31cdcbd_7 x :=
  missing_iff check_afcbd31cdcbd_7 x
example : tests check_afcbd31cdcbd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第十条（节选）　人民法院、人民检察院、公安部门和司法行政部门应当建立健全家庭暴力典型案例的收集、整理和发布机制，开展以案释法、警示教育等活动。
并列两项任务
-/
def check_b1f945b5241f_10 : Rule := ⟨"人民法院、人民检察院、公安部门和司法行政部门", "建立健全家庭暴力典型案例的收集、整理和发布机制", "开展以案释法、警示教育等活动", []⟩
theorem rule_b1f945b5241f_10 (x : Record) :
    review check_b1f945b5241f_10 x = .missing ↔ gap check_b1f945b5241f_10 x :=
  missing_iff check_b1f945b5241f_10 x
example : tests check_b1f945b5241f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四条（节选）　省人民政府有关部门应当制定支持新区建设发展的政策措施，推动资金、项目、技术、人才、信息等要素和资源向新区集聚，帮助新区解决建设发展中遇到的困难和问题。
并列三项任务
-/
def check_f25e31399f35_4 : Rule := ⟨"省人民政府有关部门", "制定支持新区建设发展的政策措施", "推动资金、项目、技术、人才、信息等要素和资源向新区集聚", ["帮助新区解决建设发展中遇到的困难和问题"]⟩
theorem rule_f25e31399f35_4 (x : Record) :
    review check_f25e31399f35_4 x = .missing ↔ gap check_f25e31399f35_4 x :=
  missing_iff check_f25e31399f35_4 x
example : tests check_f25e31399f35_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十三条（节选）　省、哈尔滨市人民政府应当支持新区与综合保税区、临空经济区、内陆港和铁路集装箱中心站协同发展，推动新区与满洲里、黑河、绥芬河等重要口岸城市建立协作机制，加快航空、铁路和公路等交通运输枢纽功能性建设。
并列三项任务
-/
def check_f25e31399f35_23 : Rule := ⟨"省、哈尔滨市人民政府", "支持新区与综合保税区、临空经济区、内陆港和铁路集装箱中心站协同发展", "推动新区与满洲里、黑河、绥芬河等重要口岸城市建立协作机制", ["加快航空、铁路和公路等交通运输枢纽功能性建设"]⟩
theorem rule_f25e31399f35_23 (x : Record) :
    review check_f25e31399f35_23 x = .missing ↔ gap check_f25e31399f35_23 x :=
  missing_iff check_f25e31399f35_23 x
example : tests check_f25e31399f35_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十五条（节选）　省和哈尔滨市人民政府应当支持在新区建立国际仲裁机构和商事调解机构，鼓励仲裁机构、争议解决机构和各类法律服务机构入驻新区。
并列两项任务
-/
def check_f25e31399f35_55 : Rule := ⟨"省和哈尔滨市人民政府", "支持在新区建立国际仲裁机构和商事调解机构", "鼓励仲裁机构、争议解决机构和各类法律服务机构入驻新区", []⟩
theorem rule_f25e31399f35_55 (x : Record) :
    review check_f25e31399f35_55 x = .missing ↔ gap check_f25e31399f35_55 x :=
  missing_iff check_f25e31399f35_55 x
example : tests check_f25e31399f35_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十三条（节选）　哲学社会科学类学会、协会、研究会等社会组织应当发挥自身优势，开展创作、宣传、推广、应用等为内容的哲学社会科学普及活动。
并列两项任务
-/
def check_0f36afe8b8b3_23 : Rule := ⟨"哲学社会科学类学会、协会、研究会等社会组织", "发挥自身优势", "开展创作、宣传、推广、应用等为内容的哲学社会科学普及活动", []⟩
theorem rule_0f36afe8b8b3_23 (x : Record) :
    review check_0f36afe8b8b3_23 x = .missing ↔ gap check_0f36afe8b8b3_23 x :=
  missing_iff check_0f36afe8b8b3_23 x
example : tests check_0f36afe8b8b3_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十五条（节选）　市、县人民政府应当建立并完善供热保障机制，保障享受城市居民最低生活保障待遇的用户和其他特殊困难群体的用热。
并列两项任务
-/
def check_4e963ceef32e_45 : Rule := ⟨"市、县人民政府", "建立并完善供热保障机制", "保障享受城市居民最低生活保障待遇的用户和其他特殊困难群体的用热", []⟩
theorem rule_4e963ceef32e_45 (x : Record) :
    review check_4e963ceef32e_45 x = .missing ↔ gap check_4e963ceef32e_45 x :=
  missing_iff check_4e963ceef32e_45 x
example : tests check_4e963ceef32e_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十四条（节选）　城市人民政府应当加快垃圾处理场建设，推进生活垃圾分类收集和减量化、无害化、资源化处理。
并列两项任务
-/
def check_0de4efdd2590_34 : Rule := ⟨"城市人民政府", "加快垃圾处理场建设", "推进生活垃圾分类收集和减量化、无害化、资源化处理", []⟩
theorem rule_0de4efdd2590_34 (x : Record) :
    review check_0de4efdd2590_34 x = .missing ↔ gap check_0de4efdd2590_34 x :=
  missing_iff check_0de4efdd2590_34 x
example : tests check_0de4efdd2590_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第七条（节选）　市（地）、县（市）人民政府（行署）住房和城乡建设主管部门及有关部门应当实行公开办事制度，提高办事效率，公布并执行与房地产开发有关的审批程序和时限。
并列三项任务
-/
def check_cd1a5c8936f2_7 : Rule := ⟨"市（地）、县（市）人民政府（行署）住房和城乡建设主管部门及有关部门", "实行公开办事制度", "提高办事效率", ["公布并执行与房地产开发有关的审批程序和时限"]⟩
theorem rule_cd1a5c8936f2_7 (x : Record) :
    review check_cd1a5c8936f2_7 x = .missing ↔ gap check_cd1a5c8936f2_7 x :=
  missing_iff check_cd1a5c8936f2_7 x
example : tests check_cd1a5c8936f2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第七条（节选）　常务委员会应当扩大人民代表大会代表对监督工作的参与，充分发挥代表作用。
并列两项任务
-/
def check_4c1bc09cc0a7_7 : Rule := ⟨"常务委员会", "扩大人民代表大会代表对监督工作的参与", "充分发挥代表作用", []⟩
theorem rule_4c1bc09cc0a7_7 (x : Record) :
    review check_4c1bc09cc0a7_7 x = .missing ↔ gap check_4c1bc09cc0a7_7 x :=
  missing_iff check_4c1bc09cc0a7_7 x
example : tests check_4c1bc09cc0a7_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十五条（节选）　各级人民政府及有关部门、社会团体应当采取措施，组织城镇和农村妇女接受必要的职业教育和实用技术培训，提高妇女的素质和就业能力。
并列三项任务
-/
def check_2e9ac0e0265f_15 : Rule := ⟨"各级人民政府及有关部门、社会团体", "采取措施", "组织城镇和农村妇女接受必要的职业教育和实用技术培训", ["提高妇女的素质和就业能力"]⟩
theorem rule_2e9ac0e0265f_15 (x : Record) :
    review check_2e9ac0e0265f_15 x = .missing ↔ gap check_2e9ac0e0265f_15 x :=
  missing_iff check_2e9ac0e0265f_15 x
example : tests check_2e9ac0e0265f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三十二条（节选）　设区的市的人民政府（行政公署）、县级人民政府应当推动老年教育融入居家和社区养老服务，增加老年教育资源供给，引导多元社会主体为老年人提供教育服务。
并列三项任务
-/
def check_fce799a30c2e_32 : Rule := ⟨"设区的市的人民政府（行政公署）、县级人民政府", "推动老年教育融入居家和社区养老服务", "增加老年教育资源供给", ["引导多元社会主体为老年人提供教育服务"]⟩
theorem rule_fce799a30c2e_32 (x : Record) :
    review check_fce799a30c2e_32 x = .missing ↔ gap check_fce799a30c2e_32 x :=
  missing_iff check_fce799a30c2e_32 x
example : tests check_fce799a30c2e_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第四十条（节选）　设区的市的人民政府（行政公署）、县级人民政府民政部门应当建立信用分级制度，确定居家和社区养老服务组织信用等级，实行差异化监管；
并列三项任务
-/
def check_fce799a30c2e_40 : Rule := ⟨"设区的市的人民政府（行政公署）、县级人民政府民政部门", "建立信用分级制度", "确定居家和社区养老服务组织信用等级", ["实行差异化监管"]⟩
theorem rule_fce799a30c2e_40 (x : Record) :
    review check_fce799a30c2e_40 x = .missing ↔ gap check_fce799a30c2e_40 x :=
  missing_iff check_fce799a30c2e_40 x
example : tests check_fce799a30c2e_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十三条（节选）　县级以上人民政府自然资源部门应当加强用地保障和供地服务，推广投资项目用地清单制；
并列两项任务
-/
def check_bd7007b3b854_23 : Rule := ⟨"县级以上人民政府自然资源部门", "加强用地保障和供地服务", "推广投资项目用地清单制", []⟩
theorem rule_bd7007b3b854_23 (x : Record) :
    review check_bd7007b3b854_23 x = .missing ↔ gap check_bd7007b3b854_23 x :=
  missing_iff check_bd7007b3b854_23 x
example : tests check_bd7007b3b854_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第五十条（节选）　省、设区的市级人民政府及有关部门应当推进企业级、区域级、行业级等工业互联网平台建设和应用，支持企业改造升级工业互联网内外网络，建立完善工业互联网标识解析体系，提高企业生产和管理效能。
并列四项任务
-/
def check_40d861e5aaf1_50 : Rule := ⟨"省、设区的市级人民政府及有关部门", "推进企业级、区域级、行业级等工业互联网平台建设和应用", "支持企业改造升级工业互联网内外网络", ["建立完善工业互联网标识解析体系", "提高企业生产和管理效能"]⟩
theorem rule_40d861e5aaf1_50 (x : Record) :
    review check_40d861e5aaf1_50 x = .missing ↔ gap check_40d861e5aaf1_50 x :=
  missing_iff check_40d861e5aaf1_50 x
example : tests check_40d861e5aaf1_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第五十一条（节选）　省、设区的市级人民政府及有关部门应当支持装备制造企业研制高端数控机床、工业机器人等数字化装备，加强新型传感器、智能测量仪表、网络通信模块等智能核心装置的集成应用，提升智能装备供给能力。
并列三项任务
-/
def check_40d861e5aaf1_51 : Rule := ⟨"省、设区的市级人民政府及有关部门", "支持装备制造企业研制高端数控机床、工业机器人等数字化装备", "加强新型传感器、智能测量仪表、网络通信模块等智能核心装置的集成应用", ["提升智能装备供给能力"]⟩
theorem rule_40d861e5aaf1_51 (x : Record) :
    review check_40d861e5aaf1_51 x = .missing ↔ gap check_40d861e5aaf1_51 x :=
  missing_iff check_40d861e5aaf1_51 x
example : tests check_40d861e5aaf1_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第二十一条（节选）　县级人民政府林业和草原主管部门应当指导乡镇人民政府生态护林员选聘和管理工作，加强队伍建设，落实林长责任区域林草资源网格化管护责任；
并列三项任务
-/
def check_08e2b34a6958_21 : Rule := ⟨"县级人民政府林业和草原主管部门", "指导乡镇人民政府生态护林员选聘和管理工作", "加强队伍建设", ["落实林长责任区域林草资源网格化管护责任"]⟩
theorem rule_08e2b34a6958_21 (x : Record) :
    review check_08e2b34a6958_21 x = .missing ↔ gap check_08e2b34a6958_21 x :=
  missing_iff check_08e2b34a6958_21 x
example : tests check_08e2b34a6958_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三条（节选）　机关、团体、企业事业单位和其他组织应当加强本单位档案工作，履行档案工作主体责任，提供档案保管场所，合理安排档案工作经费，保障档案工作依法开展。
并列五项任务
-/
def check_ed81c7c294a7_3 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "加强本单位档案工作", "履行档案工作主体责任", ["提供档案保管场所", "合理安排档案工作经费", "保障档案工作依法开展"]⟩
theorem rule_ed81c7c294a7_3 (x : Record) :
    review check_ed81c7c294a7_3 x = .missing ↔ gap check_ed81c7c294a7_3 x :=
  missing_iff check_ed81c7c294a7_3 x
example : tests check_ed81c7c294a7_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十三条（节选）　机关、团体、企业事业单位和其他组织应当制定档案管理应急处置预案并纳入本单位总体应急预案，定期组织演练。
并列两项任务
-/
def check_ed81c7c294a7_53 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "制定档案管理应急处置预案并纳入本单位总体应急预案", "定期组织演练", []⟩
theorem rule_ed81c7c294a7_53 (x : Record) :
    review check_ed81c7c294a7_53 x = .missing ↔ gap check_ed81c7c294a7_53 x :=
  missing_iff check_ed81c7c294a7_53 x
example : tests check_ed81c7c294a7_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三条（节选）　县级以上人民政府应当加强对残疾人工作的领导，研究解决残疾人工作的重大问题；
并列两项任务
-/
def check_0c10d98d54c1_3 : Rule := ⟨"县级以上人民政府", "加强对残疾人工作的领导", "研究解决残疾人工作的重大问题", []⟩
theorem rule_0c10d98d54c1_3 (x : Record) :
    review check_0c10d98d54c1_3 x = .missing ↔ gap check_0c10d98d54c1_3 x :=
  missing_iff check_0c10d98d54c1_3 x
example : tests check_0c10d98d54c1_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第四十条（节选）　县级以上人民政府及有关部门应当鼓励民营经济组织融入高等学校、科研院所创新创业生态圈，支持民营经济组织的科技成果就地转移和转化；
并列两项任务
-/
def check_ed5cd00fb3b2_40 : Rule := ⟨"县级以上人民政府及有关部门", "鼓励民营经济组织融入高等学校、科研院所创新创业生态圈", "支持民营经济组织的科技成果就地转移和转化", []⟩
theorem rule_ed5cd00fb3b2_40 (x : Record) :
    review check_ed5cd00fb3b2_40 x = .missing ↔ gap check_ed5cd00fb3b2_40 x :=
  missing_iff check_ed5cd00fb3b2_40 x
example : tests check_ed5cd00fb3b2_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第七十一条（节选）　仲裁机构应当加强与工商业联合会和行业协会、商会协作，引导民营经济组织选择仲裁方式解决纠纷；
并列两项任务
-/
def check_ed5cd00fb3b2_71 : Rule := ⟨"仲裁机构", "加强与工商业联合会和行业协会、商会协作", "引导民营经济组织选择仲裁方式解决纠纷", []⟩
theorem rule_ed5cd00fb3b2_71 (x : Record) :
    review check_ed5cd00fb3b2_71 x = .missing ↔ gap check_ed5cd00fb3b2_71 x :=
  missing_iff check_ed5cd00fb3b2_71 x
example : tests check_ed5cd00fb3b2_71 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第七十二条（节选）　司法行政部门应当组织有关单位根据民营经济组织开办设立、投资融资、资本运作、知识产权、劳动人事、破产重整等方面需求，制定法律服务指引；
并列两项任务
-/
def check_ed5cd00fb3b2_72 : Rule := ⟨"司法行政部门", "组织有关单位根据民营经济组织开办设立、投资融资、资本运作、知识产权、劳动人事、破产重整等方面需求", "制定法律服务指引", []⟩
theorem rule_ed5cd00fb3b2_72 (x : Record) :
    review check_ed5cd00fb3b2_72 x = .missing ↔ gap check_ed5cd00fb3b2_72 x :=
  missing_iff check_ed5cd00fb3b2_72 x
example : tests check_ed5cd00fb3b2_72 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十条（节选）　开展漂流、湿地游等活动的经营单位应当设置相应的水上安全设施并配备专业搜救队伍和必要的安全设备，保障旅游者的人身安全。
并列两项任务
-/
def check_918676760e8d_30 : Rule := ⟨"开展漂流、湿地游等活动的经营单位", "设置相应的水上安全设施并配备专业搜救队伍和必要的安全设备", "保障旅游者的人身安全", []⟩
theorem rule_918676760e8d_30 (x : Record) :
    review check_918676760e8d_30 x = .missing ↔ gap check_918676760e8d_30 x :=
  missing_iff check_918676760e8d_30 x
example : tests check_918676760e8d_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第六条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全沟通协调机制，做好权利告知、申请转交、案件办理等方面的衔接工作，保障法律援助工作正常开展。
并列三项任务
-/
def check_f3f7af0b30d0_6 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "建立健全沟通协调机制", "做好权利告知、申请转交、案件办理等方面的衔接工作", ["保障法律援助工作正常开展"]⟩
theorem rule_f3f7af0b30d0_6 (x : Record) :
    review check_f3f7af0b30d0_6 x = .missing ↔ gap check_f3f7af0b30d0_6 x :=
  missing_iff check_f3f7af0b30d0_6 x
example : tests check_f3f7af0b30d0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第三十八条（节选）　法律援助志愿者招募单位应当组织开展业务、技能培训，提高法律援助志愿者服务能力，引导其落实法律援助服务标准。
并列三项任务
-/
def check_f3f7af0b30d0_38 : Rule := ⟨"法律援助志愿者招募单位", "组织开展业务、技能培训", "提高法律援助志愿者服务能力", ["引导其落实法律援助服务标准"]⟩
theorem rule_f3f7af0b30d0_38 (x : Record) :
    review check_f3f7af0b30d0_38 x = .missing ↔ gap check_f3f7af0b30d0_38 x :=
  missing_iff check_f3f7af0b30d0_38 x
example : tests check_f3f7af0b30d0_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十二条（节选）　电动车集中充电设施运营单位、共享电池运营单位应当落实消防安全措施，定期开展充电设施的消防安全专业性检查和维护保养。
并列两项任务
-/
def check_b3b514684164_22 : Rule := ⟨"电动车集中充电设施运营单位、共享电池运营单位", "落实消防安全措施", "定期开展充电设施的消防安全专业性检查和维护保养", []⟩
theorem rule_b3b514684164_22 (x : Record) :
    review check_b3b514684164_22 x = .missing ↔ gap check_b3b514684164_22 x :=
  missing_iff check_b3b514684164_22 x
example : tests check_b3b514684164_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十四条（节选）　施工单位应当明确施工现场消防安全责任，落实消防安全管理制度，设置符合规定的临时消防给水设施，配备必要的灭火器材，设置消防车通道并保持畅通，规范用火、用电、用油、用气、可燃及易燃易爆危险品管理。
并列六项任务
-/
def check_b3b514684164_24 : Rule := ⟨"施工单位", "明确施工现场消防安全责任", "落实消防安全管理制度", ["设置符合规定的临时消防给水设施", "配备必要的灭火器材", "设置消防车通道并保持畅通", "规范用火、用电、用油、用气、可燃及易燃易爆危险品管理"]⟩
theorem rule_b3b514684164_24 (x : Record) :
    review check_b3b514684164_24 x = .missing ↔ gap check_b3b514684164_24 x :=
  missing_iff check_b3b514684164_24 x
example : tests check_b3b514684164_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十二条（节选）　街道办事处、乡镇政府和有关单位应当设立爱国卫生检查员，协助爱国卫生监督员进行工作。
并列两项任务
-/
def check_7ef417de5629_22 : Rule := ⟨"街道办事处、乡镇政府和有关单位", "设立爱国卫生检查员", "协助爱国卫生监督员进行工作", []⟩
theorem rule_7ef417de5629_22 (x : Record) :
    review check_7ef417de5629_22 x = .missing ↔ gap check_7ef417de5629_22 x :=
  missing_iff check_7ef417de5629_22 x
example : tests check_7ef417de5629_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第三条（节选）　县级以上人民政府应当加强对电梯安全工作的领导，督促有关部门依法履行监督管理职责；
并列两项任务
-/
def check_d706d33accc0_3 : Rule := ⟨"县级以上人民政府", "加强对电梯安全工作的领导", "督促有关部门依法履行监督管理职责", []⟩
theorem rule_d706d33accc0_3 (x : Record) :
    review check_d706d33accc0_3 x = .missing ↔ gap check_d706d33accc0_3 x :=
  missing_iff check_d706d33accc0_3 x
example : tests check_d706d33accc0_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第五条（节选）　电梯生产、经营、使用、维护保养等单位应当建立、健全电梯安全责任制度，加强电梯安全管理。
并列两项任务
-/
def check_d706d33accc0_5 : Rule := ⟨"电梯生产、经营、使用、维护保养等单位", "建立、健全电梯安全责任制度", "加强电梯安全管理", []⟩
theorem rule_d706d33accc0_5 (x : Record) :
    review check_d706d33accc0_5 x = .missing ↔ gap check_d706d33accc0_5 x :=
  missing_iff check_d706d33accc0_5 x
example : tests check_d706d33accc0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第八条（节选）　行业协会、商会等社会组织应当加强知识产权自律管理，发挥其对成员的行为引导、规则约束、权益维护作用，加强行业数据统计，开展自主维权和互助维权，引导行业健康发展。
并列五项任务
-/
def check_7035628d2f11_8 : Rule := ⟨"行业协会、商会等社会组织", "加强知识产权自律管理", "发挥其对成员的行为引导、规则约束、权益维护作用", ["加强行业数据统计", "开展自主维权和互助维权", "引导行业健康发展"]⟩
theorem rule_7035628d2f11_8 (x : Record) :
    review check_7035628d2f11_8 x = .missing ↔ gap check_7035628d2f11_8 x :=
  missing_iff check_7035628d2f11_8 x
example : tests check_7035628d2f11_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第十九条（节选）　版权、科学技术、工业和信息化等有关部门应当采取措施，鼓励作品的创作和传播，支持计算机软件研发，推进相关版权成果转化和运用，推动文化创意产业、数字版权产业发展。
并列五项任务
-/
def check_7035628d2f11_19 : Rule := ⟨"版权、科学技术、工业和信息化等有关部门", "采取措施", "鼓励作品的创作和传播", ["支持计算机软件研发", "推进相关版权成果转化和运用", "推动文化创意产业、数字版权产业发展"]⟩
theorem rule_7035628d2f11_19 (x : Record) :
    review check_7035628d2f11_19 x = .missing ↔ gap check_7035628d2f11_19 x :=
  missing_iff check_7035628d2f11_19 x
example : tests check_7035628d2f11_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第十六条（节选）　司法行政机关应当加强人民调解，提高调处矛盾纠纷能力；
并列两项任务
-/
def check_ee201675896d_16 : Rule := ⟨"司法行政机关", "加强人民调解", "提高调处矛盾纠纷能力", []⟩
theorem rule_ee201675896d_16 (x : Record) :
    review check_ee201675896d_16 x = .missing ↔ gap check_ee201675896d_16 x :=
  missing_iff check_ee201675896d_16 x
example : tests check_ee201675896d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十一条（节选）　人力资源和社会保障部门应当加强人力资源市场建设和管理，组织指导有关机构加强职业培训，拓宽就业渠道；
并列三项任务
-/
def check_ee201675896d_21 : Rule := ⟨"人力资源和社会保障部门", "加强人力资源市场建设和管理", "组织指导有关机构加强职业培训", ["拓宽就业渠道"]⟩
theorem rule_ee201675896d_21 (x : Record) :
    review check_ee201675896d_21 x = .missing ↔ gap check_ee201675896d_21 x :=
  missing_iff check_ee201675896d_21 x
example : tests check_ee201675896d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第三十三条（节选）　群众团体、企业事业单位及其他组织应当加强法制宣传和思想品德教育工作，参与所在地区社会治安综合治理活动。
并列两项任务
-/
def check_ee201675896d_33 : Rule := ⟨"群众团体、企业事业单位及其他组织", "加强法制宣传和思想品德教育工作", "参与所在地区社会治安综合治理活动", []⟩
theorem rule_ee201675896d_33 (x : Record) :
    review check_ee201675896d_33 x = .missing ↔ gap check_ee201675896d_33 x :=
  missing_iff check_ee201675896d_33 x
example : tests check_ee201675896d_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十三条（节选）　各级人民政府、人民政府所属部门、人民法院、人民检察院应当建立社会矛盾纠纷化解责任制，明确承办工作机构和人员的纠纷化解责任。
并列两项任务
-/
def check_982cf178c284_43 : Rule := ⟨"各级人民政府、人民政府所属部门、人民法院、人民检察院", "建立社会矛盾纠纷化解责任制", "明确承办工作机构和人员的纠纷化解责任", []⟩
theorem rule_982cf178c284_43 (x : Record) :
    review check_982cf178c284_43 x = .missing ↔ gap check_982cf178c284_43 x :=
  missing_iff check_982cf178c284_43 x
example : tests check_982cf178c284_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十六条（节选）　有关国家机关、人民团体和其他社会组织应当加强对本系统、本单位调解人员的业务培训，提高其执业水平，推动调解人员队伍专业化建设。
并列三项任务
-/
def check_982cf178c284_46 : Rule := ⟨"有关国家机关、人民团体和其他社会组织", "加强对本系统、本单位调解人员的业务培训", "提高其执业水平", ["推动调解人员队伍专业化建设"]⟩
theorem rule_982cf178c284_46 (x : Record) :
    review check_982cf178c284_46 x = .missing ↔ gap check_982cf178c284_46 x :=
  missing_iff check_982cf178c284_46 x
example : tests check_982cf178c284_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第三十四条（节选）　企业应当建立职工继续教育制度，加强职工职业技能培训，提高职工技术创新能力。
并列三项任务
-/
def check_93e5f2919bfa_34 : Rule := ⟨"企业", "建立职工继续教育制度", "加强职工职业技能培训", ["提高职工技术创新能力"]⟩
theorem rule_93e5f2919bfa_34 (x : Record) :
    review check_93e5f2919bfa_34 x = .missing ↔ gap check_93e5f2919bfa_34 x :=
  missing_iff check_93e5f2919bfa_34 x
example : tests check_93e5f2919bfa_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第三十条（节选）　省、设区的市级人民政府应当推广应用信息化、智能化等先进粮食仓储管理技术，设置与地方政府粮食储备任务相匹配、符合国家仓储设施建设标准和绿色储粮技术要求的粮食仓储设施。
并列两项任务
-/
def check_7a7488f3677f_30 : Rule := ⟨"省、设区的市级人民政府", "推广应用信息化、智能化等先进粮食仓储管理技术", "设置与地方政府粮食储备任务相匹配、符合国家仓储设施建设标准和绿色储粮技术要求的粮食仓储设施", []⟩
theorem rule_7a7488f3677f_30 (x : Record) :
    review check_7a7488f3677f_30 x = .missing ↔ gap check_7a7488f3677f_30 x :=
  missing_iff check_7a7488f3677f_30 x
example : tests check_7a7488f3677f_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第三十三条（节选）　县级以上人民政府应当建立健全节约用水投入机制，完善政府、企业、社会多元化投融资渠道，引导、鼓励社会资金投入节水产业；
并列三项任务
-/
def check_98188cfec13d_33 : Rule := ⟨"县级以上人民政府", "建立健全节约用水投入机制", "完善政府、企业、社会多元化投融资渠道", ["引导、鼓励社会资金投入节水产业"]⟩
theorem rule_98188cfec13d_33 (x : Record) :
    review check_98188cfec13d_33 x = .missing ↔ gap check_98188cfec13d_33 x :=
  missing_iff check_98188cfec13d_33 x
example : tests check_98188cfec13d_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二十二条（节选）　重点用能单位应当建立健全节能管理制度，加强用能计量和检测，开展能源审计，实施节能奖惩措施。
并列四项任务
-/
def check_bfb2189f743e_22 : Rule := ⟨"重点用能单位", "建立健全节能管理制度", "加强用能计量和检测", ["开展能源审计", "实施节能奖惩措施"]⟩
theorem rule_bfb2189f743e_22 (x : Record) :
    review check_bfb2189f743e_22 x = .missing ↔ gap check_bfb2189f743e_22 x :=
  missing_iff check_bfb2189f743e_22 x
example : tests check_bfb2189f743e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第十二条（节选）　县级以上人民政府及有关部门、单位应当宣传调解工作，推广调解工作典型经验。
并列两项任务
-/
def check_018ffe94b876_12 : Rule := ⟨"县级以上人民政府及有关部门、单位", "宣传调解工作", "推广调解工作典型经验", []⟩
theorem rule_018ffe94b876_12 (x : Record) :
    review check_018ffe94b876_12 x = .missing ↔ gap check_018ffe94b876_12 x :=
  missing_iff check_018ffe94b876_12 x
example : tests check_018ffe94b876_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十八条（节选）　邮政企业、快递企业应当建立突发事件应急工作机制，依法制定突发事件应急预案。
并列两项任务
-/
def check_1189bf0ba1b8_38 : Rule := ⟨"邮政企业、快递企业", "建立突发事件应急工作机制", "依法制定突发事件应急预案", []⟩
theorem rule_1189bf0ba1b8_38 (x : Record) :
    review check_1189bf0ba1b8_38 x = .missing ↔ gap check_1189bf0ba1b8_38 x :=
  missing_iff check_1189bf0ba1b8_38 x
example : tests check_1189bf0ba1b8_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第二十九条（节选）　乡（镇）人民政府、街道办事处和村民委员会、居民委员会应当组织开展地震应急知识的宣传教育和必要的地震应急救援演练，提高公民在地震灾害中自救互救的能力。
并列两项任务
-/
def check_8120980145dc_29 : Rule := ⟨"乡（镇）人民政府、街道办事处和村民委员会、居民委员会", "组织开展地震应急知识的宣传教育和必要的地震应急救援演练", "提高公民在地震灾害中自救互救的能力", []⟩
theorem rule_8120980145dc_29 (x : Record) :
    review check_8120980145dc_29 x = .missing ↔ gap check_8120980145dc_29 x :=
  missing_iff check_8120980145dc_29 x
example : tests check_8120980145dc_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第十条（节选）　省人民政府发展和改革、交通运输等主管部门应当统筹革命老区重大交通基础设施布局，推进城乡交通一体化建设；
并列两项任务
-/
def check_1c689c164d0a_10 : Rule := ⟨"省人民政府发展和改革、交通运输等主管部门", "统筹革命老区重大交通基础设施布局", "推进城乡交通一体化建设", []⟩
theorem rule_1c689c164d0a_10 (x : Record) :
    review check_1c689c164d0a_10 x = .missing ↔ gap check_1c689c164d0a_10 x :=
  missing_iff check_1c689c164d0a_10 x
example : tests check_1c689c164d0a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第三十七条（节选）　县级以上人民政府应当制定完善革命老区人才引进、培养、使用和激励机制，鼓励和吸引各类人才向革命老区流动；
并列两项任务
-/
def check_1c689c164d0a_37 : Rule := ⟨"县级以上人民政府", "制定完善革命老区人才引进、培养、使用和激励机制", "鼓励和吸引各类人才向革命老区流动", []⟩
theorem rule_1c689c164d0a_37 (x : Record) :
    review check_1c689c164d0a_37 x = .missing ↔ gap check_1c689c164d0a_37 x :=
  missing_iff check_1c689c164d0a_37 x
example : tests check_1c689c164d0a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第十八条（节选）　省人民政府市场监督管理、农业农村、粮食和物资储备、工业和信息化、生态环境、林业和草原等有关部门应当支持、配合食品安全地方标准的制定、修订工作，提供相关监测、检测等数据资料和监督管理意见。
并列两项任务
-/
def check_0060519ef94d_18 : Rule := ⟨"省人民政府市场监督管理、农业农村、粮食和物资储备、工业和信息化、生态环境、林业和草原等有关部门", "支持、配合食品安全地方标准的制定、修订工作", "提供相关监测、检测等数据资料和监督管理意见", []⟩
theorem rule_0060519ef94d_18 (x : Record) :
    review check_0060519ef94d_18 x = .missing ↔ gap check_0060519ef94d_18 x :=
  missing_iff check_0060519ef94d_18 x
example : tests check_0060519ef94d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第九十一条（节选）　省、设区的市级人民政府市场监督管理、卫生健康、农业农村等部门应当加强对下级部门的业务培训和跟踪指导，帮助基层提高执法能力，做好行政许可和行政处罚等行政管理事项下放后的衔接工作。
并列三项任务
-/
def check_0060519ef94d_91 : Rule := ⟨"省、设区的市级人民政府市场监督管理、卫生健康、农业农村等部门", "加强对下级部门的业务培训和跟踪指导", "帮助基层提高执法能力", ["做好行政许可和行政处罚等行政管理事项下放后的衔接工作"]⟩
theorem rule_0060519ef94d_91 (x : Record) :
    review check_0060519ef94d_91 x = .missing ↔ gap check_0060519ef94d_91 x :=
  missing_iff check_0060519ef94d_91 x
example : tests check_0060519ef94d_91 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
