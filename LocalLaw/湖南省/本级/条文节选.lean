import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《湖南省人民代表大会常务委员会关于深入学习宣传和贯彻实施《中华人民共和国宪法》的决议》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169333e70440c1a
各级人民政府要依法行政，持续推进简政放权、放管结合、优化服务，不断提高政府效能，严格规范执法，健全重大事项向同级人大常委会报告制度，努力建设法治政府。

工作要求。主体为各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba692e7f820169333e70440c1a

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_依法行政，持续推进简政放权、放管结合、优化服务，不断提高政府效能，严格规范执法，健全重大事项向同级人大常委会报告制度，努力建设法治政府» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_依法行政，持续推进简政放权、放管结合、优化服务，不断提高政府效能，严格规范执法，健全重大事项向同级人大常委会报告制度，努力建设法治政府»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba692e7f820169333e70440c1a

/- 《湖南省人民代表大会常务委员会关于省人民政府规章设定罚款限额的决定》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829b4f56c94
非经营活动中的违反行政管理秩序的行为设定罚款处罚，不得超过1000元

非经营活动罚款设定上限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612829b4f56c94

def checkRule
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ 1000)

theorem checks :
    checkRule 999 = true ∧
    checkRule 1000 = true ∧
    checkRule 1001 = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612829b4f56c94

/- 《湖南省人民代表大会常务委员会关于资源税具体适用税率等事项的决定》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688cf856b0801
本决定自2020年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd4017688cf856b0801

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20200901)

theorem checks :
    checkRule 20200831 = false ∧
    checkRule 20200901 = true ∧
    checkRule 20200902 = true := by decide

end LocalLaw.Excerpts.Vff80808175265dd4017688cf856b0801

/- 《湖南省人民代表大会常务委员会关于进一步加强人民法院执行工作的决议》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128195f025a35
应当做到事实清楚、证据确凿、程序合法、处理恰当；

执行工作所列四项要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128195f025a35

def checkRule
    («事实清楚» : Bool)
    («证据确凿» : Bool)
    («程序合法» : Bool)
    («处理恰当» : Bool) : Bool :=
  «事实清楚» && «证据确凿» && «程序合法» && «处理恰当»

theorem checks :
    checkRule true true true true = true ∧
    checkRule false true true true = false ∧
    checkRule true false true true = false ∧
    checkRule true true false true = false ∧
    checkRule true true true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128195f025a35

/- 《湖南省华侨捐赠若干规定》 · 原文第 32 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287171652f85
任何单位和个人不得强迫华侨捐赠。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161287171652f85

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_强迫华侨捐赠» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_强迫华侨捐赠».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161287171652f85

/- 《湖南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》 · 原文第 70 行起
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a11976225d172b
任何组织和个人不得以任何形式干涉或者阻碍代表依法执行代表职务。

禁止。主体为任何组织和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081819ff54a6401a11976225d172b

def checkRule
    («主体为任何组织和个人» : Bool)
    («已确认适用» : Bool)
    («行为_以任何形式干涉或者阻碍代表依法执行代表职务» : Option Bool) : Option Bool :=
  if «主体为任何组织和个人» && «已确认适用» then
    «行为_以任何形式干涉或者阻碍代表依法执行代表职务».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081819ff54a6401a11976225d172b

/- 《湖南省市政公用事业特许经营条例》 · 原文第 61 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f7f662da3
有关人民政府应当建立社会参与机制，保障公众对特许经营活动的有效监督。

行为要求。主体为有关人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161286f7f662da3

def checkRule
    («主体为有关人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_建立社会参与机制，保障公众对特许经营活动的有效监督» : Option Bool) : Option Bool :=
  if «主体为有关人民政府» && «已确认适用» then
    «行为_建立社会参与机制，保障公众对特许经营活动的有效监督»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161286f7f662da3

/- 《湖南省无线电管理条例》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1ad458e3f52
在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售、维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电安全保障和无线电监测，以及相关监督管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d430176b1ad458e3f52

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售、维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电安全保障和无线电监测，以及相关监督管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售、维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电安全保障和无线电监测，以及相关监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081752b7d430176b1ad458e3f52

/- 《湖南省村民委员会选举办法》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875df6633c3
村民委员会成员由选民以无记名投票方式直接选举产生。

村委会成员选举方式。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612875df6633c3

def checkRule
    («选民直接选举» : Bool)
    («无记名投票» : Bool) : Bool :=
  «选民直接选举» && «无记名投票»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612875df6633c3
