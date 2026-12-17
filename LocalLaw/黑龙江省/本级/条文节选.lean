import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《黑龙江省人大常委会关于加强同省人民代表联系的规定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d02e700fff
省人大常委会组成人员要加强同省人民代表的联系。

工作要求。主体为省人大常委会组成人员。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d02e700fff

def checkRule
    («主体为省人大常委会组成人员» : Bool)
    («已确认适用» : Bool)
    («行为_加强同省人民代表的联系» : Option Bool) : Option Bool :=
  if «主体为省人大常委会组成人员» && «已确认适用» then
    «行为_加强同省人民代表的联系»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d02e700fff

/- 《黑龙江省人大常委会关于政府规章罚款限额的规定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d84a6b1740
对非经营活动中的违法行为设定罚款不得超过1000元。

非经营活动罚款设定上限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d84a6b1740

def checkRule
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ 1000)

theorem checks :
    checkRule 999 = true ∧
    checkRule 1000 = true ∧
    checkRule 1001 = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d84a6b1740

/- 《黑龙江省人民代表大会常务委员会关于加强老年人保健产品等消费领域消费者权益保护工作的决议》 · 原文第 91 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bdad8f35f2ede
移动通信企业应当以显著方式明示服务的种类、范围、资费标准和时限等内容。

行为要求。主体为移动通信企业。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b96a292396016bdad8f35f2ede

def checkRule
    («主体为移动通信企业» : Bool)
    («已确认适用» : Bool)
    («行为_以显著方式明示服务的种类、范围、资费标准和时限等内容» : Option Bool) : Option Bool :=
  if «主体为移动通信企业» && «已确认适用» then
    «行为_以显著方式明示服务的种类、范围、资费标准和时限等内容»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b96a292396016bdad8f35f2ede

/- 《黑龙江省人民代表大会常务委员会关于黑龙江省耕地占用税适用税额的决定》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d3e13b7b126a5
南岔县耕地占用税适用税额按17元/平方米执行。

南岔县耕地占用税单位税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016d3e13b7b126a5

def checkRule
    («每平方米税额分» : Nat) : Bool :=
  decide («每平方米税额分» = 1700)

theorem checks :
    checkRule 1699 = false ∧
    checkRule 1700 = true ∧
    checkRule 1701 = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016d3e13b7b126a5

/- 《黑龙江省人民代表大会常务委员会授予荣誉称号的规定》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce465d0e3e
撤销或停止荣誉称号，由原提请机关报请省人民代表大会常务委员会审议决定。

撤销或停止荣誉称号的程序。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ce465d0e3e

def checkRule
    («原提请机关报请» : Bool)
    («省人大常委会审议决定» : Bool) : Bool :=
  «原提请机关报请» && «省人大常委会审议决定»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ce465d0e3e

/- 《黑龙江省学校安全条例》 · 原文第 151 行起
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb24ec247a7d
普通高等学校应当将对新生的安全教育纳入一年级的必选课，并设置学分。

行为要求。主体为普通高等学校。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816eb1afb8016ebb24ec247a7d

def checkRule
    («主体为普通高等学校» : Bool)
    («已确认适用» : Bool)
    («行为_将对新生的安全教育纳入一年级的必选课，并设置学分» : Option Bool) : Option Bool :=
  if «主体为普通高等学校» && «已确认适用» then
    «行为_将对新生的安全教育纳入一年级的必选课，并设置学分»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816eb1afb8016ebb24ec247a7d

/- 《黑龙江省安全生产条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d0a0f75334e5
本省行政区域内生产经营单位的安全生产以及相关监督管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818364d9030183d0a0f75334e5

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_生产经营单位的安全生产以及相关监督管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_生产经营单位的安全生产以及相关监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818364d9030183d0a0f75334e5

/- 《黑龙江省村民委员会选举办法》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a46a5c30aee
本省辖区内村民委员会的换届选举工作适用本办法。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081736ba74201737a46a5c30aee

def checkRule
    («属于本省辖区内所指地域» : Bool)
    («属于所列对象或事项_村民委员会的换届选举工作» : Bool) : Bool :=
  «属于本省辖区内所指地域» && «属于所列对象或事项_村民委员会的换届选举工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081736ba74201737a46a5c30aee

/- 《黑龙江省法治宣传教育条例》 · 原文第 112 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164a1b0bc1602d4
政府负责法制工作的机构应当对执法人员进行培训和考核，提高执法人员法律素质。

行为要求。主体为政府负责法制工作的机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6200715a0164a1b0bc1602d4

def checkRule
    («主体为政府负责法制工作的机构» : Bool)
    («已确认适用» : Bool)
    («行为_对执法人员进行培训和考核，提高执法人员法律素质» : Option Bool) : Option Bool :=
  if «主体为政府负责法制工作的机构» && «已确认适用» then
    «行为_对执法人员进行培训和考核，提高执法人员法律素质»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6200715a0164a1b0bc1602d4

/- 《黑龙江省生活饮用水卫生监督管理条例》 · 原文第 261 行起
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d5c0d640e5e
被检查单位不得隐瞒或者拒绝。

禁止。主体为被检查单位。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816e7327db016e7d5c0d640e5e

def checkRule
    («主体为被检查单位» : Bool)
    («已确认适用» : Bool)
    («行为_隐瞒或者拒绝» : Option Bool) : Option Bool :=
  if «主体为被检查单位» && «已确认适用» then
    «行为_隐瞒或者拒绝».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816e7327db016e7d5c0d640e5e

/- 《黑龙江省罚没和扣押财物管理条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3d4ef65278e
本省行政区域内执法机关对罚没和扣押财物的管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818180e0a5d00180f3d4ef65278e

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_执法机关对罚没和扣押财物的管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_执法机关对罚没和扣押财物的管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818180e0a5d00180f3d4ef65278e

/- 《黑龙江省草原条例》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed49c90e13e63
在本省行政区域内从事草原保护、管理、建设和利用以及承包经营等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816ecb2302016ed49c90e13e63

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事草原保护、管理、建设和利用以及承包经营等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事草原保护、管理、建设和利用以及承包经营等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816ecb2302016ed49c90e13e63

/- 《黑龙江省计量条例》 · 原文第 91 行起
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d11bde1e6042b
任何单位和个人不得伪造、盗用、倒卖计量检定印、证。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817d0e9df5017d11bde1e6042b

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_伪造、盗用、倒卖计量检定印、证» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_伪造、盗用、倒卖计量检定印、证».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817d0e9df5017d11bde1e6042b
