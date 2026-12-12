import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十条（节选）　有关主管部门应当征求国家公园管理机构意见，依法办理相关审批手续。
并列两项任务
-/
def check_498efbd5e64d_10 : Rule := ⟨"有关主管部门", "征求国家公园管理机构意见", "依法办理相关审批手续", []⟩
theorem rule_498efbd5e64d_10 (x : Record) :
    review check_498efbd5e64d_10 x = .missing ↔ gap check_498efbd5e64d_10 x :=
  missing_iff check_498efbd5e64d_10 x
example : tests check_498efbd5e64d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十六条（节选）　省人民政府及流域内市、县、自治县人民政府应当安排资金，加快万泉河干流、支流沿岸村庄、农（林）场的沼气池和改水改厕建设。
并列两项任务
-/
def check_d858a1088755_16 : Rule := ⟨"省人民政府及流域内市、县、自治县人民政府", "安排资金", "加快万泉河干流、支流沿岸村庄、农（林）场的沼气池和改水改厕建设", []⟩
theorem rule_d858a1088755_16 (x : Record) :
    review check_d858a1088755_16 x = .missing ↔ gap check_d858a1088755_16 x :=
  missing_iff check_d858a1088755_16 x
example : tests check_d858a1088755_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十九条（节选）　省人民政府和流域内市、县、自治县人民政府应当安排资金，扶持万泉河干流沿岸乡镇、村庄、农（林）场居民点实行垃圾收集、集中堆放和处理；
并列两项任务
-/
def check_d858a1088755_19 : Rule := ⟨"省人民政府和流域内市、县、自治县人民政府", "安排资金", "扶持万泉河干流沿岸乡镇、村庄、农（林）场居民点实行垃圾收集、集中堆放和处理", []⟩
theorem rule_d858a1088755_19 (x : Record) :
    review check_d858a1088755_19 x = .missing ↔ gap check_d858a1088755_19 x :=
  missing_iff check_d858a1088755_19 x
example : tests check_d858a1088755_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十四条（节选）　省人大常委会代表工作机构应当加强与承办单位和相关代表的联系，督促代表建议、批评和意见办理工作的落实；
并列两项任务
-/
def check_a51730f02f87_24 : Rule := ⟨"省人大常委会代表工作机构", "加强与承办单位和相关代表的联系", "督促代表建议、批评和意见办理工作的落实", []⟩
theorem rule_a51730f02f87_24 (x : Record) :
    review check_a51730f02f87_24 x = .missing ↔ gap check_a51730f02f87_24 x :=
  missing_iff check_a51730f02f87_24 x
example : tests check_a51730f02f87_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十二条（节选）　省人大常委会组成人员应当加强与省人大代表联系，听取代表的意见和建议，接受代表的监督和批评。
并列三项任务
-/
def check_fcd7e591397f_12 : Rule := ⟨"省人大常委会组成人员", "加强与省人大代表联系", "听取代表的意见和建议", ["接受代表的监督和批评"]⟩
theorem rule_fcd7e591397f_12 (x : Record) :
    review check_fcd7e591397f_12 x = .missing ↔ gap check_fcd7e591397f_12 x :=
  missing_iff check_fcd7e591397f_12 x
example : tests check_fcd7e591397f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第二条（节选）　市、县（区）、自治县人民政府应当建立乡镇农产品质量安全监督管理公共服务体系和网格化管理体系，配备农产品质量安全监督管理专（兼）职工作人员和必要的检验检测设备，加强对本行政区域内农产品质量安全的指导、监督。
并列三项任务
-/
def check_bd1d39290ad4_2 : Rule := ⟨"市、县（区）、自治县人民政府", "建立乡镇农产品质量安全监督管理公共服务体系和网格化管理体系", "配备农产品质量安全监督管理专（兼）职工作人员和必要的检验检测设备", ["加强对本行政区域内农产品质量安全的指导、监督"]⟩
theorem rule_bd1d39290ad4_2 (x : Record) :
    review check_bd1d39290ad4_2 x = .missing ↔ gap check_bd1d39290ad4_2 x :=
  missing_iff check_bd1d39290ad4_2 x
example : tests check_bd1d39290ad4_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第二十一条（节选）　劳动保障行政部门应当建立用人单位用工信息采集制度，建立劳动保障监察信息档案，建立健全全省统一的劳动保障监察管理系统，提升监管精准化、智能化水平。
并列四项任务
-/
def check_5222498be841_21 : Rule := ⟨"劳动保障行政部门", "建立用人单位用工信息采集制度", "建立劳动保障监察信息档案", ["建立健全全省统一的劳动保障监察管理系统", "提升监管精准化、智能化水平"]⟩
theorem rule_5222498be841_21 (x : Record) :
    review check_5222498be841_21 x = .missing ↔ gap check_5222498be841_21 x :=
  missing_iff check_5222498be841_21 x
example : tests check_5222498be841_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第十九条（节选）　国家安全机关应当加强国家安全教育，开展有关反间谍的普法教育、风险警示教育、防范常识教育，指导国家机关、人民团体、企业事业组织和其他社会组织开展反间谍安全防范宣传教育工作；
并列三项任务
-/
def check_6023e6f6b01e_19 : Rule := ⟨"国家安全机关", "加强国家安全教育", "开展有关反间谍的普法教育、风险警示教育、防范常识教育", ["指导国家机关、人民团体、企业事业组织和其他社会组织开展反间谍安全防范宣传教育工作"]⟩
theorem rule_6023e6f6b01e_19 (x : Record) :
    review check_6023e6f6b01e_19 x = .missing ↔ gap check_6023e6f6b01e_19 x :=
  missing_iff check_6023e6f6b01e_19 x
example : tests check_6023e6f6b01e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第五条（节选）　县级以上人大常委会应当加强规范性文件备案审查制度和能力建设，推动规范性文件备案审查工作科学化、规范化、信息化，推动健全备案审查统筹协调、衔接联动等工作机制。
并列三项任务
-/
def check_df5c3177541b_5 : Rule := ⟨"县级以上人大常委会", "加强规范性文件备案审查制度和能力建设", "推动规范性文件备案审查工作科学化、规范化、信息化", ["推动健全备案审查统筹协调、衔接联动等工作机制"]⟩
theorem rule_df5c3177541b_5 (x : Record) :
    review check_df5c3177541b_5 x = .missing ↔ gap check_df5c3177541b_5 x :=
  missing_iff check_df5c3177541b_5 x
example : tests check_df5c3177541b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第四十条（节选）　县级以上人大常委会应当加强规范性文件备案审查工作机构和队伍建设，完善工作机制，配备专业人员，加强人员培训，提高工作能力。
并列五项任务
-/
def check_df5c3177541b_40 : Rule := ⟨"县级以上人大常委会", "加强规范性文件备案审查工作机构和队伍建设", "完善工作机制", ["配备专业人员", "加强人员培训", "提高工作能力"]⟩
theorem rule_df5c3177541b_40 (x : Record) :
    review check_df5c3177541b_40 x = .missing ↔ gap check_df5c3177541b_40 x :=
  missing_iff check_df5c3177541b_40 x
example : tests check_df5c3177541b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十四条（节选）　市、县、自治县人民政府应当采取措施，鼓励单位和个人发展苗木、花卉等相关产业，建立专业的苗圃、花圃和草圃。
并列三项任务
-/
def check_aeadc4615c3a_24 : Rule := ⟨"市、县、自治县人民政府", "采取措施", "鼓励单位和个人发展苗木、花卉等相关产业", ["建立专业的苗圃、花圃和草圃"]⟩
theorem rule_aeadc4615c3a_24 (x : Record) :
    review check_aeadc4615c3a_24 x = .missing ↔ gap check_aeadc4615c3a_24 x :=
  missing_iff check_aeadc4615c3a_24 x
example : tests check_aeadc4615c3a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第三十二条（节选）　市、县、自治县人民政府园林绿化主管部门应当划定古树名木及古树后续资源的保护范围，明确管护责任，加强养护管理。
并列三项任务
-/
def check_aeadc4615c3a_32 : Rule := ⟨"市、县、自治县人民政府园林绿化主管部门", "划定古树名木及古树后续资源的保护范围", "明确管护责任", ["加强养护管理"]⟩
theorem rule_aeadc4615c3a_32 (x : Record) :
    review check_aeadc4615c3a_32 x = .missing ↔ gap check_aeadc4615c3a_32 x :=
  missing_iff check_aeadc4615c3a_32 x
example : tests check_aeadc4615c3a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第七条（节选）　人民法院应当发挥在多元化解纠纷工作中的司法引领、推动和保障作用，健全诉讼和非诉讼相衔接的化解纠纷机制，加强与行政机关、仲裁机构、公证机构和调解组织的协调配合，推动在程序安排、效力确认、法律指导等方面的有机衔接。
并列四项任务
-/
def check_efdd6ec6e3bf_7 : Rule := ⟨"人民法院", "发挥在多元化解纠纷工作中的司法引领、推动和保障作用", "健全诉讼和非诉讼相衔接的化解纠纷机制", ["加强与行政机关、仲裁机构、公证机构和调解组织的协调配合", "推动在程序安排、效力确认、法律指导等方面的有机衔接"]⟩
theorem rule_efdd6ec6e3bf_7 (x : Record) :
    review check_efdd6ec6e3bf_7 x = .missing ↔ gap check_efdd6ec6e3bf_7 x :=
  missing_iff check_efdd6ec6e3bf_7 x
example : tests check_efdd6ec6e3bf_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第八条（节选）　人民检察院应当依法履行法律监督职责，健全检察建议、检察宣告等制度，完善参与化解纠纷工作机制，引导当事人选择适宜的途径解决纠纷。
并列四项任务
-/
def check_efdd6ec6e3bf_8 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "健全检察建议、检察宣告等制度", ["完善参与化解纠纷工作机制", "引导当事人选择适宜的途径解决纠纷"]⟩
theorem rule_efdd6ec6e3bf_8 (x : Record) :
    review check_efdd6ec6e3bf_8 x = .missing ↔ gap check_efdd6ec6e3bf_8 x :=
  missing_iff check_efdd6ec6e3bf_8 x
example : tests check_efdd6ec6e3bf_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十四条（节选）　有关国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织应当建立健全调解组织名册和调解员名册管理制度，加强对调解组织和调解员的监督管理。
并列两项任务
-/
def check_efdd6ec6e3bf_44 : Rule := ⟨"有关国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "建立健全调解组织名册和调解员名册管理制度", "加强对调解组织和调解员的监督管理", []⟩
theorem rule_efdd6ec6e3bf_44 (x : Record) :
    review check_efdd6ec6e3bf_44 x = .missing ↔ gap check_efdd6ec6e3bf_44 x :=
  missing_iff check_efdd6ec6e3bf_44 x
example : tests check_efdd6ec6e3bf_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十五条（节选）　有关国家机关、人民团体、商会、行业协会和其他社会组织应当加强调解员队伍建设，组织调解员培训，提高其职业道德水平和业务能力，推动调解员专业化建设。
并列四项任务
-/
def check_efdd6ec6e3bf_45 : Rule := ⟨"有关国家机关、人民团体、商会、行业协会和其他社会组织", "加强调解员队伍建设", "组织调解员培训", ["提高其职业道德水平和业务能力", "推动调解员专业化建设"]⟩
theorem rule_efdd6ec6e3bf_45 (x : Record) :
    review check_efdd6ec6e3bf_45 x = .missing ↔ gap check_efdd6ec6e3bf_45 x :=
  missing_iff check_efdd6ec6e3bf_45 x
example : tests check_efdd6ec6e3bf_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十九条（节选）　市、县、自治县人民政府公安机关交通管理部门应当划定散装、流体物料的车辆运输路线，加强道路运输车辆扬尘污染防治的监督管理。
并列两项任务
-/
def check_2d7c3fc23df0_29 : Rule := ⟨"市、县、自治县人民政府公安机关交通管理部门", "划定散装、流体物料的车辆运输路线", "加强道路运输车辆扬尘污染防治的监督管理", []⟩
theorem rule_2d7c3fc23df0_29 (x : Record) :
    review check_2d7c3fc23df0_29 x = .missing ↔ gap check_2d7c3fc23df0_29 x :=
  missing_iff check_2d7c3fc23df0_29 x
example : tests check_2d7c3fc23df0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第九条（节选）　各级人民政府及其有关部门应当采取措施鼓励社会力量捐资助学，设立助学基金、奖学金；
并列两项任务
-/
def check_ca28d14acef3_9 : Rule := ⟨"各级人民政府及其有关部门", "采取措施鼓励社会力量捐资助学", "设立助学基金、奖学金", []⟩
theorem rule_ca28d14acef3_9 (x : Record) :
    review check_ca28d14acef3_9 x = .missing ↔ gap check_ca28d14acef3_9 x :=
  missing_iff check_ca28d14acef3_9 x
example : tests check_ca28d14acef3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第八条（节选）　宗教事务、自然资源和规划、生态环境、旅游文化等部门应当加强沟通协调，及时处理景区和宗教活动场所遇到的问题，维护景区秩序，保护正常的宗教活动。
并列四项任务
-/
def check_01f12d90b26e_8 : Rule := ⟨"宗教事务、自然资源和规划、生态环境、旅游文化等部门", "加强沟通协调", "及时处理景区和宗教活动场所遇到的问题", ["维护景区秩序", "保护正常的宗教活动"]⟩
theorem rule_01f12d90b26e_8 (x : Record) :
    review check_01f12d90b26e_8 x = .missing ↔ gap check_01f12d90b26e_8 x :=
  missing_iff check_01f12d90b26e_8 x
example : tests check_01f12d90b26e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十五条（节选）　县级以上人民政府农业、林业等行政主管部门和乡（镇）人民政府应当建立农村土地承包经营权流转信息库，及时公布农村土地承包经营权流转供求信息，并提供业务指导和服务。
并列三项任务
-/
def check_12f4262db827_35 : Rule := ⟨"县级以上人民政府农业、林业等行政主管部门和乡（镇）人民政府", "建立农村土地承包经营权流转信息库", "及时公布农村土地承包经营权流转供求信息", ["并提供业务指导和服务"]⟩
theorem rule_12f4262db827_35 (x : Record) :
    review check_12f4262db827_35 x = .missing ↔ gap check_12f4262db827_35 x :=
  missing_iff check_12f4262db827_35 x
example : tests check_12f4262db827_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第七条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全家庭暴力典型案例收集、整理和发布机制，开展以案释法和警示教育活动。
并列两项任务
-/
def check_e7f397a13336_7 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "建立健全家庭暴力典型案例收集、整理和发布机制", "开展以案释法和警示教育活动", []⟩
theorem rule_e7f397a13336_7 (x : Record) :
    review check_e7f397a13336_7 x = .missing ↔ gap check_e7f397a13336_7 x :=
  missing_iff check_e7f397a13336_7 x
example : tests check_e7f397a13336_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第十一条（节选）　劳动力输出地和输入地人民政府应当加强协作，开展有组织的就业、创业培训和劳务输出。
并列两项任务
-/
def check_b63f335a2243_11 : Rule := ⟨"劳动力输出地和输入地人民政府", "加强协作", "开展有组织的就业、创业培训和劳务输出", []⟩
theorem rule_b63f335a2243_11 (x : Record) :
    review check_b63f335a2243_11 x = .missing ↔ gap check_b63f335a2243_11 x :=
  missing_iff check_b63f335a2243_11 x
example : tests check_b63f335a2243_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第四条（节选）　各级人民政府及有关部门以及学校、其他教育机构和有关办学单位应当采取措施，改善教师的工作条件和生活条件，提高教师的社会地位，保障教师依法享有的权利。
并列四项任务
-/
def check_bc78baa2e6bb_4 : Rule := ⟨"各级人民政府及有关部门以及学校、其他教育机构和有关办学单位", "采取措施", "改善教师的工作条件和生活条件", ["提高教师的社会地位", "保障教师依法享有的权利"]⟩
theorem rule_bc78baa2e6bb_4 (x : Record) :
    review check_bc78baa2e6bb_4 x = .missing ↔ gap check_bc78baa2e6bb_4 x :=
  missing_iff check_bc78baa2e6bb_4 x
example : tests check_bc78baa2e6bb_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第四条（节选）　各级卫生健康主管部门、医疗保健机构应当加强母婴保健宣传教育，普及母婴保健科学知识。
并列两项任务
-/
def check_f3c812443516_4 : Rule := ⟨"各级卫生健康主管部门、医疗保健机构", "加强母婴保健宣传教育", "普及母婴保健科学知识", []⟩
theorem rule_f3c812443516_4 (x : Record) :
    review check_f3c812443516_4 x = .missing ↔ gap check_f3c812443516_4 x :=
  missing_iff check_f3c812443516_4 x
example : tests check_f3c812443516_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十条（节选）　审计机关应当加强对内部审计机构的监督指导和内部审计人员的业务培训，提高内部审计质量。
并列两项任务
-/
def check_c1ad6430e66b_10 : Rule := ⟨"审计机关", "加强对内部审计机构的监督指导和内部审计人员的业务培训", "提高内部审计质量", []⟩
theorem rule_c1ad6430e66b_10 (x : Record) :
    review check_c1ad6430e66b_10 x = .missing ↔ gap check_c1ad6430e66b_10 x :=
  missing_iff check_c1ad6430e66b_10 x
example : tests check_c1ad6430e66b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第十七条（节选）　各级人民政府应当加强散居少数民族流动人口信息资源整合，构建服务管理信息化平台，完善工作机制，推进城市民族工作制度化、规范化；
并列四项任务
-/
def check_3922394558f4_17 : Rule := ⟨"各级人民政府", "加强散居少数民族流动人口信息资源整合", "构建服务管理信息化平台", ["完善工作机制", "推进城市民族工作制度化、规范化"]⟩
theorem rule_3922394558f4_17 (x : Record) :
    review check_3922394558f4_17 x = .missing ↔ gap check_3922394558f4_17 x :=
  missing_iff check_3922394558f4_17 x
example : tests check_3922394558f4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二十四条（节选）　各级人民政府及有关部门应当加强农村环境整治和保护，完善村镇水、电、路、通信和垃圾、污水处理等设施，改善村镇人居环境；
并列三项任务
-/
def check_d75aef215379_24 : Rule := ⟨"各级人民政府及有关部门", "加强农村环境整治和保护", "完善村镇水、电、路、通信和垃圾、污水处理等设施", ["改善村镇人居环境"]⟩
theorem rule_d75aef215379_24 (x : Record) :
    review check_d75aef215379_24 x = .missing ↔ gap check_d75aef215379_24 x :=
  missing_iff check_d75aef215379_24 x
example : tests check_d75aef215379_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第三十九条（节选）　大型活动的主办、承办单位应当制定文明保障方案，加强对参加人员的文明宣传和教育。
并列两项任务
-/
def check_d75aef215379_39 : Rule := ⟨"大型活动的主办、承办单位", "制定文明保障方案", "加强对参加人员的文明宣传和教育", []⟩
theorem rule_d75aef215379_39 (x : Record) :
    review check_d75aef215379_39 x = .missing ↔ gap check_d75aef215379_39 x :=
  missing_iff check_d75aef215379_39 x
example : tests check_d75aef215379_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五条（节选）　市、县、自治县人民政府应当明确相应的机构，协助做好相关的无线电监督和管理工作。
并列两项任务
-/
def check_f42452526143_5 : Rule := ⟨"市、县、自治县人民政府", "明确相应的机构", "协助做好相关的无线电监督和管理工作", []⟩
theorem rule_f42452526143_5 (x : Record) :
    review check_f42452526143_5 x = .missing ↔ gap check_f42452526143_5 x :=
  missing_iff check_f42452526143_5 x
example : tests check_f42452526143_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第六条（节选）　省人民政府及其有关部门和市、县、自治县人民政府应当鼓励和支持无线电通信基站的共建共享，推广新技术、新业务的应用，提高无线电频谱资源和基站的利用率，促进资源共享和优化配置。
并列四项任务
-/
def check_f42452526143_6 : Rule := ⟨"省人民政府及其有关部门和市、县、自治县人民政府", "鼓励和支持无线电通信基站的共建共享", "推广新技术、新业务的应用", ["提高无线电频谱资源和基站的利用率", "促进资源共享和优化配置"]⟩
theorem rule_f42452526143_6 (x : Record) :
    review check_f42452526143_6 x = .missing ↔ gap check_f42452526143_6 x :=
  missing_iff check_f42452526143_6 x
example : tests check_f42452526143_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二十八条（节选）　学校应当制定具体办法，明确统一保管的场所、方式、责任人，提供必要保管装置。
并列三项任务
-/
def check_211c1696d7b9_28 : Rule := ⟨"学校", "制定具体办法", "明确统一保管的场所、方式、责任人", ["提供必要保管装置"]⟩
theorem rule_211c1696d7b9_28 (x : Record) :
    review check_211c1696d7b9_28 x = .missing ↔ gap check_211c1696d7b9_28 x :=
  missing_iff check_211c1696d7b9_28 x
example : tests check_211c1696d7b9_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第五条（节选）　市、县（区）、自治县人民政府及其城乡规划主管部门应当加强城乡规划编制工作，提高城镇控制性详细规划和乡、村庄规划的覆盖率，建立健全城乡规划行政许可的实施机制。
并列三项任务
-/
def check_6d3e15d1f6f2_5 : Rule := ⟨"市、县（区）、自治县人民政府及其城乡规划主管部门", "加强城乡规划编制工作", "提高城镇控制性详细规划和乡、村庄规划的覆盖率", ["建立健全城乡规划行政许可的实施机制"]⟩
theorem rule_6d3e15d1f6f2_5 (x : Record) :
    review check_6d3e15d1f6f2_5 x = .missing ↔ gap check_6d3e15d1f6f2_5 x :=
  missing_iff check_6d3e15d1f6f2_5 x
example : tests check_6d3e15d1f6f2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十七条（节选）　各级人民政府和森林防火指挥机构以及林业、旅游、农业、教育、民政、文化等相关行政主管部门应当组织开展经常性的森林防火宣传工作，普及森林防火法律、法规和森林防火安全知识，提高全社会的森林防火意识，引导群众文明祭祀。
并列四项任务
-/
def check_e9152350f818_37 : Rule := ⟨"各级人民政府和森林防火指挥机构以及林业、旅游、农业、教育、民政、文化等相关行政主管部门", "组织开展经常性的森林防火宣传工作", "普及森林防火法律、法规和森林防火安全知识", ["提高全社会的森林防火意识", "引导群众文明祭祀"]⟩
theorem rule_e9152350f818_37 (x : Record) :
    review check_e9152350f818_37 x = .missing ↔ gap check_e9152350f818_37 x :=
  missing_iff check_e9152350f818_37 x
example : tests check_e9152350f818_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第七条（节选）　公安边防机关应当加强三沙市所属岛礁及其海域的治安巡逻，维护边防治安秩序；
并列两项任务
-/
def check_6ac0902661c9_7 : Rule := ⟨"公安边防机关", "加强三沙市所属岛礁及其海域的治安巡逻", "维护边防治安秩序", []⟩
theorem rule_6ac0902661c9_7 (x : Record) :
    review check_6ac0902661c9_7 x = .missing ↔ gap check_6ac0902661c9_7 x :=
  missing_iff check_6ac0902661c9_7 x
example : tests check_6ac0902661c9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十八条（节选）　省人民政府和沿海市、县、自治县人民政府应当组织有关部门和单位建立沿海防护林的护林组织，督促沿海基层单位订立护林公约，组织群众护林。
并列三项任务
-/
def check_8e65e8c1b75f_18 : Rule := ⟨"省人民政府和沿海市、县、自治县人民政府", "组织有关部门和单位建立沿海防护林的护林组织", "督促沿海基层单位订立护林公约", ["组织群众护林"]⟩
theorem rule_8e65e8c1b75f_18 (x : Record) :
    review check_8e65e8c1b75f_18 x = .missing ↔ gap check_8e65e8c1b75f_18 x :=
  missing_iff check_8e65e8c1b75f_18 x
example : tests check_8e65e8c1b75f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十五条（节选）　文化、新闻出版、广播电影电视等部门应当加强法治文化建设，组织开展多种形式的法制文艺和法治文化宣传活动。
并列两项任务
-/
def check_5f1c1849c1ef_15 : Rule := ⟨"文化、新闻出版、广播电影电视等部门", "加强法治文化建设", "组织开展多种形式的法制文艺和法治文化宣传活动", []⟩
theorem rule_5f1c1849c1ef_15 (x : Record) :
    review check_5f1c1849c1ef_15 x = .missing ↔ gap check_5f1c1849c1ef_15 x :=
  missing_iff check_5f1c1849c1ef_15 x
example : tests check_5f1c1849c1ef_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第八条（节选）　海上搜救机构应当制定工作规程，完善内部工作机制，加强成员单位之间的协调配合，组织成员单位履行搜救职责。
并列四项任务
-/
def check_40a5c8f5e54a_8 : Rule := ⟨"海上搜救机构", "制定工作规程", "完善内部工作机制", ["加强成员单位之间的协调配合", "组织成员单位履行搜救职责"]⟩
theorem rule_40a5c8f5e54a_8 (x : Record) :
    review check_40a5c8f5e54a_8 x = .missing ↔ gap check_40a5c8f5e54a_8 x :=
  missing_iff check_40a5c8f5e54a_8 x
example : tests check_40a5c8f5e54a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十八条（节选）　省和沿海市、县、自治县人民政府应当加强海洋资源开发服务保障基地和海上救援基地建设，完善机场、码头、避风锚地等基础设施，提高海上搜救能力。
并列三项任务
-/
def check_40a5c8f5e54a_28 : Rule := ⟨"省和沿海市、县、自治县人民政府", "加强海洋资源开发服务保障基地和海上救援基地建设", "完善机场、码头、避风锚地等基础设施", ["提高海上搜救能力"]⟩
theorem rule_40a5c8f5e54a_28 (x : Record) :
    review check_40a5c8f5e54a_28 x = .missing ↔ gap check_40a5c8f5e54a_28 x :=
  missing_iff check_40a5c8f5e54a_28 x
example : tests check_40a5c8f5e54a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十九条（节选）　省和沿海市、县、自治县人民政府应当加强海上搜救队伍建设，鼓励和扶持有关单位建立各种形式的海上搜救队伍。
并列两项任务
-/
def check_40a5c8f5e54a_29 : Rule := ⟨"省和沿海市、县、自治县人民政府", "加强海上搜救队伍建设", "鼓励和扶持有关单位建立各种形式的海上搜救队伍", []⟩
theorem rule_40a5c8f5e54a_29 (x : Record) :
    review check_40a5c8f5e54a_29 x = .missing ↔ gap check_40a5c8f5e54a_29 x :=
  missing_iff check_40a5c8f5e54a_29 x
example : tests check_40a5c8f5e54a_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第六条（节选）　省和沿海市、县、自治县人民政府应当加强海洋环境保护法律、法规的宣传教育，支持海洋环境科学技术的研究开发和先进技术的推广应用，鼓励单位和个人投资海洋生态环境的保护、恢复、建设和治理。
并列三项任务
-/
def check_cf28889c0d39_6 : Rule := ⟨"省和沿海市、县、自治县人民政府", "加强海洋环境保护法律、法规的宣传教育", "支持海洋环境科学技术的研究开发和先进技术的推广应用", ["鼓励单位和个人投资海洋生态环境的保护、恢复、建设和治理"]⟩
theorem rule_cf28889c0d39_6 (x : Record) :
    review check_cf28889c0d39_6 x = .missing ↔ gap check_cf28889c0d39_6 x :=
  missing_iff check_cf28889c0d39_6 x
example : tests check_cf28889c0d39_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第五条（节选）　各级人民政府及县级以上林业、自然资源和规划、水务、住房和城乡建设、生态环境、农业农村等有关部门应当加强湿地保护宣传教育和培训，提高公众湿地保护意识。
并列两项任务
-/
def check_5ff4e28f3b90_5 : Rule := ⟨"各级人民政府及县级以上林业、自然资源和规划、水务、住房和城乡建设、生态环境、农业农村等有关部门", "加强湿地保护宣传教育和培训", "提高公众湿地保护意识", []⟩
theorem rule_5ff4e28f3b90_5 (x : Record) :
    review check_5ff4e28f3b90_5 x = .missing ↔ gap check_5ff4e28f3b90_5 x :=
  missing_iff check_5ff4e28f3b90_5 x
example : tests check_5ff4e28f3b90_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第四条（节选）　省和市、县、自治县人民政府应当加强对珊瑚礁、砗磲保护工作的领导和协调，采取有效措施解决珊瑚礁、砗磲保护中的重大问题，建立健全海洋、渔业、交通运输、工商、公安、海警、海关、海事、边防等部门的联合执法机制，查处和打击破坏珊瑚礁、砗磲的违法行为。
并列四项任务
-/
def check_d6b24cae87af_4 : Rule := ⟨"省和市、县、自治县人民政府", "加强对珊瑚礁、砗磲保护工作的领导和协调", "采取有效措施解决珊瑚礁、砗磲保护中的重大问题", ["建立健全海洋、渔业、交通运输、工商、公安、海警、海关、海事、边防等部门的联合执法机制", "查处和打击破坏珊瑚礁、砗磲的违法行为"]⟩
theorem rule_d6b24cae87af_4 (x : Record) :
    review check_d6b24cae87af_4 x = .missing ↔ gap check_d6b24cae87af_4 x :=
  missing_iff check_d6b24cae87af_4 x
example : tests check_d6b24cae87af_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第六条（节选）　省和市、县、自治县人民政府应当加强对珊瑚礁、砗磲保护的宣传教育和科学知识普及工作，引导社会组织和公民参与珊瑚礁、砗磲保护工作，建立珊瑚礁、砗磲保护志愿服务机制。
并列三项任务
-/
def check_d6b24cae87af_6 : Rule := ⟨"省和市、县、自治县人民政府", "加强对珊瑚礁、砗磲保护的宣传教育和科学知识普及工作", "引导社会组织和公民参与珊瑚礁、砗磲保护工作", ["建立珊瑚礁、砗磲保护志愿服务机制"]⟩
theorem rule_d6b24cae87af_6 (x : Record) :
    review check_d6b24cae87af_6 x = .missing ↔ gap check_d6b24cae87af_6 x :=
  missing_iff check_d6b24cae87af_6 x
example : tests check_d6b24cae87af_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第二十四条（节选）　省人民政府节能主管部门应当建立重点用能单位能耗在线监测系统，加强能耗运行监测。
并列两项任务
-/
def check_2eb23fab9946_24 : Rule := ⟨"省人民政府节能主管部门", "建立重点用能单位能耗在线监测系统", "加强能耗运行监测", []⟩
theorem rule_2eb23fab9946_24 (x : Record) :
    review check_2eb23fab9946_24 x = .missing ↔ gap check_2eb23fab9946_24 x :=
  missing_iff check_2eb23fab9946_24 x
example : tests check_2eb23fab9946_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第七条（节选）　铁路沿线各级人民政府和县级以上人民政府有关部门、铁路监督管理机构、铁路运输企业应当加强铁路安全宣传教育，普及铁路安全法律、法规等相关知识，提高公众、铁路从业人员的铁路安全意识，鼓励和引导公众参与铁路安全保护，防范危害铁路安全的行为。
并列五项任务
-/
def check_bdadb3aadfc6_7 : Rule := ⟨"铁路沿线各级人民政府和县级以上人民政府有关部门、铁路监督管理机构、铁路运输企业", "加强铁路安全宣传教育", "普及铁路安全法律、法规等相关知识", ["提高公众、铁路从业人员的铁路安全意识", "鼓励和引导公众参与铁路安全保护", "防范危害铁路安全的行为"]⟩
theorem rule_bdadb3aadfc6_7 (x : Record) :
    review check_bdadb3aadfc6_7 x = .missing ↔ gap check_bdadb3aadfc6_7 x :=
  missing_iff check_bdadb3aadfc6_7 x
example : tests check_bdadb3aadfc6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第九条（节选）　省和相关市、县、自治县人民政府及有关部门应当履行联合国教科文组织《保护非物质文化遗产公约》，采取扩大原材料种植生产基地和传承体验设施建设、扩大传承人群、扶持产业发展等措施，加强对黎族传统纺染织绣技艺的保护和传承。
并列三项任务
-/
def check_bd265aa28a01_9 : Rule := ⟨"省和相关市、县、自治县人民政府及有关部门", "履行联合国教科文组织《保护非物质文化遗产公约》", "采取扩大原材料种植生产基地和传承体验设施建设、扩大传承人群、扶持产业发展等措施", ["加强对黎族传统纺染织绣技艺的保护和传承"]⟩
theorem rule_bd265aa28a01_9 (x : Record) :
    review check_bd265aa28a01_9 x = .missing ↔ gap check_bd265aa28a01_9 x :=
  missing_iff check_bd265aa28a01_9 x
example : tests check_bd265aa28a01_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三十一条（节选）　江河流域市、县、自治县人民政府应当加强饮用水水源流域水质管理，建立饮用水水源保护的协调机制，保障出界断面水质符合本省水功能区水质标准。
并列三项任务
-/
def check_b5843ebd5bd0_31 : Rule := ⟨"江河流域市、县、自治县人民政府", "加强饮用水水源流域水质管理", "建立饮用水水源保护的协调机制", ["保障出界断面水质符合本省水功能区水质标准"]⟩
theorem rule_b5843ebd5bd0_31 (x : Record) :
    review check_b5843ebd5bd0_31 x = .missing ↔ gap check_b5843ebd5bd0_31 x :=
  missing_iff check_b5843ebd5bd0_31 x
example : tests check_b5843ebd5bd0_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
