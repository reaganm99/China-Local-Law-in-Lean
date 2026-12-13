import Std

/- 《石嘴山市养犬管理条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2020-08-03，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市养犬管理条例»

/- 原文
第二条　本市行政区域内养犬、犬只经营以及相关管理活动，适用本条例。
军用、警用、救援、导盲等特种犬只和特定用途犬只的管理不适用本条例。
-/

/- 地域及活动范围。本市养犬、犬只经营及相关管理适用条例，特种和特定用途犬只管理除外。 -/
def dogScopeRule (inCity coveredActivity exemptUse : Bool) : Bool := inCity && coveredActivity && !exemptUse
theorem dogScope (l a : Bool) : dogScopeRule l a true = false := by simp [dogScopeRule]
example : dogScopeRule true true false = true := by decide
example : dogScopeRule true true true = false := by decide

/- 原文
第三条　养犬管理遵循政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
-/

/- 管理原则。检验政府监管、养犬人自律、基层参与及公众监督四要素。 -/
def dogGovernanceRule (government owner community publicOversight : Bool) : Bool := government && owner && community && publicOversight
theorem dogGovernance (g o c : Bool) : dogGovernanceRule g o c false = false := by simp [dogGovernanceRule]
example : dogGovernanceRule true true true true = true := by decide
example : dogGovernanceRule true true true false = false := by decide

/- 原文
第四条　市、县（区）人民政府应当建立由公安、城市管理、农业农村、市场监管、卫生健康、司法行政、综合执法监督等部门组成的养犬管理工作协调机制，组织协调本辖区内的养犬管理工作。
公安机关是养犬管理工作的主管部门，负责养犬登记，处置狂犬，查处因犬只伤人、犬吠扰民等违法行为。
城市管理部门负责流动售犬，违规携犬外出、进入公共场所等影响市容环境卫生行为，处置流浪犬。
农业农村部门负责犬类免疫管理、疫病防治及犬类易传染性疾病预防知识的宣传。
市场监督管理部门负责犬类经营活动的监督管理。
卫生健康部门负责规范医疗机构狂犬病门诊建设，人用狂犬病疫苗接种及犬伤患者诊治，人患狂犬病疫情的监测，狂犬病应急处置防治知识宣传。
其他相关部门依照各自职责做好养犬管理工作。
乡镇人民政府、街道办事处应当按照职责配合做好养犬管理工作，开展依法养犬、文明养犬、狂犬病防治知识的宣传教育。
-/

/- 经营活动的监督管理分工。犬只经营监督交由市场监督管理部门。 -/
def marketDivisionRule (commercialActivity registrationOnly : Bool) : Bool := commercialActivity && !registrationOnly
theorem marketDivision (c : Bool) : marketDivisionRule c true = false := by simp [marketDivisionRule]
example : marketDivisionRule true false = true := by decide
example : marketDivisionRule true true = false := by decide

/- 原文
第六条　任何单位和个人有权对违法养犬行为进行劝阻,对举报、投诉，相关管理部门应当及时处理，并为举报（投诉）人保密。
-/

/- 投诉及举报处理。有关部门对投诉和举报均负及时处理及保密义务。 -/
def confidentialHandlingRule (complaint report : Bool) : Bool := complaint || report
theorem confidentialHandling : confidentialHandlingRule true false = true := by simp [confidentialHandlingRule]
example : confidentialHandlingRule false true = true := by decide
example : confidentialHandlingRule false false = false := by decide

/- 原文
第七条　实行犬只狂犬病强制免疫制度。养犬人应当在犬只犬龄满三个月或者免疫间隔期届满前，在农业农村部门指定的免疫点为犬只接种狂犬病疫苗，取得免疫证明。
禁止转让、伪造或者变造犬只狂犬病免疫证明。\
-/

/- 免疫证明的文件管理。免疫证明不得转让、伪造或变造。 -/
def certificateMisuseRule (transferred forged altered : Bool) : Bool := transferred || forged || altered
theorem certificateMisuse (f a : Bool) : certificateMisuseRule true f a = true := by simp [certificateMisuseRule]
example : certificateMisuseRule false false true = true := by decide
example : certificateMisuseRule false false false = false := by decide

/- 原文
第十条　单位和个人不得饲养烈性犬或者其他禁养犬，治安重点保护单位除外。
烈性犬和其他禁养犬的名录，由公安机关会同农业农村部门确定，向社会公布。
-/

/- 禁养犬名录制定程序。名录由公安机关会同农业农村部门确定并向社会公布。 -/
def restrictedListRule (police agriculture published : Bool) : Bool := police && agriculture && published
theorem restrictedList (p a : Bool) : restrictedListRule p a false = false := by simp [restrictedListRule]
example : restrictedListRule true true true = true := by decide
example : restrictedListRule true true false = false := by decide

/- 原文
第十六条　养犬人应当承担犬只狂犬病免疫接种、电子标识植入、无害化处理等相关服务费用。
3.  养犬行为规范
-/

/- 养犬服务费用承担。相关服务费用由养犬人承担。 -/
def ownerServiceFeeRule (isOwner coveredFee : Bool) : Bool := isOwner && coveredFee
theorem ownerServiceFee (f : Bool) : ownerServiceFeeRule false f = false := by simp [ownerServiceFeeRule]
example : ownerServiceFeeRule true true = true := by decide
example : ownerServiceFeeRule false true = false := by decide

/- 原文
第二十一条　犬只死亡的，养犬人应当按照动物防疫相关规定无害化处置犬只尸体。
4.  犬只收容与领养
-/

/- 犬只死亡后的主体责任。犬只死亡时由养犬人依相关规定承担处置义务。 -/
def deadDogDutyRule (isOwner dogDied : Bool) : Bool := isOwner && dogDied
theorem deadDogDuty (o : Bool) : deadDogDutyRule o false = false := by simp [deadDogDutyRule]
example : deadDogDutyRule true true = true := by decide
example : deadDogDutyRule false true = false := by decide

/- 原文
第二十四条　从事犬只养殖、交易、服务等相关经营活动的，应当符合法律法规规定的动物防疫条件，依法取得经营许可；如实记录犬只的品种、数量和流向，采取措施防止犬只扰民、保护环境卫生，接受有关部门的监督检查。
-/

/- 经营记录。经营活动应如实记录品种、数量及流向。 -/
def dogTradeRecordsRule (breed count destination : Bool) : Bool := breed && count && destination
theorem dogTradeRecords (b c : Bool) : dogTradeRecordsRule b c false = false := by simp [dogTradeRecordsRule]
example : dogTradeRecordsRule true true true = true := by decide
example : dogTradeRecordsRule true true false = false := by decide

/- 原文
第二十八条　违反本条例规定，有下列行为之一的，由城市管理部门给予警告，并可处五十元罚款。
（一）在住宅小区公共区域养犬、设置犬舍的；
（二）携带犬只出户未拴束牵领，或者牵引带超过一点五米的；
（三）携带犬只出入住宅楼道或者乘坐电梯，不主动避让他人、不采取安全措施防止犬只伤人的；
（四）未及时清理犬只粪便的；
（五）携带犬只进入禁止的公共场所的；
（六）携带犬只乘坐公共交通工具的。
-/

/- 城市管理机关给予警告的两项情形。未及时清理犬只粪便或携犬乘坐公共交通工具时给予警告。 -/
def dogWarningRule (wasteUncollected publicTransport : Bool) : Bool := wasteUncollected || publicTransport
theorem dogWarning : dogWarningRule false true = true := by simp [dogWarningRule]
example : dogWarningRule true false = true := by decide
example : dogWarningRule false false = false := by decide

/- 原文
第三十二条　违反本条例规定，一年内累计受到两次以上行政处罚的，由公安机关没收犬只，注销养犬登记，五年内不予办理养犬登记。
-/

/- 重复处罚后的登记处理。以一年内违反本条例受行政处罚的次数和经核实的限制期已过整年数为输入。两次以上触发注销登记及五年内不予登记，未判断没收行为。 -/
def repeatDogSanctionsRule (annualCount : Nat) : Bool := decide (2 ≤ annualCount)

def dogReRegistrationBlocked (annualCount yearsElapsed : Nat) : Bool :=
  repeatDogSanctionsRule annualCount && decide (yearsElapsed < 5)

theorem repeatDogSanctions : repeatDogSanctionsRule 2 = true := rfl
example : dogReRegistrationBlocked 2 4 = true := rfl
example : dogReRegistrationBlocked 2 5 = false := rfl
example : dogReRegistrationBlocked 1 0 = false := rfl

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市养犬管理条例»
