import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《辽宁省公共卫生应急管理条例》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0996b40120ba
本省行政区域内公共卫生社会治理，以及公共卫生事件预防与应急准备、监测预警、应急处置、医疗救治、保障监督、大数据应用等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e008c43017e0996b40120ba

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_公共卫生社会治理，以及公共卫生事件预防与应急准备、监测预警、应急处置、医疗救治、保障监督、大数据应用等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_公共卫生社会治理，以及公共卫生事件预防与应急准备、监测预警、应急处置、医疗救治、保障监督、大数据应用等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e008c43017e0996b40120ba

/- 《辽宁省契税具体适用税率的调整方案》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184eb97169551af
我省契税适用税率为3%。

契税税率。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff808181844230ec0184eb97169551af

def checkRule
    («税率百分数» : Nat) : Bool :=
  decide («税率百分数» = 3)

theorem checks :
    checkRule 2 = false ∧
    checkRule 3 = true ∧
    checkRule 4 = false := by decide

end LocalLaw.Excerpts.Vff808181844230ec0184eb97169551af

/- 《辽宁省实施《中华人民共和国森林法》办法》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08f795e025a
任何单位和个人不得侵犯承包造林、营林单位和个人依法享有的经营自主权和其他合法权益。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816eb1afb8016ec08f795e025a

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_侵犯承包造林、营林单位和个人依法享有的经营自主权和其他合法权益» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_侵犯承包造林、营林单位和个人依法享有的经营自主权和其他合法权益».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816eb1afb8016ec08f795e025a

/- 《辽宁省实施契税法授权事项的方案》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c306822df2c2b
税务机关应当与自然资源、住房城乡建设等相关部门加强联系，建立契税涉税信息共享和工作配合机制。

行为要求。主体为税务机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817c26c71c017c306822df2c2b

def checkRule
    («主体为税务机关» : Bool)
    («已确认适用» : Bool)
    («行为_与自然资源、住房城乡建设等相关部门加强联系，建立契税涉税信息共享和工作配合机制» : Option Bool) : Option Bool :=
  if «主体为税务机关» && «已确认适用» then
    «行为_与自然资源、住房城乡建设等相关部门加强联系，建立契税涉税信息共享和工作配合机制»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817c26c71c017c306822df2c2b

/- 《辽宁省渔业管理条例》 · 原文第 91 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ae94b61631364
渔船所有者应当依法向渔船检验机构申请检验。

行为要求。主体为渔船所有者。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6a291f86016ae94b61631364

def checkRule
    («主体为渔船所有者» : Bool)
    («已确认适用» : Bool)
    («行为_依法向渔船检验机构申请检验» : Option Bool) : Option Bool :=
  if «主体为渔船所有者» && «已确认适用» then
    «行为_依法向渔船检验机构申请检验»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5bb6a291f86016ae94b61631364

/- 《辽宁省港口管理规定》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da693da2d73
在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，适用本规定。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818225814401825da693da2d73

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事港口规划、建设、维护、经营、管理及其相关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事港口规划、建设、维护、经营、管理及其相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818225814401825da693da2d73

/- 《辽宁省统计管理条例》 · 原文第 99 行起
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae7e62059f5
城市居民委员会和农村村民委员会应当有固定人员，从事统计工作。

行为要求。主体为城市居民委员会和农村村民委员会。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808171e9e18101723ae7e62059f5

def checkRule
    («主体为城市居民委员会和农村村民委员会» : Bool)
    («已确认适用» : Bool)
    («行为_有固定人员，从事统计工作» : Option Bool) : Option Bool :=
  if «主体为城市居民委员会和农村村民委员会» && «已确认适用» then
    «行为_有固定人员，从事统计工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808171e9e18101723ae7e62059f5
