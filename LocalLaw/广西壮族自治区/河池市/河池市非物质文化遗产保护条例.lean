import Std

/- 《河池市非物质文化遗产保护条例》
河池市人民代表大会常务委员会 · 索引公布日 2025-06-13，施行日 2025-06-13
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市非物质文化遗产保护条例»

/- 原文
第三条　本条例所称的非物质文化遗产，是指河池各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）刘三姐歌谣、密洛陀、仫佬族古歌、莫一大王、谈崖等传统口头文学以及作为其载体的语言；
（二）山歌、天峨壮族八仙、宜州渔鼓、宜州彩调等传统音乐、戏剧、曲艺；
（三）铜鼓舞、壮族舂榔舞、壮族打扁担、瑶族猴鼓舞、壮族板鞋舞等传统舞蹈；
（四）毛南族花竹帽编织工艺、瑶族服饰等民族服饰制作技艺、贡川纱纸制作工艺、壮族铜鼓铸造技艺、特色饮食烹饪等传统技艺；
（五）民间传统医药、医技；
（六）壮族蚂节、壮族铜鼓习俗、仫佬族依饭节、毛南族肥套、瑶族祝著节、毛南族分龙节和民族婚庆等民俗；
（七）仫佬族舞草龙、瑶族射弩、白裤瑶打陀螺等传统体育、游艺与杂技；
（八）其他非物质文化遗产。
-/

/- 传统表现及相关实物场所。河池各族人民世代相传并视为文化遗产组成部分的传统文化表现及相关实物和场所 -/
inductive HeritageRelation where
  | expression | relatedObject | relatedSite | unrelated
def heritageScope (locallyTransmitted recognized : Bool) (kind : HeritageRelation) : Bool :=
  locallyTransmitted && recognized &&
    (match kind with | .unrelated => false | _ => true)
theorem related_objects_and_places_are_included : heritageScope true true .relatedObject = true ∧ heritageScope true true .relatedSite = true := by decide
example : heritageScope true true .expression = true := by decide
example : heritageScope false true .relatedSite = false := by decide

/- 原文
第四条　非物质文化遗产保护工作贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、属地管理和分级管理相结合的原则。
-/

/- 保护方针及管理原则。分别列出保护为主、抢救第一、合理利用、传承发展和政府主导、社会参与、属地管理结合分级管理 -/
inductive HeritagePolicy where
  | protectionPriority | rescueFirst | reasonableUse | transmissionAndDevelopment
  deriving DecidableEq
def heritagePolicies : List HeritagePolicy :=
  [.protectionPriority, .rescueFirst, .reasonableUse, .transmissionAndDevelopment]
def heritageAdministration (governmentLed publicParticipation territorial tiered : Bool) : Bool :=
  governmentLed && publicParticipation && territorial && tiered
theorem rescue_policy_and_management_combination : HeritagePolicy.rescueFirst ∈ heritagePolicies ∧ heritageAdministration true true true false = false := by decide
example : heritageAdministration true true true true = true := by decide
example : heritageAdministration true true false true = false := by decide

/- 原文
第二十六条　违反本条例第十九条第三款、第二十二条规定，损害他人民事权益的，依法承担民事责任；违反治安管理行为的，由公安机关依法给予处罚。
-/

/- 民事责任和治安处罚。违反所援引条款且损害他人民事权益时依法承担民事责任；违反治安管理时由公安机关处罚 -/
def heritageConsequences (citedViolation civilHarm publicOrderViolation : Bool) : Bool × Bool :=
  (citedViolation && civilHarm, publicOrderViolation)
theorem civil_and_public_order_consequences_are_independent : heritageConsequences true true false = (true, false) ∧ heritageConsequences false true true = (false, true) := by decide
example : heritageConsequences true true true = (true, true) := by decide
example : heritageConsequences true false false = (false, false) := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市非物质文化遗产保护条例»
