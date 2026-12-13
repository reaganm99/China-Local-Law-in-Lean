import Std

/- 《肇庆市养老服务条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市养老服务条例»

/- 原文
第四条　市、县（市、区）人民政府民政部门是养老服务工作的主管部门，负责统筹推进、指导协调和监督管理辖区内养老服务工作。
市、县（市、区）人民政府发展和改革、工业和信息化、教育、公安、财政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、卫生健康、应急管理、商务、邮政管理、税务、消防救援、市场监督管理、金融监管、医疗保障等部门应当按照各自职责，共同做好养老服务工作。
-/

/- 民政部门的统筹推进与监督管理职责。民政部门负责统筹推进、指导协调和监督管理。此处只检验统筹推进和监督管理。 -/
def performsCoordinationAndSupervision (coordinatesProgress supervisesAndManages : Bool) : Bool :=
  coordinatesProgress && supervisesAndManages
theorem civilAffairsResponsibilitiesIncludeSupervision (coordinatesProgress supervisesAndManages : Bool) (h : performsCoordinationAndSupervision coordinatesProgress supervisesAndManages = true) : supervisesAndManages = true := by
  cases coordinatesProgress <;> cases supervisesAndManages <;> simp_all [performsCoordinationAndSupervision]
example : performsCoordinationAndSupervision true true = true := by decide
example : performsCoordinationAndSupervision true false = false := by decide

/- 原文
第十六条　居家养老服务，主要是通过上门、远程支持等方式，为老年人在其住所内提供生活照料、助餐配餐、精神慰藉、紧急救援、医疗护理等服务及其他支持性服务。
-/

/- 居家养老服务的非医疗上门生活照料。以上门提供老年人住所内的生活照料为该条列明的一种服务。 -/
def isInHomeDailyCareVisit (providesDailyCareByVisit atOlderPersonResidence : Bool) : Bool :=
  providesDailyCareByVisit && atOlderPersonResidence
theorem homeCareOccursAtResidence (providesDailyCareByVisit atOlderPersonResidence : Bool) (h : isInHomeDailyCareVisit providesDailyCareByVisit atOlderPersonResidence = true) : atOlderPersonResidence = true := by
  cases providesDailyCareByVisit <;> cases atOlderPersonResidence <;> simp_all [isInHomeDailyCareVisit]
example : isInHomeDailyCareVisit true true = true := by decide
example : isInHomeDailyCareVisit true false = false := by decide

/- 原文
第四十二条　本市加强与粤港澳大湾区其他城市在养老服务人才、资金、项目、标准化等方面的合作，支持港澳投资者在本市以独资、合资或者合作等方式兴办养老机构，其在本市开办的养老机构与内地民办养老机构享受同等待遇。
-/

/- 港澳投资者在肇庆兴办机构的同等待遇。港澳投资者在本市开办的养老机构适用与内地民办养老机构同等待遇的规则。 -/
def fallsUnderEqualTreatmentRule (establishedByHongKongOrMacaoInvestor establishedInCity : Bool) : Bool :=
  establishedByHongKongOrMacaoInvestor && establishedInCity
theorem equalTreatmentBranchRequiresLocalEstablishment (establishedByHongKongOrMacaoInvestor establishedInCity : Bool) (h : fallsUnderEqualTreatmentRule establishedByHongKongOrMacaoInvestor establishedInCity = true) : establishedInCity = true := by
  cases establishedByHongKongOrMacaoInvestor <;> cases establishedInCity <;> simp_all [fallsUnderEqualTreatmentRule]
example : fallsUnderEqualTreatmentRule true true = true := by decide
example : fallsUnderEqualTreatmentRule true false = false := by decide

end LocalLaw.«广东省».«肇庆市».«肇庆市养老服务条例»
