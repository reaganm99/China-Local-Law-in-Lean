import Std

/- 《南平市河岸生态地保护规定》
南平市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
-/

namespace LocalLaw.«福建省».«南平市».«南平市河岸生态地保护规定»

/- 原文
第四条　本市全面推行河长制，市、县、乡级河长统筹责任河流、河段河岸生态地的综合治理和生态修复工作，开展河岸生态地保护的宣传教育，及时协调、督促处理发现的问题。
建立督查机制，对河长制实施情况和河长履职情况进行跟踪督查和考核问效。
-/

/- 河长制督查机制对象。跟踪督查和考核问效覆盖河长制实施情况和河长履职情况。 -/
def oversightCoverage (implementation duties : Bool) : Bool :=
  implementation && duties

theorem implementationOnlyInsufficient :
    oversightCoverage true false = false := by decide

example : oversightCoverage true true = true := by decide
example : oversightCoverage false true = false := by decide

/- 原文
第十三条　市、县级人民政府应当统筹山水林田湖草系统治理，坚持自然修复为主、与人工修复相结合，采取植被种植与恢复、生态廊道建设、生物多样性保护网络建设等相关措施对受损的河岸生态进行修复，保护河流两岸的生态环境。
-/

/- 生态修复的行政责任层级。条文列明市、县级人民政府承担统筹治理与修复职责。 -/
inductive GovernmentLevel where
  | city | county | township

def assignedRestorationDuty : GovernmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem countyHasRestorationDuty :
    assignedRestorationDuty .county = true := by decide

example : assignedRestorationDuty .city = true := by decide
example : assignedRestorationDuty .township = false := by decide

end LocalLaw.«福建省».«南平市».«南平市河岸生态地保护规定»
