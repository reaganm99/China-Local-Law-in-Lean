import Std

/- 《芜湖市瓶装燃气管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2021-12-08，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市瓶装燃气管理条例»

/- 原文
第三条　本条例所称瓶装燃气，是指用钢质气瓶或者复合材料气瓶盛装的作为燃料使用的液化石油气，不包括车用和工业用液化石油气。
-/

/- 瓶装燃气的适用定义。钢瓶或复合材料气瓶盛装的燃料用液化石油气属于定义范围，但排除车用及工业用。 -/
def article3 (eligibleCylinder lpgFuel vehicleUse industrialUse : Bool) : Bool :=
  eligibleCylinder && lpgFuel && !vehicleUse && !industrialUse
theorem industrialFuelExcluded (c f v : Bool) : article3 c f v true = false := by simp [article3]
example : article3 true true false false = true := by decide
example : article3 true true true false = false := by decide

/- 原文
第九条　经营瓶装燃气应当设立企业并取得燃气经营许可证，同时遵守下列规定：
（一）使用经检验合格的气瓶；
（二）实行实名制销售，与用户签订供用气合同；
（三）建立瓶装燃气用户服务信息系统，完整记录用户持有的气瓶数量、检验周期、报废期限和配送情况等信息；
（四）充装站、供应站等生产经营场所应当安装视频监控系统；
（五）实行配送经营，直接向用户配送瓶装燃气；
（六）为用户安装气瓶并进行安全检查；
（七）发现燃气安全事故隐患的，应当及时采取措施消除隐患；
（八）发现用户违反安全用气规定的，应当予以劝告，不听劝告的，应当向相关管理部门报告；
（九）主动向用户提供发票；
（十）向用户提供服务手册，指导用户安全使用瓶装燃气；
（十一）法律、法规的其他规定。
鼓励瓶装燃气经营企业使用智能角阀系统。
-/

/- 经营准入。经营瓶装燃气须设立企业并取得燃气经营许可证。 -/
def article9 (enterpriseEstablished licensed : Bool) : Bool :=
  enterpriseEstablished && licensed
theorem operatingLicenseRequired (left right : Bool) (valid : article9 left right = true) : right = true := by by_cases test : right <;> simp [article9, test] at *
example : article9 true true = true := by decide
example : article9 true false = false := by decide

/- 原文
第十二条　瓶装燃气经营企业应当配备或者委托符合安全运输要求的车辆运输瓶装燃气，并遵守下列规定：
（一）运输车辆应当设有明显的燃气警示标志，配备必要的消防设施、器材；
（二）运输车辆应当装载具有行驶记录功能的卫星定位系统；
（三）严格遵守有关部门关于危险货物运输的时间、路线、速度方面的有关规定；
（四）运输过程中不得随意停车、分装、转运或者销售；
（五）运输车辆应当随车携带危险货物运单；
（六）法律、法规的其他规定。
-/

/- 运输单证。以是否从事瓶装燃气运输及随车携带危险货物运单表达第五项。 -/
def article12 (transporting waybillOnBoard : Bool) : Bool :=
  !transporting || waybillOnBoard
theorem waybillRequiredForTransport  : article12 true false = false := by decide
example : article12 true true = true := by decide
example : article12 true false = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市瓶装燃气管理条例»
