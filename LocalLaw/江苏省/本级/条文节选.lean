import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《江苏省人民代表大会常务委员会关于停止执行《江苏省法律援助条例》等8件地方性法规中若干行政许可事项有关规定的决定》 · 原文第 73 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b5201067
本决定自2004年11月10日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d0b5201067

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20041110)

theorem checks :
    checkRule 20041109 = false ∧
    checkRule 20041110 = true ∧
    checkRule 20041111 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d0b5201067

/- 《江苏省人民代表大会常务委员会关于停止执行《江苏省环境保护条例》第四十四条处罚权限规定的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e0901090
本决定自2005年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d0e0901090

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20050101)

theorem checks :
    checkRule 20041231 = false ∧
    checkRule 20050101 = true ∧
    checkRule 20050102 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d0e0901090

/- 《江苏省人民代表大会常务委员会关于加强人民法院执行工作的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1e0b334855
各级人民法院在执行工作中必须严肃执法、秉公办案，坚持以事实为根据、以法律为准绳

执行工作的要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff808181927f0e7b01953c1e0b334855

def checkRule
    («严肃执法» : Bool)
    («秉公办案» : Bool)
    («以事实为根据» : Bool)
    («以法律为准绳» : Bool) : Bool :=
  «严肃执法» && «秉公办案» && «以事实为根据» && «以法律为准绳»

theorem checks :
    checkRule true true true true = true ∧
    checkRule false true true true = false ∧
    checkRule true false true true = false ∧
    checkRule true true false true = false ∧
    checkRule true true true false = false := by decide

end LocalLaw.Excerpts.Vff808181927f0e7b01953c1e0b334855

/- 《江苏省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb0b56fd4
大气污染物税额标准南京市为每污染当量8.4元

南京市大气污染物单位税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282cb0b56fd4

def checkRule
    («每污染当量税额分» : Nat) : Bool :=
  decide («每污染当量税额分» = 840)

theorem checks :
    checkRule 839 = false ∧
    checkRule 840 = true ∧
    checkRule 841 = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282cb0b56fd4

/- 《江苏省人民代表大会常务委员会关于耕地占用税适用税额的决定》 · 原文第 32 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cacf3b5100dec
本决定自2019年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016cacf3b5100dec

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190901)

theorem checks :
    checkRule 20190831 = false ∧
    checkRule 20190901 = true ∧
    checkRule 20190902 = true := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016cacf3b5100dec

/- 《江苏省人民代表大会常务委员会关于苏州市人民政府在苏州工业园规划区内土地审批权限的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4a8d0057f
苏州市人民政府在审批用地时应当根据十分珍惜和节约用地的原则，严格把关，并报省人民政府备案。

用地审批的两项要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127c4a8d0057f

def checkRule
    («按珍惜节约用地原则把关» : Bool)
    («已报省政府备案» : Bool) : Bool :=
  «按珍惜节约用地原则把关» && «已报省政府备案»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127c4a8d0057f

/- 《江苏省人民代表大会常务委员会关于限制开山采石的决定》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2620ced60989
开山采石企业不得超量开采。

禁止。主体为开山采石企业。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f2620ced60989

def checkRule
    («主体为开山采石企业» : Bool)
    («已确认适用» : Bool)
    («行为_超量开采» : Option Bool) : Option Bool :=
  if «主体为开山采石企业» && «已确认适用» then
    «行为_超量开采».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f2620ced60989

/- 《江苏省人民代表大会常务委员会关于高邮市菱塘回族乡代表名额另加百分之五的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce25e90e21
高邮市菱塘回族乡的人民代表大会代表名额另加百分之五。

菱塘回族乡代表名额增加比例。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ce25e90e21

def checkRule
    («增幅百分数» : Nat) : Bool :=
  decide («增幅百分数» = 5)

theorem checks :
    checkRule 4 = false ∧
    checkRule 5 = true ∧
    checkRule 6 = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ce25e90e21

/- 《江苏省价格条例》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9cd96d94bf9
本省行政区域内发生的价格行为及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817cbae2b2017cc9cd96d94bf9

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_发生的价格行为及其监督管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_发生的价格行为及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817cbae2b2017cc9cd96d94bf9

/- 《江苏省公安机关警务辅助人员管理条例》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175b5e7c5927419
本省行政区域内公安机关警务辅助人员的招聘、使用、监督和保障，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d430175b5e7c5927419

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_公安机关警务辅助人员的招聘、使用、监督和保障» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_公安机关警务辅助人员的招聘、使用、监督和保障»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081752b7d430175b5e7c5927419
