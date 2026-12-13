import Std

/- 《南宁市五象岭保护条例》
南宁市人民代表大会常务委员会 · 索引公布日 2021-08-06，施行日 2021-08-06
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市五象岭保护条例»

/- 原文
第三条　五象岭划定保护范围。五象岭保护范围是指由东部平乐大道、明辉路、玉象路，南部春阳路、东风南路、银岭路，西部银海大道、秀林路，北部建设路、五象大道围合的区域，总面积约8.94平方公里。
五象岭保护范围包括核心保护区、现状控制区和综合利用区。其中，现状控制区包括东部城南垃圾填埋场西北侧用地、中部特殊用地、西部银海大道东侧私宅片区以及北部青龙岗长安墓园，面积约1.06平方公里；综合利用区包括东部平乐大道与明辉路交叉口西北侧用地和南部以玉象路、春阳路、东风南路、特殊用地南侧道路围合的区域以及北部北门入口区，面积约1.37平方公里；核心保护区是除现状控制区、综合利用区以外的区域，面积约6.51平方公里。
五象岭保护范围见附图。
-/

/- 五象岭保护范围内的三区划分。围合范围内，现状控制区和综合利用区以文本及附图为据，其余为核心保护区。 -/
inductive WuxiangZone where
  | outside | existingUseControl | integratedUse | core
  deriving DecidableEq

def wuxiangZone (withinPerimeter existingUseControl integratedUse : Bool) : WuxiangZone :=
  if !withinPerimeter then .outside
  else if existingUseControl then .existingUseControl
  else if integratedUse then .integratedUse
  else .core

theorem remaining_protected_land_is_core : wuxiangZone true false false = .core := rfl

example : wuxiangZone true false true = .integratedUse := by decide
example : wuxiangZone false false false ≠ .core := by decide

/- 原文
第二十六条　本条例所称旅游基础设施是指在五象岭保护范围内为旅游需要而建设的景区交通、游客服务中心、旅游安全以及资源环境保护等基础设施，但不包括宾馆、饭店等。
-/

/- 五象岭旅游基础设施的认定。须在保护范围内为旅游需要建设的基础设施，宾馆、饭店排除在外。 -/
def isTourismInfrastructure (inProtectedArea builtForTourism qualifyingInfrastructure
    hotel restaurant : Bool) : Bool :=
  inProtectedArea && builtForTourism && qualifyingInfrastructure && !(hotel || restaurant)

theorem hotel_excluded_from_tourism_infrastructure (inProtectedArea builtForTourism qualifyingInfrastructure restaurant : Bool) :
    isTourismInfrastructure inProtectedArea builtForTourism qualifyingInfrastructure true restaurant = false := by
  simp [isTourismInfrastructure]

example : isTourismInfrastructure true true true false false = true := by decide
example : isTourismInfrastructure true true true false true = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市五象岭保护条例»
