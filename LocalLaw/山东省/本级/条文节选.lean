import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《山东省中医药条例》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b825ee9a3caa
本条例适用于本省行政区域内的中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作以及监督管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd40176b825ee9a3caa

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作以及监督管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_中医药医疗、预防、保健、科研、教育、产业、文化、对外交流与合作以及监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd40176b825ee9a3caa

/- 《山东省乡村振兴促进条例》 · 原文第 50 行起
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13d763580b26
本条例适用于本省行政区域内的乡村振兴促进工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818179faa403017a13d763580b26

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_乡村振兴促进工作» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_乡村振兴促进工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818179faa403017a13d763580b26

/- 《山东省人大常委会关于对符合享受特殊贡献待遇条件的干部、工人提高退休费的执行意见》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddc4c21c8c
以上提高标准后的退休费，均不得超过本人的原工资。

退休费上限。以同一期间、同一单位的金额作比较。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ddc4c21c8c

def checkRule
    («原工资分» : Nat)
    («提高后退休费分» : Nat) : Bool :=
  decide («提高后退休费分» ≤ «原工资分»)

theorem checks :
    checkRule 100 99 = true ∧
    checkRule 100 100 = true ∧
    checkRule 100 101 = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ddc4c21c8c

/- 《山东省人民代表大会代表建议、批评和意见办理工作条例》 · 原文第 51 行起
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181939b63a90a19
承办单位应当坚持全心全意为人民服务的宗旨，尊重代表的权利，及时研究办理并答复代表。

行为要求。主体为承办单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081818180a2250181939b63a90a19

def checkRule
    («主体为承办单位» : Bool)
    («已确认适用» : Bool)
    («行为_坚持全心全意为人民服务的宗旨，尊重代表的权利，及时研究办理并答复代表» : Option Bool) : Option Bool :=
  if «主体为承办单位» && «已确认适用» then
    «行为_坚持全心全意为人民服务的宗旨，尊重代表的权利，及时研究办理并答复代表»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081818180a2250181939b63a90a19

/- 《山东省人民代表大会常务委员会人事任免办法》 · 原文第 54 行起
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181939222d508f9
提请省人民代表大会常务委员会任命的人员，应当符合法律规定的任职资格和条件。

提请任命的要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081818180a2250181939222d508f9

def checkRule
    («符合法定任职资格» : Bool)
    («符合法定任职条件» : Bool) : Bool :=
  «符合法定任职资格» && «符合法定任职条件»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818180a2250181939222d508f9

/- 《山东省人民代表大会常务委员会关于加强山东现代水网建设的决定》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4393ed21316
县级以上人民政府应当坚持以水定城、以水定地、以水定人、以水定产，建立健全水资源调查评价和用水统计调查制度，合理安排生活、生产、生态用水，统筹协调各行业用水需求，综合利用区域内各类水资源。

行为要求。主体为县级以上人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818182b5a31a0182c4393ed21316

def checkRule
    («主体为县级以上人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_坚持以水定城、以水定地、以水定人、以水定产，建立健全水资源调查评价和用水统计调查制度，合理安排生活、生产、生态用水，统筹协调各行业用水需求，综合利用区域内各类水资源» : Option Bool) : Option Bool :=
  if «主体为县级以上人民政府» && «已确认适用» then
    «行为_坚持以水定城、以水定地、以水定人、以水定产，建立健全水资源调查评价和用水统计调查制度，合理安排生活、生产、生态用水，统筹协调各行业用水需求，综合利用区域内各类水资源»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818182b5a31a0182c4393ed21316

/- 《山东省人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决议》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106c8cfa557b
全省各级检察机关应当积极适应以审判为中心的刑事诉讼制度改革，严格执行罪刑法定、疑罪从无、证据裁判原则和认罪认罚从宽制度、非法证据排除规则，从源头预防冤错案件，加强人权司法保障。

行为要求。主体为全省各级检察机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016e106c8cfa557b

def checkRule
    («主体为全省各级检察机关» : Bool)
    («已确认适用» : Bool)
    («行为_积极适应以审判为中心的刑事诉讼制度改革，严格执行罪刑法定、疑罪从无、证据裁判原则和认罪认罚从宽制度、非法证据排除规则，从源头预防冤错案件，加强人权司法保障» : Option Bool) : Option Bool :=
  if «主体为全省各级检察机关» && «已确认适用» then
    «行为_积极适应以审判为中心的刑事诉讼制度改革，严格执行罪刑法定、疑罪从无、证据裁判原则和认罪认罚从宽制度、非法证据排除规则，从源头预防冤错案件，加强人权司法保障»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016e106c8cfa557b

/- 《山东省人民代表大会常务委员会关于向中国（山东）自由贸易试验区和中国—上海合作组织地方经贸合作示范区下放部分行政权力事项的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d5d82570955
对未承接的行政权力事项，仍由省人民政府有关部门或者设区的市人民政府有关部门依法行使。

原部门继续行使的条件。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080817321d55601732d5d82570955

def checkRule
    («属于下放范围» : Bool)
    («尚未承接» : Bool) : Bool :=
  «属于下放范围» && «尚未承接»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080817321d55601732d5d82570955

/- 《山东省人民代表大会常务委员会关于山东省契税具体适用税率和免征或者减征办法的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13d947b00b89
契税税率为百分之三。

契税税率。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff80818179faa362017a13d947b00b89

def checkRule
    («税率百分数» : Nat) : Bool :=
  decide («税率百分数» = 3)

theorem checks :
    checkRule 2 = false ∧
    checkRule 3 = true ∧
    checkRule 4 = false := by decide

end LocalLaw.Excerpts.Vff80818179faa362017a13d947b00b89

/- 《山东省人民代表大会常务委员会关于山东省应税大气污染物水污染物具体适用税额和同一排放口征收环境保护税的应税污染物项目数的决定》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ebb86bbc
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612828ebb86bbc

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612828ebb86bbc

/- 《山东省人民代表大会常务委员会关于山东省机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016975d7c8655cb2
一、现行地方性法规规定的行政机关职责和工作，山东省机构改革方案和实施意见确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5b9692e8253016975d7c8655cb2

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

end LocalLaw.Excerpts.V2c90e5b9692e8253016975d7c8655cb2

/- 《山东省人民代表大会常务委员会关于山东省耕地占用税适用税额的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7414f204c6b
三、本决定自2019年9月1日起施行。

决定的起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016cd7414f204c6b

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190901)

theorem checks :
    checkRule 20190831 = false ∧
    checkRule 20190901 = true ∧
    checkRule 20190902 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016cd7414f204c6b

/- 《山东省人民代表大会常务委员会关于山东省资源税具体适用税率、计征方式和免征或者减征办法的决定》 · 原文第 61 行起
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d5a61740938
地热原矿从量计征1元/立方米

地热原矿单位税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff8080817321d55601732d5a61740938

def checkRule
    («每立方米税额分» : Nat) : Bool :=
  decide («每立方米税额分» = 100)

theorem checks :
    checkRule 99 = false ∧
    checkRule 100 = true ∧
    checkRule 101 = false := by decide

end LocalLaw.Excerpts.Vff8080817321d55601732d5a61740938

/- 《山东省人民代表大会常务委员会关于授权省及设区的市人民政府为保障国家重大外事活动筹备和举办工作规定临时性行政措施的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162d7549608397e
本决定自公布之日起施行，有效期限至2018年8月31日。

公布日至规定期限。只核对所列起止日，含首尾两日。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6200715a0162d7549608397e

def checkRule
    («公布日期» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布日期» ≤ «查询日期» ∧ «查询日期» ≤ 20180831)

theorem checks :
    checkRule 20180831 20180830 = false ∧
    checkRule 20180830 20180830 = true ∧
    checkRule 20180830 20180831 = true ∧
    checkRule 20180830 20180901 = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6200715a0162d7549608397e

/- 《山东省人民代表大会常务委员会关于预防和制止家庭暴力的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830ce2d745d
施暴人所在单位应当对施暴人进行批评教育，令其改正，并视情节轻重给予相应的处分。

行为要求。主体为施暴人所在单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612830ce2d745d

def checkRule
    («主体为施暴人所在单位» : Bool)
    («已确认适用» : Bool)
    («行为_对施暴人进行批评教育，令其改正，并视情节轻重给予相应的处分» : Option Bool) : Option Bool :=
  if «主体为施暴人所在单位» && «已确认适用» then
    «行为_对施暴人进行批评教育，令其改正，并视情节轻重给予相应的处分»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612830ce2d745d

/- 《山东省企业工资集体协商条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1185310c1
本省行政区域内的企业工资集体协商及其服务和管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d1185310c1

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_企业工资集体协商及其服务和管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_企业工资集体协商及其服务和管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d1185310c1

/- 《山东省内陆渔业管理条例》 · 原文第 186 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e89f0263
本条例自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612842e89f0263

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612842e89f0263

/- 《山东省地名管理条例》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8a580344985
本省行政区域内地名的命名、更名、使用、文化保护及其相关管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081819e48b44c019ed8a580344985

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_地名的命名、更名、使用、文化保护及其相关管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_地名的命名、更名、使用、文化保护及其相关管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081819e48b44c019ed8a580344985

/- 《山东省实施宪法宣誓制度办法》 · 原文第 63 行起
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181939e18250a42
本办法自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.Vff8081818180a2250181939e18250a42

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.Vff8081818180a2250181939e18250a42

/- 《山东省海洋环境保护条例》 · 原文第 51 行起
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed89c17e548e3
沿海各级人民政府应当根据国土空间规划，保护和科学合理地使用海域。

行为要求。主体为沿海各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081819e48b44c019ed89c17e548e3

def checkRule
    («主体为沿海各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_根据国土空间规划，保护和科学合理地使用海域» : Option Bool) : Option Bool :=
  if «主体为沿海各级人民政府» && «已确认适用» then
    «行为_根据国土空间规划，保护和科学合理地使用海域»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081819e48b44c019ed89c17e548e3

/- 《山东省渔业港口和渔业船舶管理条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8a0051e4930
在本省管辖范围内从事渔业港口建设、经营、管理和渔业船舶设计、修造、使用、管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081819e48b44c019ed8a0051e4930

def checkRule
    («属于本省管辖范围内所指地域» : Bool)
    («属于所列对象或事项_从事渔业港口建设、经营、管理和渔业船舶设计、修造、使用、管理等活动» : Bool) : Bool :=
  «属于本省管辖范围内所指地域» && «属于所列对象或事项_从事渔业港口建设、经营、管理和渔业船舶设计、修造、使用、管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081819e48b44c019ed8a0051e4930

/- 《山东省特种设备安全条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d5ba08b0
本省行政区域内特种设备生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测以及特种设备安全的监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127c7d5ba08b0

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_特种设备生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测以及特种设备安全的监督管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_特种设备生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测以及特种设备安全的监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127c7d5ba08b0

/- 《山东省突发事件应对条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d02ab10ffa
本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建、评估与考核等应对活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d02ab10ffa

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建、评估与考核等应对活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建、评估与考核等应对活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d02ab10ffa

/- 《山东省高速公路交通安全条例》 · 原文第 183 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838437377bd
交通运输部门和有关单位应当推行长途客车和旅游客车凌晨二时至五时停止运行或者接驳运输。

行为要求。主体为交通运输部门和有关单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612838437377bd

def checkRule
    («主体为交通运输部门和有关单位» : Bool)
    («已确认适用» : Bool)
    («行为_推行长途客车和旅游客车凌晨二时至五时停止运行或者接驳运输» : Option Bool) : Option Bool :=
  if «主体为交通运输部门和有关单位» && «已确认适用» then
    «行为_推行长途客车和旅游客车凌晨二时至五时停止运行或者接驳运输»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612838437377bd
