import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十四条（节选）　热线工作机构应当建立派单异议审核机制，协调解决派单异议。
并列两项任务
-/
def check_7cec47f9997d_24 : Rule := ⟨"热线工作机构", "建立派单异议审核机制", "协调解决派单异议", []⟩
theorem rule_7cec47f9997d_24 (x : Record) :
    review check_7cec47f9997d_24 x = .missing ↔ gap check_7cec47f9997d_24 x :=
  missing_iff check_7cec47f9997d_24 x
example : tests check_7cec47f9997d_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十三条（节选）　市、县（区）人民政府应当统筹推进A级景区提质升级和旅游度假区建设，推动创建高等级景区、国家级和省级旅游度假区，引导旅游经营者创新开发引领市场需求的高品质旅游产品。
并列三项任务
-/
def check_6d8022041311_13 : Rule := ⟨"市、县（区）人民政府", "统筹推进A级景区提质升级和旅游度假区建设", "推动创建高等级景区、国家级和省级旅游度假区", ["引导旅游经营者创新开发引领市场需求的高品质旅游产品"]⟩
theorem rule_6d8022041311_13 (x : Record) :
    review check_6d8022041311_13 x = .missing ↔ gap check_6d8022041311_13 x :=
  missing_iff check_6d8022041311_13 x
example : tests check_6d8022041311_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十八条（节选）　发展改革、交通运输、海洋发展、文化和旅游、海事等部门应当支持开通海上旅游航线，推动海上旅游统一码头、统一航线、统一管理。
并列两项任务
-/
def check_6d8022041311_18 : Rule := ⟨"发展改革、交通运输、海洋发展、文化和旅游、海事等部门", "支持开通海上旅游航线", "推动海上旅游统一码头、统一航线、统一管理", []⟩
theorem rule_6d8022041311_18 (x : Record) :
    review check_6d8022041311_18 x = .missing ↔ gap check_6d8022041311_18 x :=
  missing_iff check_6d8022041311_18 x
example : tests check_6d8022041311_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十一条（节选）　市、县（区）人民政府应当优化乡村旅游环境，引导旅游经营者依托美丽乡村、景区化村庄、古村落、白鹭湾小镇等旅游资源，培育多样化的乡村旅游业态和产品，促进乡村旅游可持续发展。
并列四项任务
-/
def check_6d8022041311_21 : Rule := ⟨"市、县（区）人民政府", "优化乡村旅游环境", "引导旅游经营者依托美丽乡村、景区化村庄、古村落、白鹭湾小镇等旅游资源", ["培育多样化的乡村旅游业态和产品", "促进乡村旅游可持续发展"]⟩
theorem rule_6d8022041311_21 (x : Record) :
    review check_6d8022041311_21 x = .missing ↔ gap check_6d8022041311_21 x :=
  missing_iff check_6d8022041311_21 x
example : tests check_6d8022041311_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十二条（节选）　市、县（区）人民政府应当发挥日照绿茶产业资源优势，鼓励开发茶园观光、茶产品展示、采茶体验、制茶技艺等旅游项目，培育茶文化特色精品旅游线路；
并列三项任务
-/
def check_6d8022041311_22 : Rule := ⟨"市、县（区）人民政府", "发挥日照绿茶产业资源优势", "鼓励开发茶园观光、茶产品展示、采茶体验、制茶技艺等旅游项目", ["培育茶文化特色精品旅游线路"]⟩
theorem rule_6d8022041311_22 (x : Record) :
    review check_6d8022041311_22 x = .missing ↔ gap check_6d8022041311_22 x :=
  missing_iff check_6d8022041311_22 x
example : tests check_6d8022041311_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十六条（节选）　市、县（区）人民政府应当完善图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、城市书房、乡村书房等公共文化设施的旅游服务功能，提升旅游服务和承载能力。
并列两项任务
-/
def check_6d8022041311_26 : Rule := ⟨"市、县（区）人民政府", "完善图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、城市书房、乡村书房等公共文化设施的旅游服务功能", "提升旅游服务和承载能力", []⟩
theorem rule_6d8022041311_26 (x : Record) :
    review check_6d8022041311_26 x = .missing ↔ gap check_6d8022041311_26 x :=
  missing_iff check_6d8022041311_26 x
example : tests check_6d8022041311_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十七条（节选）　文化和旅游主管部门应当制定激励政策，吸引旅游者来本市开展各类主题研学旅行活动。
并列两项任务
-/
def check_6d8022041311_27 : Rule := ⟨"文化和旅游主管部门", "制定激励政策", "吸引旅游者来本市开展各类主题研学旅行活动", []⟩
theorem rule_6d8022041311_27 (x : Record) :
    review check_6d8022041311_27 x = .missing ↔ gap check_6d8022041311_27 x :=
  missing_iff check_6d8022041311_27 x
example : tests check_6d8022041311_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十二条（节选）　市、县（区）人民政府应当鼓励和支持旅游商品创意研发，引导樱桃、蓝莓、板栗、丹参等农产品和鱼类、贝类、虾类、蟹类等海产品向旅游商品转化，培育日照特色旅游商品品牌。
并列三项任务
-/
def check_6d8022041311_32 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持旅游商品创意研发", "引导樱桃、蓝莓、板栗、丹参等农产品和鱼类、贝类、虾类、蟹类等海产品向旅游商品转化", ["培育日照特色旅游商品品牌"]⟩
theorem rule_6d8022041311_32 (x : Record) :
    review check_6d8022041311_32 x = .missing ↔ gap check_6d8022041311_32 x :=
  missing_iff check_6d8022041311_32 x
example : tests check_6d8022041311_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十一条（节选）　市、县（区）人民政府应当发展旅游职业教育，开展旅游从业人员职业培训，引进和培育适应全域旅游发展要求的旅游策划、管理、营销等专业人才。
并列三项任务
-/
def check_6d8022041311_41 : Rule := ⟨"市、县（区）人民政府", "发展旅游职业教育", "开展旅游从业人员职业培训", ["引进和培育适应全域旅游发展要求的旅游策划、管理、营销等专业人才"]⟩
theorem rule_6d8022041311_41 (x : Record) :
    review check_6d8022041311_41 x = .missing ↔ gap check_6d8022041311_41 x :=
  missing_iff check_6d8022041311_41 x
example : tests check_6d8022041311_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十五条（节选）　市、县（区）人民政府应当建立旅游市场联合监督管理机制，完善信息共享、工作通报制度，开展旅游市场联合监督检查，规范旅游市场秩序。
并列四项任务
-/
def check_6d8022041311_45 : Rule := ⟨"市、县（区）人民政府", "建立旅游市场联合监督管理机制", "完善信息共享、工作通报制度", ["开展旅游市场联合监督检查", "规范旅游市场秩序"]⟩
theorem rule_6d8022041311_45 (x : Record) :
    review check_6d8022041311_45 x = .missing ↔ gap check_6d8022041311_45 x :=
  missing_iff check_6d8022041311_45 x
example : tests check_6d8022041311_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十七条（节选）　公安、交通运输、海洋发展、商务、文化和旅游、应急管理、市场监督管理、体育、海事、消防救援等部门、机构应当依法履行旅游安全监督管理职责，加强安全检查和应急保障，督促、指导旅游经营者加强对其从业人员的安全教育和培训。
并列三项任务
-/
def check_6d8022041311_47 : Rule := ⟨"公安、交通运输、海洋发展、商务、文化和旅游、应急管理、市场监督管理、体育、海事、消防救援等部门、机构", "依法履行旅游安全监督管理职责", "加强安全检查和应急保障", ["督促、指导旅游经营者加强对其从业人员的安全教育和培训"]⟩
theorem rule_6d8022041311_47 (x : Record) :
    review check_6d8022041311_47 x = .missing ↔ gap check_6d8022041311_47 x :=
  missing_iff check_6d8022041311_47 x
example : tests check_6d8022041311_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第七条（节选）　市、县（区）人民政府及其体育、教育、文化和旅游、卫生健康等部门应当加强全民健身的宣传教育，普及健身知识，倡导健康理念。
并列三项任务
-/
def check_786d8fad970a_7 : Rule := ⟨"市、县（区）人民政府及其体育、教育、文化和旅游、卫生健康等部门", "加强全民健身的宣传教育", "普及健身知识", ["倡导健康理念"]⟩
theorem rule_786d8fad970a_7 (x : Record) :
    review check_786d8fad970a_7 x = .missing ↔ gap check_786d8fad970a_7 x :=
  missing_iff check_786d8fad970a_7 x
example : tests check_786d8fad970a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立全民健身工作协调机制，研究决定全民健身工作的重大事项，协调解决工作中的重大问题；
并列三项任务
-/
def check_786d8fad970a_27 : Rule := ⟨"市、县（区）人民政府", "建立全民健身工作协调机制", "研究决定全民健身工作的重大事项", ["协调解决工作中的重大问题"]⟩
theorem rule_786d8fad970a_27 (x : Record) :
    review check_786d8fad970a_27 x = .missing ↔ gap check_786d8fad970a_27 x :=
  missing_iff check_786d8fad970a_27 x
example : tests check_786d8fad970a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十八条（节选）　市、县（区）人民政府体育主管部门、民政部门应当规范体育社会组织管理，支持体育社会组织举办体育赛事活动、开展技能培训、科学健身指导、志愿服务等，提升体育社会组织的公共服务能力。
并列三项任务
-/
def check_786d8fad970a_28 : Rule := ⟨"市、县（区）人民政府体育主管部门、民政部门", "规范体育社会组织管理", "支持体育社会组织举办体育赛事活动、开展技能培训、科学健身指导、志愿服务等", ["提升体育社会组织的公共服务能力"]⟩
theorem rule_786d8fad970a_28 (x : Record) :
    review check_786d8fad970a_28 x = .missing ↔ gap check_786d8fad970a_28 x :=
  missing_iff check_786d8fad970a_28 x
example : tests check_786d8fad970a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第三十一条（节选）　市、县（区）人民政府教育主管部门应当实施《国家学生体质健康标准》，建立学生体质健康数据监测制度，开展学生体质健康监测。
并列三项任务
-/
def check_786d8fad970a_31 : Rule := ⟨"市、县（区）人民政府教育主管部门", "实施《国家学生体质健康标准》", "建立学生体质健康数据监测制度", ["开展学生体质健康监测"]⟩
theorem rule_786d8fad970a_31 (x : Record) :
    review check_786d8fad970a_31 x = .missing ↔ gap check_786d8fad970a_31 x :=
  missing_iff check_786d8fad970a_31 x
example : tests check_786d8fad970a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第十四条（节选）　市、县（区）人民政府应当制定无障碍设施建设规划及改造计划，统筹推进居住区坡道、楼梯、电梯、公厕、座椅、扶手等与老年人日常生活密切相关的生活服务设施的建设改造。
并列两项任务
-/
def check_3d1a6aedcaf1_14 : Rule := ⟨"市、县（区）人民政府", "制定无障碍设施建设规划及改造计划", "统筹推进居住区坡道、楼梯、电梯、公厕、座椅、扶手等与老年人日常生活密切相关的生活服务设施的建设改造", []⟩
theorem rule_3d1a6aedcaf1_14 (x : Record) :
    review check_3d1a6aedcaf1_14 x = .missing ↔ gap check_3d1a6aedcaf1_14 x :=
  missing_iff check_3d1a6aedcaf1_14 x
example : tests check_3d1a6aedcaf1_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立养老服务考核评价体系，加强对本行政区域养老服务工作的管理和监督，建立多部门联合监管机制。
并列三项任务
-/
def check_3d1a6aedcaf1_35 : Rule := ⟨"市、县（区）人民政府", "建立养老服务考核评价体系", "加强对本行政区域养老服务工作的管理和监督", ["建立多部门联合监管机制"]⟩
theorem rule_3d1a6aedcaf1_35 (x : Record) :
    review check_3d1a6aedcaf1_35 x = .missing ↔ gap check_3d1a6aedcaf1_35 x :=
  missing_iff check_3d1a6aedcaf1_35 x
example : tests check_3d1a6aedcaf1_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第六条（节选）　市、县（区）人民政府应当建立大气污染防治沟通、协调、考核机制，统筹研究解决大气污染防治重大问题。
并列两项任务
-/
def check_0246cfbb068a_6 : Rule := ⟨"市、县（区）人民政府", "建立大气污染防治沟通、协调、考核机制", "统筹研究解决大气污染防治重大问题", []⟩
theorem rule_0246cfbb068a_6 (x : Record) :
    review check_0246cfbb068a_6 x = .missing ↔ gap check_0246cfbb068a_6 x :=
  missing_iff check_0246cfbb068a_6 x
example : tests check_0246cfbb068a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第八条（节选）　市、县（区）人民政府应当加强大气环境保护宣传工作，普及大气污染防治知识。
并列两项任务
-/
def check_0246cfbb068a_8 : Rule := ⟨"市、县（区）人民政府", "加强大气环境保护宣传工作", "普及大气污染防治知识", []⟩
theorem rule_0246cfbb068a_8 (x : Record) :
    review check_0246cfbb068a_8 x = .missing ↔ gap check_0246cfbb068a_8 x :=
  missing_iff check_0246cfbb068a_8 x
example : tests check_0246cfbb068a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十五条（节选）　学校、幼儿园等教育教学机构应当制定完善校园文明行为规范，开展文明行为、文明礼仪教育。
并列两项任务
-/
def check_bae0ef3174bd_15 : Rule := ⟨"学校、幼儿园等教育教学机构", "制定完善校园文明行为规范", "开展文明行为、文明礼仪教育", []⟩
theorem rule_bae0ef3174bd_15 (x : Record) :
    review check_bae0ef3174bd_15 x = .missing ↔ gap check_bae0ef3174bd_15 x :=
  missing_iff check_bae0ef3174bd_15 x
example : tests check_bae0ef3174bd_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第二十一条（节选）　市、县（区）人民政府及有关部门、精神文明建设工作机构应当建立健全文明行为表彰奖励制度，完善支持保障措施。
并列两项任务
-/
def check_bae0ef3174bd_21 : Rule := ⟨"市、县（区）人民政府及有关部门、精神文明建设工作机构", "建立健全文明行为表彰奖励制度", "完善支持保障措施", []⟩
theorem rule_bae0ef3174bd_21 (x : Record) :
    review check_bae0ef3174bd_21 x = .missing ↔ gap check_bae0ef3174bd_21 x :=
  missing_iff check_bae0ef3174bd_21 x
example : tests check_bae0ef3174bd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第三十六条（节选）　市、县（区）人民政府应当明确文物执法机构及其职能，配备相应的文物专业人员，依法查处文物违法行为。
并列三项任务
-/
def check_02008b6a3c1d_36 : Rule := ⟨"市、县（区）人民政府", "明确文物执法机构及其职能", "配备相应的文物专业人员", ["依法查处文物违法行为"]⟩
theorem rule_02008b6a3c1d_36 (x : Record) :
    review check_02008b6a3c1d_36 x = .missing ↔ gap check_02008b6a3c1d_36 x :=
  missing_iff check_02008b6a3c1d_36 x
example : tests check_02008b6a3c1d_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第十七条（节选）　市、县（区）人民政府农业农村主管部门应当加强对茶叶加工技术的指导和服务，支持茶叶生产经营者进行技术改造、设备更新和工艺提升，开展机械化、标准化、清洁化、智能化生产。
并列三项任务
-/
def check_c8919a5c769c_17 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "加强对茶叶加工技术的指导和服务", "支持茶叶生产经营者进行技术改造、设备更新和工艺提升", ["开展机械化、标准化、清洁化、智能化生产"]⟩
theorem rule_c8919a5c769c_17 (x : Record) :
    review check_c8919a5c769c_17 x = .missing ↔ gap check_c8919a5c769c_17 x :=
  missing_iff check_c8919a5c769c_17 x
example : tests check_c8919a5c769c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十五条（节选）　市、县（区）人民政府应当支持日照绿茶产业技术研发，鼓励茶叶生产经营者和高等院校、科研机构共同建立技术研究机构、公共科研平台、专家工作站等，促进日照绿茶产业关键技术、设备、产品的研发和科技成果转化。
并列三项任务
-/
def check_c8919a5c769c_35 : Rule := ⟨"市、县（区）人民政府", "支持日照绿茶产业技术研发", "鼓励茶叶生产经营者和高等院校、科研机构共同建立技术研究机构、公共科研平台、专家工作站等", ["促进日照绿茶产业关键技术、设备、产品的研发和科技成果转化"]⟩
theorem rule_c8919a5c769c_35 (x : Record) :
    review check_c8919a5c769c_35 x = .missing ↔ gap check_c8919a5c769c_35 x :=
  missing_iff check_c8919a5c769c_35 x
example : tests check_c8919a5c769c_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十六条（节选）　人力资源和社会保障、农业农村、供销合作社等部门、机构应当加强日照茶产业高技能人才队伍建设，引导组织制茶、评茶、茶艺等从业人员参加职业技能等级认定。
并列两项任务
-/
def check_c8919a5c769c_36 : Rule := ⟨"人力资源和社会保障、农业农村、供销合作社等部门、机构", "加强日照茶产业高技能人才队伍建设", "引导组织制茶、评茶、茶艺等从业人员参加职业技能等级认定", []⟩
theorem rule_c8919a5c769c_36 (x : Record) :
    review check_c8919a5c769c_36 x = .missing ↔ gap check_c8919a5c769c_36 x :=
  missing_iff check_c8919a5c769c_36 x
example : tests check_c8919a5c769c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十条（节选）　涉海相关行业协会应当强化行业自律和诚信建设，加强行业海上交通安全制度建设。
并列两项任务
-/
def check_7d936bc43c44_10 : Rule := ⟨"涉海相关行业协会", "强化行业自律和诚信建设", "加强行业海上交通安全制度建设", []⟩
theorem rule_7d936bc43c44_10 (x : Record) :
    review check_7d936bc43c44_10 x = .missing ↔ gap check_7d936bc43c44_10 x :=
  missing_iff check_7d936bc43c44_10 x
example : tests check_7d936bc43c44_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第四十二条（节选）　市、区人民政府应当建立海上污染应急处置、生态保护补偿机制，组织做好污染防治、环境和生态修复等工作。
并列两项任务
-/
def check_7d936bc43c44_42 : Rule := ⟨"市、区人民政府", "建立海上污染应急处置、生态保护补偿机制", "组织做好污染防治、环境和生态修复等工作", []⟩
theorem rule_7d936bc43c44_42 (x : Record) :
    review check_7d936bc43c44_42 x = .missing ↔ gap check_7d936bc43c44_42 x :=
  missing_iff check_7d936bc43c44_42 x
example : tests check_7d936bc43c44_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第八条（节选）　市、区人民政府及有关部门应当加强海岸带保护宣传教育工作，提高全社会海岸带保护意识。
并列两项任务
-/
def check_12cac828da32_8 : Rule := ⟨"市、区人民政府及有关部门", "加强海岸带保护宣传教育工作", "提高全社会海岸带保护意识", []⟩
theorem rule_12cac828da32_8 (x : Record) :
    review check_12cac828da32_8 x = .missing ↔ gap check_12cac828da32_8 x :=
  missing_iff check_12cac828da32_8 x
example : tests check_12cac828da32_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十三条（节选）　市、区人民政府应当加强海洋垃圾污染防治工作，建立海洋垃圾监测、收集、运输及处置机制，落实属地管理责任。
并列三项任务
-/
def check_12cac828da32_33 : Rule := ⟨"市、区人民政府", "加强海洋垃圾污染防治工作", "建立海洋垃圾监测、收集、运输及处置机制", ["落实属地管理责任"]⟩
theorem rule_12cac828da32_33 (x : Record) :
    review check_12cac828da32_33 x = .missing ↔ gap check_12cac828da32_33 x :=
  missing_iff check_12cac828da32_33 x
example : tests check_12cac828da32_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十七条（节选）　市、区人民政府应当制定海岸带生态修复计划，组织对海水入侵、海岸侵蚀等生态损坏、功能退化区域进行综合治理和生态修复。
并列两项任务
-/
def check_12cac828da32_37 : Rule := ⟨"市、区人民政府", "制定海岸带生态修复计划", "组织对海水入侵、海岸侵蚀等生态损坏、功能退化区域进行综合治理和生态修复", []⟩
theorem rule_12cac828da32_37 (x : Record) :
    review check_12cac828da32_37 x = .missing ↔ gap check_12cac828da32_37 x :=
  missing_iff check_12cac828da32_37 x
example : tests check_12cac828da32_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十八条（节选）　市、区人民政府应当建立台风、风暴潮、海浪、海啸、海冰等自然灾害预警预防体系，建设渔港、避风港等避灾避险设施。
并列两项任务
-/
def check_12cac828da32_38 : Rule := ⟨"市、区人民政府", "建立台风、风暴潮、海浪、海啸、海冰等自然灾害预警预防体系", "建设渔港、避风港等避灾避险设施", []⟩
theorem rule_12cac828da32_38 (x : Record) :
    review check_12cac828da32_38 x = .missing ↔ gap check_12cac828da32_38 x :=
  missing_iff check_12cac828da32_38 x
example : tests check_12cac828da32_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十九条（节选）　市、区人民政府应当加强赤潮、绿潮等生态灾害防治工作，建立监测、巡查、调查、处置机制，落实属地责任和临海、用海单位的处置措施，鼓励、支持开展科学研究和综合利用。
并列四项任务
-/
def check_12cac828da32_39 : Rule := ⟨"市、区人民政府", "加强赤潮、绿潮等生态灾害防治工作", "建立监测、巡查、调查、处置机制", ["落实属地责任和临海、用海单位的处置措施", "鼓励、支持开展科学研究和综合利用"]⟩
theorem rule_12cac828da32_39 (x : Record) :
    review check_12cac828da32_39 x = .missing ↔ gap check_12cac828da32_39 x :=
  missing_iff check_12cac828da32_39 x
example : tests check_12cac828da32_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十八条（节选）　海洋牧场经营人应当制定安全生产制度和应急预案，建立健全并落实全员安全生产责任制，定期组织开展安全生产教育培训和应急演练，履行法律、法规规定的安全生产义务。
并列四项任务
-/
def check_8be92b1744b7_18 : Rule := ⟨"海洋牧场经营人", "制定安全生产制度和应急预案", "建立健全并落实全员安全生产责任制", ["定期组织开展安全生产教育培训和应急演练", "履行法律、法规规定的安全生产义务"]⟩
theorem rule_8be92b1744b7_18 (x : Record) :
    review check_8be92b1744b7_18 x = .missing ↔ gap check_8be92b1744b7_18 x :=
  missing_iff check_8be92b1744b7_18 x
example : tests check_8be92b1744b7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第三十条（节选）　市、区人民政府应当建立海洋牧场管理联合执法机制，加强渔业、公安、自然资源和规划、生态环境、交通运输、文化和旅游、应急管理、体育、气象、海事、海警、消防救援等部门和单位的协作配合。
并列两项任务
-/
def check_8be92b1744b7_30 : Rule := ⟨"市、区人民政府", "建立海洋牧场管理联合执法机制", "加强渔业、公安、自然资源和规划、生态环境、交通运输、文化和旅游、应急管理、体育、气象、海事、海警、消防救援等部门和单位的协作配合", []⟩
theorem rule_8be92b1744b7_30 (x : Record) :
    review check_8be92b1744b7_30 x = .missing ↔ gap check_8be92b1744b7_30 x :=
  missing_iff check_8be92b1744b7_30 x
example : tests check_8be92b1744b7_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十九条（节选）　市、县（区）人民政府及其相关部门应当加强生活垃圾源头减量、全程分类管理、资源化利用的宣传教育，引导公众养成生活垃圾分类习惯。
并列两项任务
-/
def check_39147acbc030_29 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强生活垃圾源头减量、全程分类管理、资源化利用的宣传教育", "引导公众养成生活垃圾分类习惯", []⟩
theorem rule_39147acbc030_29 (x : Record) :
    review check_39147acbc030_29 x = .missing ↔ gap check_39147acbc030_29 x :=
  missing_iff check_39147acbc030_29 x
example : tests check_39147acbc030_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立和完善生活垃圾分类监督检查制度，加强对生活垃圾分类投放义务人、管理责任人和收集、运输、处理单位相关活动的监督检查。
并列两项任务
-/
def check_39147acbc030_35 : Rule := ⟨"市、县（区）人民政府", "建立和完善生活垃圾分类监督检查制度", "加强对生活垃圾分类投放义务人、管理责任人和收集、运输、处理单位相关活动的监督检查", []⟩
theorem rule_39147acbc030_35 (x : Record) :
    review check_39147acbc030_35 x = .missing ↔ gap check_39147acbc030_35 x :=
  missing_iff check_39147acbc030_35 x
example : tests check_39147acbc030_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十五条（节选）　海洋发展部门应当组织开展水动力监测预测、沙滩稳定性监测等沙滩资源调查、监测和评估，建立资源管理档案并定期更新。
并列两项任务
-/
def check_1fb9812f3fb9_15 : Rule := ⟨"海洋发展部门", "组织开展水动力监测预测、沙滩稳定性监测等沙滩资源调查、监测和评估", "建立资源管理档案并定期更新", []⟩
theorem rule_1fb9812f3fb9_15 (x : Record) :
    review check_1fb9812f3fb9_15 x = .missing ↔ gap check_1fb9812f3fb9_15 x :=
  missing_iff check_1fb9812f3fb9_15 x
example : tests check_1fb9812f3fb9_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三十四条（节选）　自然资源和规划、生态环境、海洋发展、城市管理、公安、水利等部门应当建立执法衔接配合机制，开展日常巡查、检查，依法查处未经批准擅自占用阳光海岸沿海防护林、沙滩、湿地、礁石、海域进行建设等破坏生态环境的违法行为。
并列三项任务
-/
def check_1fb9812f3fb9_34 : Rule := ⟨"自然资源和规划、生态环境、海洋发展、城市管理、公安、水利等部门", "建立执法衔接配合机制", "开展日常巡查、检查", ["依法查处未经批准擅自占用阳光海岸沿海防护林、沙滩、湿地、礁石、海域进行建设等破坏生态环境的违法行为"]⟩
theorem rule_1fb9812f3fb9_34 (x : Record) :
    review check_1fb9812f3fb9_34 x = .missing ↔ gap check_1fb9812f3fb9_34 x :=
  missing_iff check_1fb9812f3fb9_34 x
example : tests check_1fb9812f3fb9_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第四条（节选）　市、县（区）人民政府应当建立统一领导、属地管理、分级负责、协调联动的体制和机制，统筹饮用水水源地保护工作。
并列两项任务
-/
def check_bf14dc861168_4 : Rule := ⟨"市、县（区）人民政府", "建立统一领导、属地管理、分级负责、协调联动的体制和机制", "统筹饮用水水源地保护工作", []⟩
theorem rule_bf14dc861168_4 (x : Record) :
    review check_bf14dc861168_4 x = .missing ↔ gap check_bf14dc861168_4 x :=
  missing_iff check_bf14dc861168_4 x
example : tests check_bf14dc861168_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十一条（节选）　市、县（区）人民政府应当加强备用饮用水水源建设，保障应急饮用水供应。
并列两项任务
-/
def check_bf14dc861168_11 : Rule := ⟨"市、县（区）人民政府", "加强备用饮用水水源建设", "保障应急饮用水供应", []⟩
theorem rule_bf14dc861168_11 (x : Record) :
    review check_bf14dc861168_11 x = .missing ↔ gap check_bf14dc861168_11 x :=
  missing_iff check_bf14dc861168_11 x
example : tests check_bf14dc861168_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第三十条（节选）　市、县（区）人民政府应当组织编制和及时修订饮用水安全突发事件应急预案，做好应急物资技术储备，建立专业应急救援队伍，定期开展应急演练。
并列四项任务
-/
def check_bf14dc861168_30 : Rule := ⟨"市、县（区）人民政府", "组织编制和及时修订饮用水安全突发事件应急预案", "做好应急物资技术储备", ["建立专业应急救援队伍", "定期开展应急演练"]⟩
theorem rule_bf14dc861168_30 (x : Record) :
    review check_bf14dc861168_30 x = .missing ↔ gap check_bf14dc861168_30 x :=
  missing_iff check_bf14dc861168_30 x
example : tests check_bf14dc861168_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
