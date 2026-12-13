import Std

/- 《十堰市户外广告和招牌设置管理条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市户外广告和招牌设置管理条例»

/- 原文
第十九条　因国土空间规划调整、重大项目建设或者公共利益需要拆除设置期限未满的大型户外广告，给设置人造成直接经济损失的，依法给予补偿。
-/

/- 补偿触发条件。因列明事由拆除未到期大型户外广告且造成设置人直接经济损失的，依法补偿。 -/
def compensationTriggered
    (listedReason removed large unexpired directLoss : Bool) : Bool :=
  listedReason && removed && large && unexpired && directLoss

theorem directLossRequired (listedReason removed large unexpired : Bool) :
    compensationTriggered listedReason removed large unexpired false = false := by
  simp [compensationTriggered]

example : compensationTriggered true true true true true = true := by decide
example : compensationTriggered true true true false true = false := by decide

/- 原文
第二十七条　禁止在人口集中地区和其他依法需要特殊保护的区域内，从事露天喷漆、喷砂、制作玻璃钢以及其他散发有毒有害烟尘、恶臭气体的户外广告和招牌的作业。
-/

/- 区域与作业类型。在人口集中地区或其他依法需特殊保护区域，禁止从事条文明列或有相应排放的作业。 -/
def workProhibited (populated speciallyProtected listedWork : Bool) : Bool :=
  (populated || speciallyProtected) && listedWork

theorem populationAreaTriggersBan (speciallyProtected : Bool) :
    workProhibited true speciallyProtected true = true := by
  simp [workProhibited]

example : workProhibited false true true = true := by decide
example : workProhibited false false true = false := by decide

/- 原文
第三十七条　按照本条例第三十六条规定应当由设置人改正或者自行拆除而逾期未履行的，由作出行政决定的相关部门依法申请人民法院强制执行；其中，户外广告和招牌涉及违法建设或者不符合城市容貌标准、环境卫生标准的，可以由城市管理执法主管部门依法强制拆除。
-/

/- 法院强制执行申请。依第三十六条负有改正或自行拆除义务且逾期未履行的，由作出行政决定的部门依法申请法院强制执行。 -/
def courtApplicationTriggered (duty overdue performed : Bool) : Bool :=
  duty && overdue && !performed

theorem performancePrecludesApplication (duty overdue : Bool) :
    courtApplicationTriggered duty overdue true = false := by
  simp [courtApplicationTriggered]

example : courtApplicationTriggered true true false = true := by decide
example : courtApplicationTriggered true false false = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市户外广告和招牌设置管理条例»
