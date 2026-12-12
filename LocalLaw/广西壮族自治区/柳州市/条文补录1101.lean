import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第八条（节选）　市、县（区）人民政府及有关部门应当加强文明停车宣传教育，倡导公交先行、合理用车、绿色出行理念。
并列两项任务
-/
def check_892e1d1ea7c3_8 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强文明停车宣传教育", "倡导公交先行、合理用车、绿色出行理念", []⟩
theorem rule_892e1d1ea7c3_8 (x : Record) :
    review check_892e1d1ea7c3_8 x = .missing ↔ gap check_892e1d1ea7c3_8 x :=
  missing_iff check_892e1d1ea7c3_8 x
example : tests check_892e1d1ea7c3_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第二十条（节选）　市、县（区）人民政府应当推动具备条件的国家机关、企业事业单位、社会团体将其机动车专用停车场向社会开放，实行错时共享停车。
并列两项任务
-/
def check_892e1d1ea7c3_20 : Rule := ⟨"市、县（区）人民政府", "推动具备条件的国家机关、企业事业单位、社会团体将其机动车专用停车场向社会开放", "实行错时共享停车", []⟩
theorem rule_892e1d1ea7c3_20 (x : Record) :
    review check_892e1d1ea7c3_20 x = .missing ↔ gap check_892e1d1ea7c3_20 x :=
  missing_iff check_892e1d1ea7c3_20 x
example : tests check_892e1d1ea7c3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十条（节选）　市、县（区）人民政府及其相关部门应当加强柳州螺蛳粉文化的宣传推广，建立柳州螺蛳粉宣传推介体系。
并列两项任务
-/
def check_5515cb2c5de3_10 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强柳州螺蛳粉文化的宣传推广", "建立柳州螺蛳粉宣传推介体系", []⟩
theorem rule_5515cb2c5de3_10 (x : Record) :
    review check_5515cb2c5de3_10 x = .missing ↔ gap check_5515cb2c5de3_10 x :=
  missing_iff check_5515cb2c5de3_10 x
example : tests check_5515cb2c5de3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十三条（节选）　市、县（区）人民政府应当建立和完善柳州螺蛳粉重大事件协调处置机制，组织协调各职能部门、企业对重大事件依法、及时进行处置。
并列两项任务
-/
def check_5515cb2c5de3_13 : Rule := ⟨"市、县（区）人民政府", "建立和完善柳州螺蛳粉重大事件协调处置机制", "组织协调各职能部门、企业对重大事件依法、及时进行处置", []⟩
theorem rule_5515cb2c5de3_13 (x : Record) :
    review check_5515cb2c5de3_13 x = .missing ↔ gap check_5515cb2c5de3_13 x :=
  missing_iff check_5515cb2c5de3_13 x
example : tests check_5515cb2c5de3_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十七条（节选）　市、县（区）人民政府及其相关部门应当加强对柳州螺蛳粉生产经营主体的指导和服务，支持柳州螺蛳粉生产经营主体进行技术改造、设备更新和工艺提升，推进机械化、标准化、清洁化、智能化生产。
并列三项任务
-/
def check_5515cb2c5de3_17 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强对柳州螺蛳粉生产经营主体的指导和服务", "支持柳州螺蛳粉生产经营主体进行技术改造、设备更新和工艺提升", ["推进机械化、标准化、清洁化、智能化生产"]⟩
theorem rule_5515cb2c5de3_17 (x : Record) :
    review check_5515cb2c5de3_17 x = .missing ↔ gap check_5515cb2c5de3_17 x :=
  missing_iff check_5515cb2c5de3_17 x
example : tests check_5515cb2c5de3_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十五条（节选）　市、县（区）人民政府及其相关部门应当加强食品安全风险监测，开展监督和检查，指导和督促柳州螺蛳粉生产经营主体落实食品安全主体责任和食品安全管理制度。
并列三项任务
-/
def check_5515cb2c5de3_25 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强食品安全风险监测", "开展监督和检查", ["指导和督促柳州螺蛳粉生产经营主体落实食品安全主体责任和食品安全管理制度"]⟩
theorem rule_5515cb2c5de3_25 (x : Record) :
    review check_5515cb2c5de3_25 x = .missing ↔ gap check_5515cb2c5de3_25 x :=
  missing_iff check_5515cb2c5de3_25 x
example : tests check_5515cb2c5de3_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十六条（节选）　市、县（区）人民政府及其相关部门应当加强柳州螺蛳粉全产业链检验检测，加强检验检测技术研究能力建设，提高检验检测服务水平。
并列三项任务
-/
def check_5515cb2c5de3_26 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强柳州螺蛳粉全产业链检验检测", "加强检验检测技术研究能力建设", ["提高检验检测服务水平"]⟩
theorem rule_5515cb2c5de3_26 (x : Record) :
    review check_5515cb2c5de3_26 x = .missing ↔ gap check_5515cb2c5de3_26 x :=
  missing_iff check_5515cb2c5de3_26 x
example : tests check_5515cb2c5de3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十八条（节选）　市、县（区）人民政府及其相关部门应当支持柳州螺蛳粉生产经营主体申请质量管理体系认证、食品安全体系认证以及无公害农产品、绿色食品、有机农产品等认证，提升柳州螺蛳粉质量安全管理水平。
并列两项任务
-/
def check_5515cb2c5de3_28 : Rule := ⟨"市、县（区）人民政府及其相关部门", "支持柳州螺蛳粉生产经营主体申请质量管理体系认证、食品安全体系认证以及无公害农产品、绿色食品、有机农产品等认证", "提升柳州螺蛳粉质量安全管理水平", []⟩
theorem rule_5515cb2c5de3_28 (x : Record) :
    review check_5515cb2c5de3_28 x = .missing ↔ gap check_5515cb2c5de3_28 x :=
  missing_iff check_5515cb2c5de3_28 x
example : tests check_5515cb2c5de3_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十条（节选）　市、县（区）人民政府及其相关部门应当加强柳州螺蛳粉产业人才的培养、引进和服务，组织开展技能培训。
并列两项任务
-/
def check_5515cb2c5de3_40 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强柳州螺蛳粉产业人才的培养、引进和服务", "组织开展技能培训", []⟩
theorem rule_5515cb2c5de3_40 (x : Record) :
    review check_5515cb2c5de3_40 x = .missing ↔ gap check_5515cb2c5de3_40 x :=
  missing_iff check_5515cb2c5de3_40 x
example : tests check_5515cb2c5de3_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十一条（节选）　市、县（区）人民政府及其相关部门应当支持柳州螺蛳粉产业科技创新和技术研发，加强产业关键核心技术攻关与资金投入，推进柳州螺蛳粉产业创新升级。
并列三项任务
-/
def check_5515cb2c5de3_41 : Rule := ⟨"市、县（区）人民政府及其相关部门", "支持柳州螺蛳粉产业科技创新和技术研发", "加强产业关键核心技术攻关与资金投入", ["推进柳州螺蛳粉产业创新升级"]⟩
theorem rule_5515cb2c5de3_41 (x : Record) :
    review check_5515cb2c5de3_41 x = .missing ↔ gap check_5515cb2c5de3_41 x :=
  missing_iff check_5515cb2c5de3_41 x
example : tests check_5515cb2c5de3_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十二条（节选）　市、县（区）人民政府及其相关部门应当加大对米粉、酸笋、豆角、螺蛳等初加工项目扶持，培育扶持原材料初加工农业产业化重点龙头企业。
并列两项任务
-/
def check_5515cb2c5de3_42 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加大对米粉、酸笋、豆角、螺蛳等初加工项目扶持", "培育扶持原材料初加工农业产业化重点龙头企业", []⟩
theorem rule_5515cb2c5de3_42 (x : Record) :
    review check_5515cb2c5de3_42 x = .missing ↔ gap check_5515cb2c5de3_42 x :=
  missing_iff check_5515cb2c5de3_42 x
example : tests check_5515cb2c5de3_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十七条（节选）　文化广电和旅游主管部门应当做好柳州螺蛳粉制作技艺的传承人申报工作，支持非物质文化遗产传承人对柳州螺蛳粉传统制作技艺采用整理、研究、学术交流、收徒、开办大师工作室等方式，开展柳州螺蛳粉文化传承传播活动。
并列三项任务
-/
def check_5515cb2c5de3_47 : Rule := ⟨"文化广电和旅游主管部门", "做好柳州螺蛳粉制作技艺的传承人申报工作", "支持非物质文化遗产传承人对柳州螺蛳粉传统制作技艺采用整理、研究、学术交流、收徒、开办大师工作室等方式", ["开展柳州螺蛳粉文化传承传播活动"]⟩
theorem rule_5515cb2c5de3_47 (x : Record) :
    review check_5515cb2c5de3_47 x = .missing ↔ gap check_5515cb2c5de3_47 x :=
  missing_iff check_5515cb2c5de3_47 x
example : tests check_5515cb2c5de3_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十八条（节选）　政府有关部门应当加强引导、监督和服务，维护旅游秩序，保障游客安全。
并列三项任务
-/
def check_ced97e37df00_48 : Rule := ⟨"政府有关部门", "加强引导、监督和服务", "维护旅游秩序", ["保障游客安全"]⟩
theorem rule_ced97e37df00_48 (x : Record) :
    review check_ced97e37df00_48 x = .missing ↔ gap check_ced97e37df00_48 x :=
  missing_iff check_ced97e37df00_48 x
example : tests check_ced97e37df00_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第三十一条（节选）　市人民政府教育、人力资源社会保障行政部门应当建立职业学校学生就业服务体系，完善学生就业促进政策。
并列两项任务
-/
def check_e7f245f3fbe7_31 : Rule := ⟨"市人民政府教育、人力资源社会保障行政部门", "建立职业学校学生就业服务体系", "完善学生就业促进政策", []⟩
theorem rule_e7f245f3fbe7_31 (x : Record) :
    review check_e7f245f3fbe7_31 x = .missing ↔ gap check_e7f245f3fbe7_31 x :=
  missing_iff check_e7f245f3fbe7_31 x
example : tests check_e7f245f3fbe7_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十七条（节选）　林业主管部门应当督促林区有关单位订立护林公约，划定护林责任区，配备护林员，建立莲花山森林防火监测点和森林有害生物防控监测点。
并列四项任务
-/
def check_eea38aadb2d2_17 : Rule := ⟨"林业主管部门", "督促林区有关单位订立护林公约", "划定护林责任区", ["配备护林员", "建立莲花山森林防火监测点和森林有害生物防控监测点"]⟩
theorem rule_eea38aadb2d2_17 (x : Record) :
    review check_eea38aadb2d2_17 x = .missing ↔ gap check_eea38aadb2d2_17 x :=
  missing_iff check_eea38aadb2d2_17 x
example : tests check_eea38aadb2d2_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
