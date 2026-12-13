import Std

/- 《蚌埠市非物质文化遗产条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市非物质文化遗产条例»

/- 原文
第三条　本条例所称非物质文化遗产，是指本市各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药和历法；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
-/

/- 非物质文化遗产定义中的传统文化表现形式。以本市各族人民世代相传且将该表现形式视为文化遗产组成部分为条件，表达传统文化表现形式这一分支。 -/
def isTraditionalHeritageExpression (traditionalExpression locallyTransmitted recognizedAsHeritage : Bool) : Bool :=
  traditionalExpression && locallyTransmitted && recognizedAsHeritage
theorem requiresHeritageRecognition (traditionalExpression locallyTransmitted : Bool) :
    isTraditionalHeritageExpression traditionalExpression locallyTransmitted false = false := by
  simp [isTraditionalHeritageExpression]
example : isTraditionalHeritageExpression true true true = true := by decide
example : isTraditionalHeritageExpression true false true = false := by decide

/- 原文
第十条　市、县、区人民政府文化行政主管部门应当会同本级经济和信息化、商务等部门，对本地传统工艺美术、老字号传统技艺的存续状态开展调查，对符合条件的，应当按照规定程序评审，报本级人民政府认定，列入本级非物质文化遗产代表性项目名录。
-/

/- 符合条件项目的同级名录认定程序。对符合条件的项目依规定程序评审，并报本级政府认定后列入本级名录。 -/
def listingProcedureComplete (qualified reviewedAsPrescribed recognizedBySameLevelGovernment : Bool) : Bool :=
  qualified && reviewedAsPrescribed && recognizedBySameLevelGovernment
theorem requiresGovernmentRecognition (qualified reviewedAsPrescribed : Bool) :
    listingProcedureComplete qualified reviewedAsPrescribed false = false := by
  simp [listingProcedureComplete]
example : listingProcedureComplete true true true = true := by decide
example : listingProcedureComplete true false true = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市非物质文化遗产条例»
