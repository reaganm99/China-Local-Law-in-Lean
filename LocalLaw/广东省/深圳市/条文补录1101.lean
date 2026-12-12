import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第八条（节选）　国家机关、社会团体、企事业单位和学校及其他组织应当鼓励义工服务活动，宣传义工精神，维护义工及义工服务组织的合法权益。
并列三项任务
-/
def check_859ead5dff3e_8 : Rule := ⟨"国家机关、社会团体、企事业单位和学校及其他组织", "鼓励义工服务活动", "宣传义工精神", ["维护义工及义工服务组织的合法权益"]⟩
theorem rule_859ead5dff3e_8 (x : Record) :
    review check_859ead5dff3e_8 x = .missing ↔ gap check_859ead5dff3e_8 x :=
  missing_iff check_859ead5dff3e_8 x
example : tests check_859ead5dff3e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十七条（节选）　机动车驾驶人应当做好车辆防盗的必要安全措施，妥善保管停放凭证。
并列两项任务
-/
def check_e77d893e5646_27 : Rule := ⟨"机动车驾驶人", "做好车辆防盗的必要安全措施", "妥善保管停放凭证", []⟩
theorem rule_e77d893e5646_27 (x : Record) :
    review check_e77d893e5646_27 x = .missing ↔ gap check_e77d893e5646_27 x :=
  missing_iff check_e77d893e5646_27 x
example : tests check_e77d893e5646_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五条（节选）　市政府和经营者应当建立特许经营公众参与机制，保障公众对特许经营情况进行有效监督。
并列两项任务
-/
def check_0549520b35d8_5 : Rule := ⟨"市政府和经营者", "建立特许经营公众参与机制", "保障公众对特许经营情况进行有效监督", []⟩
theorem rule_0549520b35d8_5 (x : Record) :
    review check_0549520b35d8_5 x = .missing ↔ gap check_0549520b35d8_5 x :=
  missing_iff check_0549520b35d8_5 x
example : tests check_0549520b35d8_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第十三条（节选）　学生的监护人应当依法履行监护职责，配合学校对学生进行安全教育、管理和保护工作。
并列两项任务
-/
def check_63f3a9233628_13 : Rule := ⟨"学生的监护人", "依法履行监护职责", "配合学校对学生进行安全教育、管理和保护工作", []⟩
theorem rule_63f3a9233628_13 (x : Record) :
    review check_63f3a9233628_13 x = .missing ↔ gap check_63f3a9233628_13 x :=
  missing_iff check_63f3a9233628_13 x
example : tests check_63f3a9233628_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第六条（节选）　市、区人民政府应当开展安全管理宣传教育，提高全民安全意识。
并列两项任务
-/
def check_622b7411ad0a_6 : Rule := ⟨"市、区人民政府", "开展安全管理宣传教育", "提高全民安全意识", []⟩
theorem rule_622b7411ad0a_6 (x : Record) :
    review check_622b7411ad0a_6 x = .missing ↔ gap check_622b7411ad0a_6 x :=
  missing_iff check_622b7411ad0a_6 x
example : tests check_622b7411ad0a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第四十六条（节选）　市、区人民政府应当组织有关部门制定居民疏散掩蔽方案，明确疏散掩蔽的人员、集结地点、行动路线和场所。
并列两项任务
-/
def check_e0607738a13c_46 : Rule := ⟨"市、区人民政府", "组织有关部门制定居民疏散掩蔽方案", "明确疏散掩蔽的人员、集结地点、行动路线和场所", []⟩
theorem rule_e0607738a13c_46 (x : Record) :
    review check_e0607738a13c_46 x = .missing ↔ gap check_e0607738a13c_46 x :=
  missing_iff check_e0607738a13c_46 x
example : tests check_e0607738a13c_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第十条（节选）　企业以及相关行业协会应当加强对建筑业从业人员的教育及培训，提高从业人员的资源节约和回收利用意识。
并列两项任务
-/
def check_520bbccb31f3_10 : Rule := ⟨"企业以及相关行业协会", "加强对建筑业从业人员的教育及培训", "提高从业人员的资源节约和回收利用意识", []⟩
theorem rule_520bbccb31f3_10 (x : Record) :
    review check_520bbccb31f3_10 x = .missing ↔ gap check_520bbccb31f3_10 x :=
  missing_iff check_520bbccb31f3_10 x
example : tests check_520bbccb31f3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二十九条（节选）　船舶、设施的所有人、经营人、管理人应当建立、健全相应的海上安全生产管理制度，落实安全生产责任制。
并列两项任务
-/
def check_160e86615b3c_29 : Rule := ⟨"船舶、设施的所有人、经营人、管理人", "建立、健全相应的海上安全生产管理制度", "落实安全生产责任制", []⟩
theorem rule_160e86615b3c_29 (x : Record) :
    review check_160e86615b3c_29 x = .missing ↔ gap check_160e86615b3c_29 x :=
  missing_iff check_160e86615b3c_29 x
example : tests check_160e86615b3c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四十九条（节选）　市、区文化广电旅游体育部门应当加强旅游景点、酒店和旅游活动中的生活垃圾分类宣传和督促，组织行业协会对导游进行生活垃圾分类知识培训，督促旅游企业将引导游客分类投放生活垃圾纳入导游带团考核内容。
并列三项任务
-/
def check_c9757f2a337c_49 : Rule := ⟨"市、区文化广电旅游体育部门", "加强旅游景点、酒店和旅游活动中的生活垃圾分类宣传和督促", "组织行业协会对导游进行生活垃圾分类知识培训", ["督促旅游企业将引导游客分类投放生活垃圾纳入导游带团考核内容"]⟩
theorem rule_c9757f2a337c_49 (x : Record) :
    review check_c9757f2a337c_49 x = .missing ↔ gap check_c9757f2a337c_49 x :=
  missing_iff check_c9757f2a337c_49 x
example : tests check_c9757f2a337c_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十条（节选）　再生资源、物业管理、环境卫生、环境保护、电商、快递、酒店、餐饮、旅游、家政服务等行业协会应当制定行业自律规范，开展本行业生活垃圾分类培训、指导和评价工作，引导、督促会员单位做好生活垃圾分类工作。
并列三项任务
-/
def check_c9757f2a337c_50 : Rule := ⟨"再生资源、物业管理、环境卫生、环境保护、电商、快递、酒店、餐饮、旅游、家政服务等行业协会", "制定行业自律规范", "开展本行业生活垃圾分类培训、指导和评价工作", ["引导、督促会员单位做好生活垃圾分类工作"]⟩
theorem rule_c9757f2a337c_50 (x : Record) :
    review check_c9757f2a337c_50 x = .missing ↔ gap check_c9757f2a337c_50 x :=
  missing_iff check_c9757f2a337c_50 x
example : tests check_c9757f2a337c_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第七条（节选）　市水务主管部门应当制定节约用水的公益宣传计划，定期开展节约用水的公益宣传活动。
并列两项任务
-/
def check_cbe905faf8ac_7 : Rule := ⟨"市水务主管部门", "制定节约用水的公益宣传计划", "定期开展节约用水的公益宣传活动", []⟩
theorem rule_cbe905faf8ac_7 (x : Record) :
    review check_cbe905faf8ac_7 x = .missing ↔ gap check_cbe905faf8ac_7 x :=
  missing_iff check_cbe905faf8ac_7 x
example : tests check_cbe905faf8ac_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第十七条（节选）　市人民政府有关部门、宝安区和光明区人民政府及其有关部门应当加强与东莞市人民政府有关部门、相关镇人民政府的行政执法协作，定期开展针对危害河道安全、污染生态环境等违法行为的专项联合执法行动，加强案件协助调查、管辖移送、结果通报等方面的合作。
并列三项任务
-/
def check_2a2904070819_17 : Rule := ⟨"市人民政府有关部门、宝安区和光明区人民政府及其有关部门", "加强与东莞市人民政府有关部门、相关镇人民政府的行政执法协作", "定期开展针对危害河道安全、污染生态环境等违法行为的专项联合执法行动", ["加强案件协助调查、管辖移送、结果通报等方面的合作"]⟩
theorem rule_2a2904070819_17 (x : Record) :
    review check_2a2904070819_17 x = .missing ↔ gap check_2a2904070819_17 x :=
  missing_iff check_2a2904070819_17 x
example : tests check_2a2904070819_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第二十一条（节选）　市市场监管部门应当制定并组织实施农产品质量安全监测方案，定期公布监测结果。
并列两项任务
-/
def check_cff8faa8eba1_21 : Rule := ⟨"市市场监管部门", "制定并组织实施农产品质量安全监测方案", "定期公布监测结果", []⟩
theorem rule_cff8faa8eba1_21 (x : Record) :
    review check_cff8faa8eba1_21 x = .missing ↔ gap check_cff8faa8eba1_21 x :=
  missing_iff check_cff8faa8eba1_21 x
example : tests check_cff8faa8eba1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
