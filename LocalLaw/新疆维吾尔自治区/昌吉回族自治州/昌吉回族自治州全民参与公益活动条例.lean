import Std

/- 《昌吉回族自治州全民参与公益活动条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2017-06-15，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州全民参与公益活动条例»

/- 原文
第三条　本条例所称全民参与公益活动（以下简称公益活动）是指自然人、法人和其他组织自愿、无偿帮助他人和服务社会的下列行为：
（一）扶贫、济困；
（二）扶老、救孤、恤病、助残、优抚；
（三）救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害；
（四）促进民族团结进步及教育、科学、文化、卫生、体育等事业的发展；
（五）防治污染和其他公害，保护和改善生态环境；
（六）精神抚慰、情绪纾解、心理援助；
（七）法治与社会公德宣传、法律援助、社区服刑人员及刑释解矫人员的安置帮教；
（八）参与基层群众性自治组织维稳工作和矛盾纠纷化解；
（九）其他公益活动。
-/

/- 扶贫济困与环境保护两类公益行为。自然人、法人或其他组织自愿无偿从事扶贫济困或保护和改善生态环境，属于公益活动 -/
def publicBenefitActivityRule (eligibleActor voluntary uncompensated povertyRelief environmentalProtection : Bool) : Bool :=
  eligibleActor && voluntary && uncompensated && (povertyRelief || environmentalProtection)

theorem publicBenefitActivity (a b c d : Bool) : publicBenefitActivityRule a b false c d = false := by
  cases a <;> cases b <;> rfl

example : publicBenefitActivityRule true true true true false = true := by decide
example : publicBenefitActivityRule true true false true false = false := by decide

/- 原文
第二十一条　县级以上人民政府成立或者指定公益活动办事机构，乡镇、街道指定公益活动办事机构，各单位成立公益活动协调小组，公益活动办事机构和公益活动协调小组在各级精神文明建设指导机构的指导下开展工作。
-/

/- 县级以上政府设置公益活动办事机构。县级以上人民政府成立或指定公益活动办事机构 -/
def establishPublicBenefitOfficeRule (established designated : Bool) : Bool :=
  established || designated

theorem establishPublicBenefitOffice (e : Bool) : establishPublicBenefitOfficeRule e true = true := by
  cases e <;> rfl

example : establishPublicBenefitOfficeRule false true = true := by decide
example : establishPublicBenefitOfficeRule false false = false := by decide

/- 原文
第三十一条　对借用公益活动名义进行营利性活动的单位和个人，由民政、公安、工商等部门依法予以查处。
-/

/- 借公益活动名义营利。借用公益活动名义开展营利活动的，由相关部门依法查处 -/
def investigateProfitMakingRule (usesPublicBenefitName forProfit : Bool) : Bool :=
  usesPublicBenefitName && forProfit

theorem investigateProfitMaking (a : Bool) : investigateProfitMakingRule a false = false := by
  cases a <;> rfl

example : investigateProfitMakingRule true true = true := by decide
example : investigateProfitMakingRule true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州全民参与公益活动条例»
