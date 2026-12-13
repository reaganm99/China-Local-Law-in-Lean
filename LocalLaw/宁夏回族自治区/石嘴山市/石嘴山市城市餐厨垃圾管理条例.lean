import Std

/- 《石嘴山市城市餐厨垃圾管理条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2018-09-18，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市城市餐厨垃圾管理条例»

/- 原文
第五条　市、县（区）城市管理主管部门应当接受受理单位和个人对违反本条例规定行为的投诉和举报，并为投诉人或举报人保密。
-/

/- 投诉举报受理。市、县（区）城市管理主管部门应受理违反条例行为的投诉举报并为投诉举报人保密。 -/
def art5Requirements (accepted : Bool) (identityProtected : Bool) : Bool :=
  accepted && identityProtected
theorem complaintHandlingIncludesConfidentiality (accepted : Bool) (identityProtected : Bool) (h : art5Requirements accepted identityProtected = true) :
    identityProtected = true := by
  cases identityProtected <;> simp_all [art5Requirements]
example : art5Requirements true true = true := by decide
example : art5Requirements true false = false := by decide

/- 原文
第十一条　餐厨垃圾处置单位应当遵守下列规定：
（一）按照国家相关规定和技术标准处置餐厨垃圾，对不能进行资源化利用的餐厨垃圾应当进行无害化处理；
（二）依照国家和自治区环境保护的有关规定，采取有效措施防止污染环境，并达到排放标准；
（三）适用微生物菌剂处理餐厨垃圾的，应当符合国家有关规定并采取相应的安全控制措施；
（四）实现资源化再利用生产的产品应当符合相关质量标准要求；
（五）按照要求进行环境影响检测，定期对餐厨垃圾处置设施的性能和环保指标进行检测、评价，并向县（区）城市管理主管部门及环境保护主管部门报告检测、评价结果；
（六）建立餐厨垃圾处置台账制度，定期向县（区）城市管理主管部门报送餐厨垃圾处置的来源、数量、去向资料；
（七）制定餐厨垃圾处置突发事件应急预案，并向所在县（区）城市管理主管部门报送备案；
（八）设施设备停产、检修需要中断作业的，应当提前十五日书面向所在县（区）城市管理主管部门报告；
（九）不得拒绝收运单位交付的餐厨垃圾；
（十）不得将收运的餐厨垃圾未经处理，直接填埋、或者提供养殖企业和个人；
（十一）按照规定设立安全机构，配备安全管理人员，执行安全管理制度；
（十二）法律、法规规定的其他行为。
-/

/- 处置作业中断报告（第八项）。因设施设备停产或检修需要中断作业，应提前至少十五日书面报告所在县（区）城市管理主管部门。 -/
def art11InterruptionReport (daysAhead : Nat) (written localDepartment : Bool) : Bool :=
  decide (15 ≤ daysAhead) && written && localDepartment
theorem fourteenDaysInsufficientForInterruption :
    art11InterruptionReport 14 true true = false := by decide
example : art11InterruptionReport 15 true true = true := by decide
example : art11InterruptionReport 15 false true = false := by decide

/- 原文
第二十五条　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定;构成犯罪的，依法追究刑事责任。
-/

/- 处罚规定衔接和刑事责任。对违反条例行为已有法定处罚规定的从其规定，构成犯罪则依法追究刑事责任。 -/
def art25Consequences (otherPenalty crime : Bool) : Bool × Bool :=
  (otherPenalty, crime)
theorem crimeTriggersCriminalLiability (otherPenalty : Bool) :
    (art25Consequences otherPenalty true).2 = true := rfl
example : art25Consequences true false = (true, false) := by decide
example : (art25Consequences false false).2 = false := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市城市餐厨垃圾管理条例»
