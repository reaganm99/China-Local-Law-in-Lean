import Std

/- 《百色市澄碧河水库水质保护条例》
百色市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2025-12-09
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市澄碧河水库水质保护条例»

/- 原文
第二条　澄碧河水库（以下简称水库）水质保护范围的划定，饮用水水源保护，防治污染和其他公害，监督管理，适用本条例。
-/

/- 水质保护事项的适用范围。条例适用于水库水质保护范围的划定、水源保护、公害防治和监督管理 -/
def reservoirCoverage (reservoir delineation sourceProtection pollutionPrevention oversight : Bool) : Bool :=
  reservoir && (delineation || sourceProtection || pollutionPrevention || oversight)

theorem reservoirCoverageRule (s p o : Bool) : reservoirCoverage true true s p o = true := by
  simp_all [reservoirCoverage]

example : reservoirCoverage true false false true false = true := by decide
example : reservoirCoverage false true false false false = false := by decide

/- 原文
第三条　水库水质保护遵循科学规划、保护优先、综合防治、合理利用、属地管理、分级负责、公众参与、确保安全的原则。
-/

/- 水库水质保护原则。规划、保护优先、综合防治、合理利用、属地管理、分级负责、公众参与及安全均纳入保护原则 -/
def reservoirPrinciples (planning protection prevention use territorial tiered participation safety : Bool) : Bool :=
  planning && protection && prevention && use && territorial && tiered && participation && safety

theorem reservoirPrinciplesRule (a b c d e f h : Bool) : reservoirPrinciples a b c d e f false h = false := by
  simp_all [reservoirPrinciples]

example : reservoirPrinciples true true true true true true true true = true := by decide
example : reservoirPrinciples true true true true true true false true = false := by decide

/- 原文
第七条　市人民政府和右江区、凌云县人民政府有关部门按照职责做好水库水质保护范围内的下列工作：
（一）生态环境主管部门负责水功能区划编制以及划定、水质污染防治统一监督管理；
（二）水行政主管部门负责水资源保护、河道综合治理等监督管理；
（三）城市管理部门负责生活污水处理、生活垃圾处置的监督管理；
（四）农业农村主管部门负责监督指导农药、化肥、农膜等农业投入品的使用，防治农业面源污染，并对畜禽养殖污染防治和渔业资源增殖进行指导；
（五）林业主管部门负责水源林营造、湿地保护、原生灌木植被和防护林的保护以及森林安全等监督管理。
市人民政府和右江区、凌云县人民政府发展改革、财政、公安、自然资源、住房城乡建设、工业和信息化、文化广电体育和旅游、交通运输、卫生健康、市场监督管理、审计、商务等有关部门和海事管理机构在各自职责范围内共同做好水库水质保护工作。
-/

/- 城市管理部门的两项监督职责。在水质保护范围内，城市管理部门监督生活污水处理和生活垃圾处置 -/
def reservoirMunicipalOversight (competentCityManagement inScope sewage waste : Bool) : Bool :=
  competentCityManagement && inScope && (sewage || waste)

theorem reservoirMunicipalOversightRule (c s w : Bool) : reservoirMunicipalOversight c false s w = false := by
  simp_all [reservoirMunicipalOversight]

example : reservoirMunicipalOversight true true false true = true := by decide
example : reservoirMunicipalOversight true false true false = false := by decide

/- 原文
第十七条　市人民政府和右江区、凌云县人民政府应当在水库水质保护范围内采取天然林保护、退耕还林、封山育林、营造水源涵养林等措施，增强森林植被水源涵养功能，防治水土流失，维护生物多样性，改善水库生态环境。
在水库水质保护范围内，鼓励群众将经济果木林改造为有益于生态保护的林分；禁止新种植轮伐期不足十年的用材林，现有属于商品林的速生桉应当在主伐期后限期改造，恢复为乡土阔叶等其他树种。
-/

/- 新种用材林的轮伐期限制。保护范围内禁止新种植轮伐期不足十年的用材林 -/
def reservoirNewTimberBan (inScope newlyPlanted timber : Bool) (rotationYears : Nat) : Bool :=
  inScope && newlyPlanted && timber && decide (rotationYears < 10)

theorem reservoirNewTimberBanRule (s n t : Bool) : reservoirNewTimberBan s n t 10 = false := by
  simp_all [reservoirNewTimberBan]

example : reservoirNewTimberBan true true true 9 = true := by decide
example : reservoirNewTimberBan true true true 10 = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市澄碧河水库水质保护条例»
