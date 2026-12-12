import Std

/-
《昆明市学校食品安全管理条例》第二十九条首句中的留样时长（2025年10月31日市人大常委会通过，2025年11月26日省人大常委会批准）
https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270
建模范围　学校食堂、供餐单位每餐次按品种留样，须在专用冷藏设备中存放至少 48 小时。
只比较同一餐次两个品种的留样时长。假设分别存放在符合要求的设备中，时间连续且以整数秒准确计量。
未检查品种是否齐全、容器、留样量、检验需要等其他条件，也不判断何时应当处置留样。
-/

namespace LocalLaw.«昆明市».«学校留样»

/- 原文 · 第二十九条（全条）
第二十九条　学校食堂、供餐单位应当对每餐次食品成品进行留样，按照品种将留样食品分别盛放于清洗消毒后的专用密闭容器内，在专用冷藏设备中存放48小时以上。每个品种留样量应当满足检验检测需要，并符合国家要求。
-/
def keptLongEnough (start finish : Nat) : Prop :=
  start + 48 * 60 * 60 ≤ finish

theorem laterStartControls (a b finish : Nat) :
    (keptLongEnough a finish ∧ keptLongEnough b finish) ↔
      max a b + 172800 ≤ finish := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172800 ∧ ¬ keptLongEnough 1 172800 := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172801 ∧ keptLongEnough 1 172801 := by
  unfold keptLongEnough
  omega

end LocalLaw.«昆明市».«学校留样»

/-
《成都市供水管理条例》第三十三条第三款第二句（2025年4月29日市人大常委会通过，2025年5月28日省人大常委会批准）
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
建模范围　在本款临时停水情形下，连续停水超过 24 小时，供水单位应采取应急供水措施保障基本生活用水。
立法资料 https://www.scspc.gov.cn/chengdu/202506/156351.html
假设两次均属第三款的临时停水。a、b 分别为两次连续停水的准确秒数，之间已实际恢复供水。
是否属于两次独立停水应另行核实。本例不处理单纯降压、其他应急依据，以及及时抢修、通知、报告义务。
-/

namespace LocalLaw.«成都市».«临时停水»

/- 原文 · 第三十三条（全条）
第三十三条　供水单位不得擅自停止供水。
因工程施工、设备维修等原因确需暂停供水的，供水单位应当提前四十八小时报经属地县（市、区）供水主管部门批准，提前二十四小时通知用户和消防救援部门，并严格控制计划停水时长及影响范围。
因不可抗力、供水设施故障等原因临时停水或者降低水压的，供水单位应当及时组织抢修、通知用户、报告属地县（市、区）供水主管部门。连续停水超过二十四小时的，供水单位应当采取应急供水措施，保障基本生活用水。
供水单位在进行抢险、抢修作业时，应当采取有效的安全和卫生防护措施，对影响抢修作业的设施或者其他妨碍物，可以采取必要的应急处理措施；抢险、抢修作业完成后，应当及时恢复原状或者依法给予相应补偿，并补办相关手续。
-/
def needsEmergencySupply (seconds : Nat) : Prop :=
  24 * 60 * 60 < seconds

theorem cumulativeFalsePositive (a b : Nat) :
    (needsEmergencySupply (a + b) ∧
      ¬ (needsEmergencySupply a ∨ needsEmergencySupply b)) ↔
    (86400 < a + b ∧ a ≤ 86400 ∧ b ≤ 86400) := by
  unfold needsEmergencySupply
  omega

example : ¬ needsEmergencySupply 86400 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply 86401 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply (46800 + 43200) ∧
    ¬ (needsEmergencySupply 46800 ∨ needsEmergencySupply 43200) := by
  unfold needsEmergencySupply
  omega

end LocalLaw.«成都市».«临时停水»

/-!
《合肥市全民健身场地设施条例》 · 2024年8月28日通过，2024年9月29日安徽省人大常委会批准，2024年10月15日公布
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14

第13条　公共全民健身场地设施重建、改建应依国家规定办理报批手续，配置标准、建筑面积等不得降低。

模型适用于公共全民健身场地设施的重建、改建。报批手续和配置标准由外部核定，
建筑面积以同一单位输入。模型覆盖条文列明的报批、配置标准和建筑面积。
-/

namespace LocalLaw.«安徽省».«合肥市».«全民健身场地设施»

/- 原文 · 第十三条（全文）
第十三条　公共全民健身场地设施的重建、改建应当按照国家的规定办理报批手续，其配置标准、建筑面积等不得降低。
-/
def meetsNamedRequirements (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) : Prop :=
  approvalProper = true ∧ configurationMaintained = true ∧ beforeArea ≤ afterArea

theorem area_decrease_precludes_compliance (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) (h : afterArea < beforeArea) :
    ¬ meetsNamedRequirements beforeArea afterArea approvalProper configurationMaintained := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2 h

example : meetsNamedRequirements 100 100 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 99 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 false true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 true false := by unfold meetsNamedRequirements; decide

end LocalLaw.«安徽省».«合肥市».«全民健身场地设施»

/-!
《青岛市全民健身条例》 · 2023年8月25日青岛市人大常委会通过，9月27日山东省人大常委会批准，2024年1月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d

仅核验新建居民住宅区的面积条件。人口以人计，两类面积均以平方厘米计。
将“或者”理解为满足任一项即可。其余配建标准、规划和工程同步要求须另行核实。
-/

namespace LocalLaw.«山东省».«青岛市».«全民健身»

/- 原文 · 第十四条（全文）
第十四条　新建、改建、扩建居民住宅区，应当按照有关居住区规划设计标准和公共服务设施配套标准，配建体育场地设施。其中，新建居民住宅区应当按照室内人均建筑面积不低于0.1平方米或者室外人均用地不低于0.3平方米的标准配建体育场地设施。
住宅项目土地使用权出让时，配建体育场地设施的建设规模和用地指标应当纳入规划条件，设施的建设标准应当纳入建设条件。自然资源和规划、住房城乡建设部门应当按照各自职责，对房地产开发企业落实规划条件和建设条件情况进行监督管理。
居民住宅区配建的体育场地设施应当与居民住宅区主体工程同步设计、同步施工、同步投入使用，不得侵占、挪用或者擅自改变用途；未与居民住宅区主体工程同步设计、同步施工的，自然资源和规划部门不予核发建设工程竣工规划核实认可文件。
-/
def meets (residents indoor outdoor : Nat) : Prop :=
  0 < residents ∧
    (1000 * residents ≤ indoor ∨ 3000 * residents ≤ outdoor)

theorem outdoor_iff (residents indoor outdoor : Nat) (h : 0 < residents)
    (shortfall : indoor < 1000 * residents) :
    meets residents indoor outdoor ↔ 3000 * residents ≤ outdoor := by
  unfold meets
  omega

-- 100 人，室内 9 平方米，室外 29 平方米。两项都差 1 平方米。
example : ¬ meets 100 90000 290000 := by unfold meets; decide
example : meets 100 90000 300000 ∧ meets 100 100000 0 := by unfold meets; decide

end LocalLaw.«山东省».«青岛市».«全民健身»

/-
《广州早茶传承保护规定》第八条第二款（2026年1月21日市人大常委会通过，2026年3月26日省人大常委会批准）
https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html
建模范围　传统方式现场制作的早茶食品，从制成到提供食用通常不超过 24 小时。因传统技艺制作需要超时的，由市餐饮相关行业协会等明确。
假定食品属于以传统方式现场制作的早茶，起止时刻用同一时间轴的整数秒表示。
只检查一般时限。超时不自动认定违法，还须核对相关行业协会等明确的特殊情形。
此处不判断食品是否安全、明示义务是否履行或如何定价。
-/

namespace LocalLaw.«广州市».«广州早茶»

/- 原文 · 第八条（全条）
第八条　广州早茶经营者应当保障消费者的知情权和选择权，在菜单上或者以其他显著方式，向消费者明示早茶食品以传统方式现场制作或者非传统方式制作。销售以传统方式现场制作和非传统方式制作的同一种早茶食品，可以实行不同价格。
以传统方式现场制作的早茶食品，从食品制成到提供食用时间不超过二十四小时；因传统技艺制作需要超过二十四小时的，由市餐饮相关行业协会等予以明确。
广州早茶经营者应当通过设立透明式、开放式、视频监控式厨房或者参观通道等形式，向消费者展示广式点心等食品加工制作过程。
-/
def withinOrdinaryLimit (made served : Nat) : Prop :=
  made ≤ served ∧ served - made ≤ 24 * 60 * 60

theorem firstSecondOver (made served : Nat) (ordered : made ≤ served) :
    ¬ withinOrdinaryLimit made served ↔ made + 86401 ≤ served := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : withinOrdinaryLimit t (t + 86400) := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : ¬ withinOrdinaryLimit t (t + 86401) := by
  unfold withinOrdinaryLimit
  omega

example : ¬ withinOrdinaryLimit 100 99 := by unfold withinOrdinaryLimit; omega

end LocalLaw.«广州市».«广州早茶»

/-
《郑州市轨道交通条例》 · 2026年6月30日市人大常委会通过修改决定，8月1日省人大常委会批准，8月13日公布第三次修正文本
https://www.zzrd.gov.cn/law/show.aspx?nid=101
-/

namespace LocalLaw.«郑州市».«轨道投诉»

/- 原文 · 第三十五条
第三十五条　市交通运输行政主管部门和轨道交通经营单位应当建立投诉受理制度，公布投诉渠道，接受投诉，并应当自接受投诉之日起五个工作日内作出答复。
乘客对轨道交通经营单位答复有异议的，可以向市交通运输行政主管部门申诉，市交通运输行政主管部门应当自接受申诉之日起五个工作日内作出答复。
-/

/- 假定乘客已向经营单位投诉，对答复有异议，向主管部门申诉且已被接受。
first 和 second 分别从接受投诉、接受申诉之日起按工作日计数。没有把申诉前的等待计入，
合计十个工作日是本例的额外前提，不能当作统一办理期限。 -/
def bothTimely (first second : Nat) : Prop :=
  first ≤ 5 ∧ second ≤ 5

theorem tenDaysSplit (first second : Nat) (total : first + second = 10) :
    bothTimely first second ↔ first = 5 ∧ second = 5 := by
  unfold bothTimely
  omega

example : bothTimely 5 5 ∧ ¬ bothTimely 4 6 := by simp [bothTimely]

end LocalLaw.«郑州市».«轨道投诉»

/-!
《武汉市既有住宅加装电梯条例》 · 2025年8月27日武汉市人大常委会通过，9月25日湖北省人大常委会批准，2026年1月1日起施行
https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml

仅处理属于本条例范围的同一住宅单元。专有部分面积采用相同的精确单位。
总量、参与量和同意量按同一口径汇总，人数与面积的对应关系由调用方核实。
本模型不判断其他申报、审查和施工条件。
-/

namespace LocalLaw.«湖北省».«武汉市».«加装电梯»

/- 原文 · 第七条（全文）
第七条　加装电梯应当由所在单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
加装电梯需要占用业主专有部分的，还应当征得该专有部分的业主同意。
-/
structure Vote where
  total : Nat
  voting : Nat
  yes : Nat

def passes (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.voting ∧ v.voting ≤ v.total ∧
    2 * v.total ≤ 3 * v.voting ∧ 3 * v.voting ≤ 4 * v.yes

def meets (people area : Vote) (usesPrivate consent : Bool) : Prop :=
  passes people ∧ passes area ∧ (usesPrivate = true → consent = true)

theorem at_least_half (people area : Vote) (usesPrivate consent : Bool)
    (h : meets people area usesPrivate consent) :
    people.total ≤ 2 * people.yes ∧ area.total ≤ 2 * area.yes := by
  unfold meets passes at h
  omega

-- 6 户各 100 平方米。4 户参加、3 户同意，两个门槛都恰好达到。
example : meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ false false := by
  simp [meets, passes]
-- 同意户数和面积未变，若全员参加，同意比例变为一半。
example : ¬ meets ⟨6, 6, 3⟩ ⟨600, 600, 300⟩ false false := by
  simp [meets, passes]
-- 表决达标也不能替代被占用专有部分业主的同意。
example : ¬ meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ true false := by
  simp [meets, passes]

end LocalLaw.«湖北省».«武汉市».«加装电梯»

/-
《长沙市轨道交通条例》 · 2026年4月28日市人大常委会通过修改决定，5月29日省人大常委会批准，6月11日公布修正文本
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
-/

namespace LocalLaw.«长沙市».«轨道投诉»

/- 原文 · 第五十三条
第五十三条　轨道交通运营单位应当在轨道交通车站、列车内的明显位置公布市交通运输行政主管部门及本单位的投诉受理电话、通信地址和电子邮件信箱，方便乘客投诉和社会监督。
轨道交通运营单位对乘客投诉应当及时答复；需要调查的，轨道交通运营单位应当自受理投诉之日起十个工作日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门申诉。
市交通运输行政主管部门应当自受理乘客投诉或者申诉之日起十个工作日内作出答复。
轨道交通运营单位应当将乘客投诉及处理情况汇总，并定期向市交通运输行政主管部门报告。
-/

/- 假定投诉需要调查，且乘客对运营单位的答复有异议，申诉也已受理。
两个工作日数由各自受理起点算至各自答复之日，不含乘客考虑是否申诉的时间。
本模型只检验明确写出的天数，不把一般的“及时答复”统一换算为十个工作日。 -/
def complaintOnTime (workdays : Nat) : Prop := workdays ≤ 10
def appealOnTime (workdays : Nat) : Prop := workdays ≤ 10

theorem bothReplies (complaint appeal : Nat) :
    complaintOnTime complaint ∧ appealOnTime appeal ↔ max complaint appeal ≤ 10 := by
  unfold complaintOnTime appealOnTime
  omega

example : complaintOnTime 10 ∧ appealOnTime 10 := by
  simp [complaintOnTime, appealOnTime]
example : ¬ (complaintOnTime 9 ∧ appealOnTime 11) := by
  simp [complaintOnTime, appealOnTime]

end LocalLaw.«长沙市».«轨道投诉»

/-!
《兰州牛肉拉面产业促进条例》 · 2026年6月23日通过，2026年9月23日甘肃省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a

第23条第二款　兰州牛肉拉面生产经营者应依法检验自产产品。经检验不符合食品安全标准的产品不得销售，并应依法处置。

以本市行政区域内生产经营者自产的兰州牛肉拉面产品为对象。
检验结论和是否依法处置由外部核定。
-/

namespace LocalLaw.«甘肃省».«兰州市».«牛肉拉面»

/- 原文 · 第二十三条（全文）
第二十三条　市、县（区）人民政府市场监管部门应当对兰州牛肉拉面产品进行定期或者不定期的抽样检验，向社会公布检验结果。
兰州牛肉拉面生产经营者应当依法对其生产的兰州牛肉拉面产品开展食品检验，经检验不符合食品安全标准的，不得销售，并依法处置。
-/
inductive Inspection where
  | notInspected
  | meetsStandard
  | failsStandard

def meetsInspectionRule (result : Inspection) (sold lawfullyDisposed : Bool) : Prop :=
  match result with
  | .notInspected => False
  | .meetsStandard => True
  | .failsStandard => sold = false ∧ lawfullyDisposed = true

theorem failed_inspection_iff (sold lawfullyDisposed : Bool) :
    meetsInspectionRule .failsStandard sold lawfullyDisposed ↔
      sold = false ∧ lawfullyDisposed = true := by
  rfl

example : ¬ meetsInspectionRule .notInspected false false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .meetsStandard true false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .failsStandard false true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard true true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard false false := by
  unfold meetsInspectionRule
  decide

end LocalLaw.«甘肃省».«兰州市».«牛肉拉面»

/-!
《大连市供热用热条例》 · 2024年8月23日大连市人大常委会通过修改决定，9月24日辽宁省人大常委会批准，第三次修正
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8

仅比较无特殊合同约定的居民用户，假定处在供热用热期内。
输入为以十分之一摄氏度表示的某次室温读数。单次达标不能推导全天达标，未达标也不直接推导退费。
-/

namespace LocalLaw.«辽宁省».«大连市».«供热用热»

/- 原文 · 第二十三条（全文）
第二十三条　供热用热期自当年十一月五日至次年四月五日。遇到异常低温天气，市人民政府可以根据气象变化情况，决定提前供热或者延长供热时间，并给予供热单位相应补偿。
供热用热期全天室内温度，居民用户卧室、客厅不得低于十八摄氏度，其他有用热设施的房间不得低于十六摄氏度；非居民用户（不含工业建筑）不得低于十六摄氏度。
对供热用热期限、温度有特殊要求的，由供热用热双方在合同中约定。
-/
inductive Room where
  | bedroom | livingRoom | otherHeated

def minimum : Room → Int
  | .bedroom | .livingRoom => 180
  | .otherHeated => 160

def meets (room : Room) (tenths : Int) : Prop :=
  minimum room ≤ tenths

theorem other_only_iff (t : Int) :
    (meets .otherHeated t ∧ ¬ meets .bedroom t ∧ ¬ meets .livingRoom t) ↔
      160 ≤ t ∧ t < 180 := by
  simp [meets, minimum]

example : ¬ meets .otherHeated 159 ∧ meets .otherHeated 160 := by
  simp [meets, minimum]
example : ¬ meets .bedroom 179 ∧ meets .livingRoom 180 := by
  simp [meets, minimum]

end LocalLaw.«辽宁省».«大连市».«供热用热»

/-
《西安市公共汽车客运条例》 · 2024年8月14日市人大常委会通过修改决定，9月27日省人大常委会批准，10月30日公布第二次修正文本
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
-/

namespace LocalLaw.«西安市».«公交投诉»

/- 原文 · 第六十条
第六十条　交通运输主管部门和运营企业应当建立投诉受理制度，公布受理方式。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。
-/

/- 只考虑属于本单位职责且已受理的事项。起点是接到投诉或举报之日。
lag 和 afterAcceptance 分别为接到至受理、受理至告知所用的工作日，
由外部按同一日历和计日规则拆分，分界日不重复计入。未判断调查处理是否及时。 -/
def withinNoticeLimit (lag afterAcceptance : Nat) : Prop :=
  lag + afterAcceptance ≤ 10

theorem remainingWindow (lag afterAcceptance : Nat) (h : lag ≤ 10) :
    withinNoticeLimit lag afterAcceptance ↔ afterAcceptance ≤ 10 - lag := by
  unfold withinNoticeLimit
  omega

example : withinNoticeLimit 3 7 ∧ ¬ withinNoticeLimit 3 8 := by
  simp [withinNoticeLimit]

end LocalLaw.«西安市».«公交投诉»
