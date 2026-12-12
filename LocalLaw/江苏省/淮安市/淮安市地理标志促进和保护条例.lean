import Std

/- 《淮安市地理标志促进和保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2024-06-05，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市地理标志促进和保护条例»

/- 原文
第十四条　地理标志申请经批准或者登记、注册后，申请人为该地理标志管理人。
地理标志管理人、使用人应当按照相应的标准、管理规范或者规则要求，保证产品质量，维护品牌形象和信誉，提升品牌价值。
地理标志管理人不得通过制定、发布含有排除、限制竞争内容的章程、规则、决定、通知、标准等方式实施垄断。
-/

/- 申请人取得管理人身份。申请获批准、登记或注册之一后，申请人取得管理人身份 -/
def applicantBecomesManager (applicant approved registered recorded : Bool) : Bool :=
  applicant && (approved || registered || recorded)

theorem applicantBecomesManagerAfterRecognition (approved registered recorded : Bool)
    (recognized : (approved || registered || recorded) = true) :
    applicantBecomesManager true approved registered recorded = true := by
  simp [applicantBecomesManager, recognized]

example : applicantBecomesManager true false false true = true := by decide
example : applicantBecomesManager true false false false = false := by decide
example : applicantBecomesManager false true false false = false := by decide

/- 原文
第十七条　擅自使用地理标志专用标志，或者使用与地理标志专用标志相近、易产生误解的名称或者标识，致使公众将该产品误认为地理标志产品的，依照相关法律、法规处理。
-/

/- 相近名称或标识误导。就相近名称或标识的路径刻画使用、易产生误解及公众实际误认的条件 -/
def similarMarkHandling
    (usedSimilarNameOrMark likelyMisleading publicMistookProduct : Bool) : Bool :=
  usedSimilarNameOrMark && likelyMisleading && publicMistookProduct

theorem similarMarkRequiresPublicMistake (usedSimilarNameOrMark likelyMisleading : Bool) :
    similarMarkHandling usedSimilarNameOrMark likelyMisleading false = false := by
  simp [similarMarkHandling]

example : similarMarkHandling true true true = true := by decide
example : similarMarkHandling true true false = false := by decide
example : similarMarkHandling true false true = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市地理标志促进和保护条例»
