import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《云南省人民代表大会常务委员会关于云南省资源税税目税率计征方式及减免税办法的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0cd0de60170
地热实行从量计征，天然卤水实行从价计征

两税目的计征方式。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff80808174a08f0e0174a0cd0de60170

def checkRule
    («地热按量» : Bool)
    («天然卤水按价» : Bool) : Bool :=
  «地热按量» && «天然卤水按价»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808174a08f0e0174a0cd0de60170

/- 《云南省人民代表大会常务委员会关于授予昆明市行使有关经济社会行政管理权的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5ad2124bd
将下列地方性法规规定由省级行政主管部门行使的有关经济社会行政管理权，在昆明市行政区域内授予昆明市有关行政主管部门行使：

昆明市受权行使的范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e5ad2124bd

def checkRule
    («在昆明市行政区域内» : Bool)
    («属所列省级经济社会行政管理权» : Bool) : Bool :=
  «在昆明市行政区域内» && «属所列省级经济社会行政管理权»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e5ad2124bd

/- 《云南省人民代表大会常务委员会关于深入学习宣传和实施《中华人民共和国民法典》的决定》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e04ea74b16ef
有关部门和各级各类学校要落实把民法典纳入国民教育体系的要求，加强对青少年民法典教育。

工作要求。主体为有关部门和各级各类学校。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808172b5f24f0172e04ea74b16ef

def checkRule
    («主体为有关部门和各级各类学校» : Bool)
    («已确认适用» : Bool)
    («行为_落实把民法典纳入国民教育体系的要求，加强对青少年民法典教育» : Option Bool) : Option Bool :=
  if «主体为有关部门和各级各类学校» && «已确认适用» then
    «行为_落实把民法典纳入国民教育体系的要求，加强对青少年民法典教育»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808172b5f24f0172e04ea74b16ef

/- 《云南省人民代表大会常务委员会关于环境保护税云南省适用税额和应税污染物项目数的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9b7970e2
省人民政府要加大宣传力度，优化征管服务，确保环境保护税法在我省贯彻实施；

工作要求。主体为省人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282d9b7970e2

def checkRule
    («主体为省人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_加大宣传力度，优化征管服务，确保环境保护税法在我省贯彻实施» : Option Bool) : Option Bool :=
  if «主体为省人民政府» && «已确认适用» then
    «行为_加大宣传力度，优化征管服务，确保环境保护税法在我省贯彻实施»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282d9b7970e2

/- 《云南省人民代表大会常务委员会关于省人民政府机构改革涉及省的地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016795cb596b1d15
一、现行地方性法规规定的行政机关职责和工作，《云南省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5ba65c68cf7016795cb596b1d15

def checkRule
    («属于方案调整的职责» : Bool)
    («相关法规尚未修改» : Bool)
    («职责尚未调整到位» : Bool) : Bool :=
  «属于方案调整的职责» && «相关法规尚未修改» && «职责尚未调整到位»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba65c68cf7016795cb596b1d15

/- 《云南省奖励和保护见义勇为人员条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a31976c200494
本省人员在本省行政区域内见义勇为的，适用本条例。

本省人员在省内的适用分支。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081817a2e29f1017a31976c200494

def checkRule
    («本省人员» : Bool)
    («本省行政区域内» : Bool)
    («见义勇为» : Bool) : Bool :=
  «本省人员» && «本省行政区域内» && «见义勇为»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.Vff8081817a2e29f1017a31976c200494

/- 《云南省实施《中华人民共和国集会游行示威法》办法》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d115a0bd2
在云南省行政区域内举行的集会、游行、示威，适用《集会游行示威法》和本实施办法。

适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161284d115a0bd2

def checkRule
    («在云南省行政区域内举行» : Bool)
    («属集会游行或示威» : Bool) : Bool :=
  «在云南省行政区域内举行» && «属集会游行或示威»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161284d115a0bd2

/- 《云南省实行宪法宣誓制度组织办法》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01643a24c79e76dd
宣誓仪式可以采取单独宣誓或者集体宣誓。

宣誓形式。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6200722a01643a24c79e76dd

def checkRule
    («单独宣誓» : Bool)
    («集体宣誓» : Bool) : Bool :=
  «单独宣誓» || «集体宣誓»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.V2c90e5bb6200722a01643a24c79e76dd
