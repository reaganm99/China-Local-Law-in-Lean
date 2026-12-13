import Std

/- 《福州市人民防空警报设施管理办法》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286465a72356
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
-/

namespace LocalLaw.«福建省».«福州市».«福州市人民防空警报设施管理办法»

/- 原文
第一条　为加强人民防空警报设施管理，保障警报信号迅速、准确地传递、发放，根据《中华人民共和国人民防空法》、《福建省人民防空条例》等法律、法规，结合本市实际，制定本办法。
-/

/- 立法依据。办法以国家人民防空法和福建省人民防空条例等法律法规为依据。 -/
def rule1 (source : Nat) : Bool := source == 0 || source == 1

theorem civilDefenseLegislativeBasis : rule1 1 = true := by decide

example : rule1 1 = true := by decide
example : rule1 2 = false := by decide

/- 原文
第二条　本办法所称的人民防空警报设施包括固定和移动警报台（站）及其控制设备、供电设备、警报器等设施。
-/

/- 固定和移动警报台站的定义范围。固定或移动台站均纳入所称设施范围。 -/
def rule2 (fixed mobile : Bool) : Bool := fixed || mobile

theorem mobileStationInScope : rule2 false true = true := by decide

example : rule2 false true = true := by decide
example : rule2 false false = false := by decide

/- 原文
第六条　市、县（市、区）人民防空主管部门应当按照警报设施建设规划和技术规范确定警报设施设置点，建设警报设施。
人民防空主管部门建设警报设施，有关单位或者个人应当提供安装地点和条件，不得阻挠。
警报设施建设与维护经费列入同级人民政府财政预算。
-/

/- 财政预算。建设和维护经费应列入同级政府财政预算。 -/
def rule6 (construction maintenance sameLevel : Bool) : Bool := (construction || maintenance) && sameLevel

theorem maintenanceBudgetAtSameLevel : rule6 false true true = true := by decide

example : rule6 false true true = true := by decide
example : rule6 false true false = false := by decide

/- 原文
第十条　与警报设施使用相关的部门或者单位，按照下列规定保障警报设施使用：
（一）无线电管理机构对人民防空通信专用频率应当予以保障；
（二）供电企业应当保障警报设施电力供应，建设或者迁移警报设施时负责架设电力供应线路；
（三）通信管理部门应当保障警报设施所需的通信线路畅通；
（四）其他单位应当按照有关规定予以保障。
广播电视、报刊等新闻媒体主管部门在平时应当配合人民防空主管部门做好防空警报试鸣的宣传、公告工作，战时新闻媒体应当优先传递、发放防空警报信号信息。
-/

/- 平时试鸣宣传和公告职责。平时试鸣时新闻媒体主管部门有配合宣传和公告的职责。 -/
def rule10 (peacetime trial mediaAuthority : Bool) : Bool := peacetime && trial && mediaAuthority

theorem peacetimePublicAnnouncementSupport : rule10 true true true = true := by decide

example : rule10 true true true = true := by decide
example : rule10 true false true = false := by decide

/- 原文
第十一条　警报设施维护管理按照下列规定实行分工负责：
（一）人民防空主管部门负责警报设施的维护管理、检修和故障排除，应当建立健全警报设施维护管理档案，记载维护和检修情况，并负责警报设施所在单位有关人员的培训和技术指导；
（二）警报设施所在单位应当指定人员负责警报设施的保护，保障通道的畅通，发现警报设施发生故障、损坏丢失的，应当及时报告所在地人民防空主管部门。
-/

/- 维护档案职责。主管部门应建立维护管理档案并记载维护和检修。 -/
def rule11 (archive maintained repaired : Bool) : Bool := archive && maintained && repaired

theorem maintenanceAndRepairRecorded : rule11 true true true = true := by decide

example : rule11 true true true = true := by decide
example : rule11 true true false = false := by decide

/- 原文
第十二条　人民防空警报发放由市、县（市）人民防空主管部门按照以下规定组织实施：
（一）平时每年选择固定时间进行人民防空警报试鸣，经同级人民政府决定后实施，并在试鸣前五日发布公告；
（二）战时发放防空警报信号的，经福州市人民防空指挥机构决定后实施；
（三）发生重大自然灾害、突发事件需要发放警报信号的，由事件发生地市、县（市）人民政府决定后实施。
-/

/- 试鸣的行政决定与公告。试鸣须经同级政府决定，并于试鸣前五日发布公告。 -/
def rule12 (sameLevelDecision : Bool) (noticeDays : Nat) : Bool := sameLevelDecision && noticeDays == 5

theorem trialApprovedAndAnnounced : rule12 true 5 = true := by decide

example : rule12 true 5 = true := by decide
example : rule12 true 4 = false := by decide

/- 原文
第十三条　防空袭警报信号标准分为三类：
（一）预先警报，鸣36秒，停24秒，重复三遍为一个周期，时间为三分钟；
（二）空袭警报，鸣6秒，停6秒，重复十五遍为一个周期，时间为三分钟；
（三）解除警报，连续长鸣一声，时间为三分钟。
平时抢险救灾或者遇突发事件发放的警报信号标准由市人民政府确定后向社会公布。
-/

/- 平时应急信号标准公布程序。平时抢险救灾或者突发事件的信号标准由市政府确定后向社会公布。 -/
def rule13 (emergency cityDecision publication : Bool) : Bool := emergency && cityDecision && publication

theorem emergencyStandardPublicized : rule13 true true true = true := by decide

example : rule13 true true true = true := by decide
example : rule13 true false true = false := by decide

/- 原文
第十七条　本办法自 2006年1月1日起施行。
-/

/- 施行日。以年月日数字编码核对2006年1月1日的起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rule17 (date : Nat) : Bool := date ≥ 20060101

theorem effectiveFromJanuaryFirst2006 : rule17 20060101 = true := by decide

example : rule17 20060101 = true := by decide
example : rule17 20051231 = false := by decide

end LocalLaw.«福建省».«福州市».«福州市人民防空警报设施管理办法»
