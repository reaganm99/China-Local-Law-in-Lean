import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强营商环境法律法规、政策措施和先进典型的宣传，鼓励引导社会力量共同参与优化营商环境建设。
并列两项任务
-/
def check_3c6a2eefc720_6 : Rule := ⟨"市、县（市、区）人民政府", "加强营商环境法律法规、政策措施和先进典型的宣传", "鼓励引导社会力量共同参与优化营商环境建设", []⟩
theorem rule_3c6a2eefc720_6 (x : Record) :
    review check_3c6a2eefc720_6 x = .missing ↔ gap check_3c6a2eefc720_6 x :=
  missing_iff check_3c6a2eefc720_6 x
example : tests check_3c6a2eefc720_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十六条（节选）　市、县（市、区）人民政府及有关部门应当加强产业链群的整体培育，支持产业链延链补链强链，提升产业链供应链现代化发展水平，鼓励产业做大做强。
并列四项任务
-/
def check_3c6a2eefc720_16 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强产业链群的整体培育", "支持产业链延链补链强链", ["提升产业链供应链现代化发展水平", "鼓励产业做大做强"]⟩
theorem rule_3c6a2eefc720_16 (x : Record) :
    review check_3c6a2eefc720_16 x = .missing ↔ gap check_3c6a2eefc720_16 x :=
  missing_iff check_3c6a2eefc720_16 x
example : tests check_3c6a2eefc720_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十七条（节选）　市、县（市、区）人民政府应当支持数字产业发展，加强新型基础设施建设，培育和发展数字经济的新产业、新业态、新模式，加快推进数字产业化。
并列四项任务
-/
def check_3c6a2eefc720_17 : Rule := ⟨"市、县（市、区）人民政府", "支持数字产业发展", "加强新型基础设施建设", ["培育和发展数字经济的新产业、新业态、新模式", "加快推进数字产业化"]⟩
theorem rule_3c6a2eefc720_17 (x : Record) :
    review check_3c6a2eefc720_17 x = .missing ↔ gap check_3c6a2eefc720_17 x :=
  missing_iff check_3c6a2eefc720_17 x
example : tests check_3c6a2eefc720_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十八条（节选）　市、县（市、区）人民政府及有关部门应当创新招商引资模式，实施专业化、生态化、精准化招商，推进产业链招商、基金群招商、商协会招商、应用场景招商。
并列三项任务
-/
def check_3c6a2eefc720_18 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "创新招商引资模式", "实施专业化、生态化、精准化招商", ["推进产业链招商、基金群招商、商协会招商、应用场景招商"]⟩
theorem rule_3c6a2eefc720_18 (x : Record) :
    review check_3c6a2eefc720_18 x = .missing ↔ gap check_3c6a2eefc720_18 x :=
  missing_iff check_3c6a2eefc720_18 x
example : tests check_3c6a2eefc720_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十九条（节选）　市、县（市、区）人民政府应当统筹职业教育资源配置，深化产教融合、校企合作，开展订单式培养、套餐制培训，提高劳动者素质和技术技能水平，保障人力资源的供给。
并列五项任务
-/
def check_3c6a2eefc720_19 : Rule := ⟨"市、县（市、区）人民政府", "统筹职业教育资源配置", "深化产教融合、校企合作", ["开展订单式培养、套餐制培训", "提高劳动者素质和技术技能水平", "保障人力资源的供给"]⟩
theorem rule_3c6a2eefc720_19 (x : Record) :
    review check_3c6a2eefc720_19 x = .missing ↔ gap check_3c6a2eefc720_19 x :=
  missing_iff check_3c6a2eefc720_19 x
example : tests check_3c6a2eefc720_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十条（节选）　市、县（市、区）人民政府及有关部门应当加快培育重点产业、重要领域和战略性新兴产业人才，推动人才工程项目与产业发展相衔接。
并列两项任务
-/
def check_3c6a2eefc720_20 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加快培育重点产业、重要领域和战略性新兴产业人才", "推动人才工程项目与产业发展相衔接", []⟩
theorem rule_3c6a2eefc720_20 (x : Record) :
    review check_3c6a2eefc720_20 x = .missing ↔ gap check_3c6a2eefc720_20 x :=
  missing_iff check_3c6a2eefc720_20 x
example : tests check_3c6a2eefc720_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立政务数据资源归集、共享、交换和应用机制，促进和规范公共数据的共享、开放和利用。
并列两项任务
-/
def check_3c6a2eefc720_26 : Rule := ⟨"市、县（市、区）人民政府", "建立政务数据资源归集、共享、交换和应用机制", "促进和规范公共数据的共享、开放和利用", []⟩
theorem rule_3c6a2eefc720_26 (x : Record) :
    review check_3c6a2eefc720_26 x = .missing ↔ gap check_3c6a2eefc720_26 x :=
  missing_iff check_3c6a2eefc720_26 x
example : tests check_3c6a2eefc720_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当采取多种形式，加强地下水节约、保护的宣传教育。
并列两项任务
-/
def check_399ec06182be_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "采取多种形式", "加强地下水节约、保护的宣传教育", []⟩
theorem rule_399ec06182be_6 (x : Record) :
    review check_399ec06182be_6 x = .missing ↔ gap check_399ec06182be_6 x :=
  missing_iff check_399ec06182be_6 x
example : tests check_399ec06182be_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当采取措施，加大节约用水方面的投入，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业，建设节水型社会。
并列五项任务
-/
def check_399ec06182be_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "采取措施", "加大节约用水方面的投入", ["推广节约用水新技术、新工艺", "发展节水型工业、农业和服务业", "建设节水型社会"]⟩
theorem rule_399ec06182be_18 (x : Record) :
    review check_399ec06182be_18 x = .missing ↔ gap check_399ec06182be_18 x :=
  missing_iff check_399ec06182be_18 x
example : tests check_399ec06182be_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十条（节选）　市、县（市、区）人民政府应当划定地下水饮用水水源保护区，制定地下水饮用水水源保护方案和突发事件应急预案，完善地下水饮用水水源地安全评估制度，强化地下水饮用水水源地应急管理，建立应急备用水源。
并列五项任务
-/
def check_399ec06182be_20 : Rule := ⟨"市、县（市、区）人民政府", "划定地下水饮用水水源保护区", "制定地下水饮用水水源保护方案和突发事件应急预案", ["完善地下水饮用水水源地安全评估制度", "强化地下水饮用水水源地应急管理", "建立应急备用水源"]⟩
theorem rule_399ec06182be_20 (x : Record) :
    review check_399ec06182be_20 x = .missing ↔ gap check_399ec06182be_20 x :=
  missing_iff check_399ec06182be_20 x
example : tests check_399ec06182be_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十五条（节选）　市、县（市、区）水行政主管部门应当加强取水井管理，建立取水井登记、建档和监督管理制度。
并列两项任务
-/
def check_399ec06182be_25 : Rule := ⟨"市、县（市、区）水行政主管部门", "加强取水井管理", "建立取水井登记、建档和监督管理制度", []⟩
theorem rule_399ec06182be_25 (x : Record) :
    review check_399ec06182be_25 x = .missing ↔ gap check_399ec06182be_25 x :=
  missing_iff check_399ec06182be_25 x
example : tests check_399ec06182be_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立完善联合执法工作机制，组织水行政、住房城乡建设、环境保护、城管执法等部门开展联合执法。
并列两项任务
-/
def check_399ec06182be_29 : Rule := ⟨"市、县（市、区）人民政府", "建立完善联合执法工作机制", "组织水行政、住房城乡建设、环境保护、城管执法等部门开展联合执法", []⟩
theorem rule_399ec06182be_29 (x : Record) :
    review check_399ec06182be_29 x = .missing ↔ gap check_399ec06182be_29 x :=
  missing_iff check_399ec06182be_29 x
example : tests check_399ec06182be_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第五条（节选）　市、县（市）人民政府应当整合公共设施信息和公共基础服务信息，建立综合性城市管理数据库和城市管理服务平台，推动城市管理智慧化。
并列三项任务
-/
def check_9747cfaed074_5 : Rule := ⟨"市、县（市）人民政府", "整合公共设施信息和公共基础服务信息", "建立综合性城市管理数据库和城市管理服务平台", ["推动城市管理智慧化"]⟩
theorem rule_9747cfaed074_5 (x : Record) :
    review check_9747cfaed074_5 x = .missing ↔ gap check_9747cfaed074_5 x :=
  missing_iff check_9747cfaed074_5 x
example : tests check_9747cfaed074_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第六条（节选）　市、县（市、区）人民政府应当鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品，发展智慧燃气。
并列三项任务
-/
def check_20b1da958355_6 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持燃气科学技术研究", "推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品", ["发展智慧燃气"]⟩
theorem rule_20b1da958355_6 (x : Record) :
    review check_20b1da958355_6 x = .missing ↔ gap check_20b1da958355_6 x :=
  missing_iff check_20b1da958355_6 x
example : tests check_20b1da958355_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立健全燃气应急储备制度，制定燃气应急储备方案，确定燃气储备的布局、总量、启用要求等。
并列三项任务
-/
def check_20b1da958355_11 : Rule := ⟨"市、县（市、区）人民政府", "建立健全燃气应急储备制度", "制定燃气应急储备方案", ["确定燃气储备的布局、总量、启用要求等"]⟩
theorem rule_20b1da958355_11 (x : Record) :
    review check_20b1da958355_11 x = .missing ↔ gap check_20b1da958355_11 x :=
  missing_iff check_20b1da958355_11 x
example : tests check_20b1da958355_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第三十一条（节选）　燃气经营企业应当制定本单位燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，并定期组织演练。
并列三项任务
-/
def check_20b1da958355_31 : Rule := ⟨"燃气经营企业", "制定本单位燃气安全事故应急预案", "配备应急人员和必要的应急装备、器材", ["并定期组织演练"]⟩
theorem rule_20b1da958355_31 (x : Record) :
    review check_20b1da958355_31 x = .missing ↔ gap check_20b1da958355_31 x :=
  missing_iff check_20b1da958355_31 x
example : tests check_20b1da958355_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第三条（节选）　村（居）民委员会应当确定消防安全管理人，开展防火巡查、消防宣传教育和初起火灾扑救等工作；
并列两项任务
-/
def check_d5d737dec897_3 : Rule := ⟨"村（居）民委员会", "确定消防安全管理人", "开展防火巡查、消防宣传教育和初起火灾扑救等工作", []⟩
theorem rule_d5d737dec897_3 (x : Record) :
    review check_d5d737dec897_3 x = .missing ↔ gap check_d5d737dec897_3 x :=
  missing_iff check_d5d737dec897_3 x
example : tests check_d5d737dec897_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第七条（节选）　市、县（市、区）人民政府应当推进智慧消防建设，鼓励、支持运用物联网、大数据、云计算等现代信息技术，提升火灾预防、火灾扑救和应急救援水平。
并列三项任务
-/
def check_d5d737dec897_7 : Rule := ⟨"市、县（市、区）人民政府", "推进智慧消防建设", "鼓励、支持运用物联网、大数据、云计算等现代信息技术", ["提升火灾预防、火灾扑救和应急救援水平"]⟩
theorem rule_d5d737dec897_7 (x : Record) :
    review check_d5d737dec897_7 x = .missing ↔ gap check_d5d737dec897_7 x :=
  missing_iff check_d5d737dec897_7 x
example : tests check_d5d737dec897_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文节选
第七条（节选）　市人民政府应当加强全市烟花爆竹和大盘香燃放管理工作，建立烟花爆竹和大盘香长效管理工作机制。
并列两项任务
-/
def check_deec2c884fd2_7 : Rule := ⟨"市人民政府", "加强全市烟花爆竹和大盘香燃放管理工作", "建立烟花爆竹和大盘香长效管理工作机制", []⟩
theorem rule_deec2c884fd2_7 (x : Record) :
    review check_deec2c884fd2_7 x = .missing ↔ gap check_deec2c884fd2_7 x :=
  missing_iff check_deec2c884fd2_7 x
example : tests check_deec2c884fd2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第三条（节选）　街道办事处、乡镇人民政府应当协助有关部门做好电梯安全监督管理工作，协调住宅小区电梯修理、改造、更新等事宜。
并列两项任务
-/
def check_c3bd49e4f748_3 : Rule := ⟨"街道办事处、乡镇人民政府", "协助有关部门做好电梯安全监督管理工作", "协调住宅小区电梯修理、改造、更新等事宜", []⟩
theorem rule_c3bd49e4f748_3 (x : Record) :
    review check_c3bd49e4f748_3 x = .missing ↔ gap check_c3bd49e4f748_3 x :=
  missing_iff check_c3bd49e4f748_3 x
example : tests check_c3bd49e4f748_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当组织编制饮用水安全突发事件应急预案，配备应急救援设施设备和物资，建立应急救援队伍。
并列三项任务
-/
def check_52420e97313a_28 : Rule := ⟨"市、县（市、区）人民政府", "组织编制饮用水安全突发事件应急预案", "配备应急救援设施设备和物资", ["建立应急救援队伍"]⟩
theorem rule_52420e97313a_28 (x : Record) :
    review check_52420e97313a_28 x = .missing ↔ gap check_52420e97313a_28 x :=
  missing_iff check_52420e97313a_28 x
example : tests check_52420e97313a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
