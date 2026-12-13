import Std

/- 《阳泉市爱国卫生条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2019-04-08，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市爱国卫生条例»

/- 原文
第八条　市、县（区）爱卫会由同级人民政府有关部门、社会团体和相关单位组成，实行成员单位分工负责制，卫生健康、发展和改革、教育、公安、财政、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化和旅游、市场监督管理、体育行政主管部门和其他成员单位应当按照各自职责，共同做好爱国卫生工作。
-/

/- 爱卫会成员单位的行政分工。成员单位依各自职责共同做好爱国卫生工作。 -/
def memberDuty (member withinRemit : Bool) : Bool :=
  member && withinRemit

theorem memberDutyRequiresBoth (member withinRemit : Bool)
    (h : memberDuty member withinRemit = true) :
    member = true ∧ withinRemit = true := by
  cases member <;> cases withinRemit <;> simp_all [memberDuty]

example : memberDuty true true = true := by decide
example : memberDuty true false = false := by decide
example : memberDuty false true = false := by decide

/- 原文
第二十四条　禁止吸烟场所应当设置醒目的禁止吸烟标志，不得放置与吸烟有关的器具。
禁止吸烟标志的制作标准以及张贴规范，由市爱卫办统一规定。
-/

/- 禁烟场所管理与标志规范。禁烟场所应设置醒目标志且不得放置与吸烟有关的器具，制作标准及张贴规范由市爱卫办统一规定。 -/
def smokingSiteMeetsDuties (prohibited visibleSign utensilsPlaced : Bool) : Bool :=
  !prohibited || (visibleSign && !utensilsPlaced)

theorem smokingSiteRequiresSignAndNoUtensils (visibleSign utensilsPlaced : Bool)
    (h : smokingSiteMeetsDuties true visibleSign utensilsPlaced = true) :
    visibleSign = true ∧ utensilsPlaced = false := by
  cases visibleSign <;> cases utensilsPlaced <;> simp_all [smokingSiteMeetsDuties]

example : smokingSiteMeetsDuties true true false = true := by decide
example : smokingSiteMeetsDuties true false false = false := by decide
example : smokingSiteMeetsDuties true true true = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市爱国卫生条例»


/- 《阳泉市爱国卫生条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2019-04-08，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市爱国卫生条例».Extra16

/- 原文
第十六条　城市环境卫生治理应当达到以下标准：
1.  城市主次干道和街巷路面平整干净，照明完善，环境整洁；
2.  垃圾收集容器配置齐全，运输体系完善，收集运输设备设施密闭化，垃圾日产日清；
3.  公共厕所设置规范、布局合理、数量足够，保持清洁、卫生和设备设施完好；
4.  城市水面、绿地定时进行养护清洁，保持整洁美观；
5.  集贸市场卫生管理规范，环卫设施齐全，配备卫生管理和保洁人员，活禽经营有相对独立的区域；
6.  建筑工地符合国家卫生和环保标准，待建工地管理到位，围挡规范；
7.  居民区庭院、楼道保持干净卫生。
-/

/- 道路垃圾公厕及绿地的卫生治理标准。城市道路整洁平整、设施布局合理并保持卫生，垃圾日产日清及水绿定时养护 -/
def citySanitationSelectedStandards (urbanSanitation levelCleanStreets dailyWasteRemoval hygienicPublicToilets maintainedWaterAndGreenSpace : Bool) : Bool :=
  urbanSanitation && levelCleanStreets && dailyWasteRemoval && hygienicPublicToilets && maintainedWaterAndGreenSpace

theorem citySanitationSelectedStandardsBoundary :
    citySanitationSelectedStandards true true true true true = true ∧ citySanitationSelectedStandards true true true true false = false := by decide

example : citySanitationSelectedStandards true true true true true = true := by decide
example : citySanitationSelectedStandards true true true true false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市爱国卫生条例».Extra16
