import Std

/- 《咸阳市彬州大佛寺石窟保护条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2026-01-22，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市彬州大佛寺石窟保护条例»

/- 原文
第十一条　除法律、法规另有规定外，大佛寺石窟保护范围内，禁止下列行为：
（一）刻画、涂画、张贴或者以其他方式损坏文物的；
（二）在设有禁止拍摄标志区域内进行拍摄的，或者擅自进入未开放区域的；
（三）挖山取土、采石、采砂、开矿，修建坟墓，堆放垃圾、排放污水等可能损害文物安全、破坏生态环境的；
（四）存储易燃、易爆等危险物品的；
（五）设置户外广告设施，修建人造景点和其他与文物保护无关的工程的；
（六）焚烧秸秆、草木、垃圾，或者在非指定地点吸烟、燃香等行为的；
（七）损坏水电气、通信和防雷、消防、安防等设施设备的；
（八）擅自测绘文物、建筑物、构筑物，或者擅自拓印大佛寺石窟雕刻品的；
（九）未经批准使用无人机或者其他航空器低空飞行的；
（十）其他影响文物保护、文化传承利用和破坏历史风貌、周边自然环境的行为。
-/

/- 石窟文物损坏禁令。无其他法律法规规定时，保护范围内损坏文物的行为受禁止。 -/
def relicDamageForbidden (inProtectionArea damagesRelic otherLawProvides : Bool) : Bool :=
  inProtectionArea && damagesRelic && !otherLawProvides

theorem relicDamageForbiddenWhenTriggered (inProtectionArea damagesRelic otherLawProvides : Bool) (h : inProtectionArea = true) (hd : damagesRelic = true) (ho : otherLawProvides = false) :
    relicDamageForbidden inProtectionArea damagesRelic otherLawProvides = true := by
  simp [relicDamageForbidden, *]

example : relicDamageForbidden true true false = true := by decide
example : relicDamageForbidden true true true = false := by decide

/- 原文
第十二条　在大佛寺石窟保护范围内实施下列文物保护工程，应当制定文物保护工程方案，经依法审核批准后，由具备相应资质的单位实施：
（一）新建、改建、扩建大佛寺石窟保护设施；
（二）实施修缮、保养文物工程；
（三）铺设通讯、供电、供水、排水等管线；
（四）设置防火、防雷、防盗设施和修建防洪工程；
（五）其他有关大佛寺石窟保护的建设工程。
-/

/- 保护范围内的文物修缮保养。保护范围内实施文物修缮保养须有工程方案、依法审核批准及具备资质的实施单位。 -/
def conservationProcedureSatisfied (plan approved qualifiedImplementer : Bool) : Bool :=
  plan && approved && qualifiedImplementer

theorem conservationProcedureSatisfiedWhenTriggered (plan approved qualifiedImplementer : Bool) (h : plan = true) (ha : approved = true) (hq : qualifiedImplementer = true) :
    conservationProcedureSatisfied plan approved qualifiedImplementer = true := by
  simp [conservationProcedureSatisfied, *]

example : conservationProcedureSatisfied true true true = true := by decide
example : conservationProcedureSatisfied true false true = false := by decide

/- 原文
第十三条　大佛寺石窟保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程的，在保证大佛寺石窟安全的前提下，必须依法报经省级人民政府批准，在批准前应当征得国务院文物行政部门同意。
-/

/- 保护范围内其他建设工程的例外程序。特殊需要下在保证石窟安全并先征得国务院文物行政部门同意后，依法取得省级政府批准。 -/
def otherConstructionException (specialNeed grottoSafety priorCentralConsent provincialApproval : Bool) : Bool :=
  specialNeed && grottoSafety && priorCentralConsent && provincialApproval

theorem otherConstructionExceptionWhenTriggered (specialNeed grottoSafety priorCentralConsent provincialApproval : Bool) (h : specialNeed = true) (hs : grottoSafety = true) (hc : priorCentralConsent = true) (hp : provincialApproval = true) :
    otherConstructionException specialNeed grottoSafety priorCentralConsent provincialApproval = true := by
  simp [otherConstructionException, *]

example : otherConstructionException true true true true = true := by decide
example : otherConstructionException true true false true = false := by decide

/- 原文
第二十三条　大佛寺石窟保护管理机构对大佛寺石窟文物研究和科学保护技术的成果，以及由其制作、开发的出版物、音像制品、工艺品等，享有法律、法规规定的知识产权。
-/

/- 保护管理机构的成果及制品知识产权。管理机构的文物研究成果或其制作开发的制品适用法律法规规定的知识产权。 -/
def managementInstitutionIPScope (relicResearchResult institutionProducedOrDeveloped statutoryRight : Bool) : Bool :=
  (relicResearchResult || institutionProducedOrDeveloped) && statutoryRight

theorem managementInstitutionIPScopeWhenTriggered (relicResearchResult institutionProducedOrDeveloped statutoryRight : Bool) (h : relicResearchResult = true) (hs : statutoryRight = true) :
    managementInstitutionIPScope relicResearchResult institutionProducedOrDeveloped statutoryRight = true := by
  simp [managementInstitutionIPScope, *]

example : managementInstitutionIPScope false true true = true := by decide
example : managementInstitutionIPScope true false false = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市彬州大佛寺石窟保护条例»
