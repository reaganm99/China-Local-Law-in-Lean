import Std

/- 《张家口市地下水管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2019-12-13，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市地下水管理条例»

/- 原文
第十条　市、县级人民政府水行政主管部门依据区域地下水总量控制指标、地下水取水许可量及国家、省确定的用水定额，制定本区域和取水户的年度用水计划。
取用地下水的单位和个人按照实际取水量和下达的用水计划指标，依法缴纳水资源税，并向县级人民政府水行政主管部门提供取水、用水、排水、节水等方面的信息资料，不得隐瞒造假。
-/

/- 第二款取水人的资料报送义务。以存在地下水取用、四类资料和如实报送为判断要素。 -/
def reportObligationMet (withdraws extraction use discharge conservation truthful : Bool) : Bool :=
  !withdraws || (extraction && use && discharge && conservation && truthful)

theorem completeGroundwaterReport :
    reportObligationMet true true true true true true = true := by decide

example : reportObligationMet true true true true true true = true := by decide
example : reportObligationMet true true true false true true = false := by decide
example : reportObligationMet true true true true true false = false := by decide

/- 原文
第十八条　取用地下水的单位和个人，应当安装符合质量技术标准的取水计量设施,定期检查维修,保证设施正常运行。
多个用水环节的企业，应当分级安装计量设施。
年取水量在三万立方米以上的取用水单位和个人，应当安装地下水取水在线计量监测设施，逐步实现取用水远程监测。
-/

/- 第三款在线计量监测设施安装义务。对地下水取用单位和个人应用年取水量三万立方米的含本数门槛。 -/
def onlineMeterRequired (groundwaterUser : Bool) (annualVolume : Nat) : Bool :=
  groundwaterUser && decide (30000 ≤ annualVolume)

theorem onlineMeterAtThreshold : onlineMeterRequired true 30000 = true := by decide

example : onlineMeterRequired true 29999 = false := by decide
example : onlineMeterRequired false 30001 = false := by decide
example : onlineMeterRequired true 30001 = true := by decide

end LocalLaw.«河北省».«张家口市».«张家口市地下水管理条例»
