import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《陕西省人民代表大会代表建议、批评和意见办理的规定》 · 原文第 94 行起
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a3dd9006b66
参加联名的代表应当确认代表建议、批评和意见的内容能够真实表达自己的意愿。

行为要求。主体为参加联名的代表。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808177e75f8801784a3dd9006b66

def checkRule
    («主体为参加联名的代表» : Bool)
    («已确认适用» : Bool)
    («行为_确认代表建议、批评和意见的内容能够真实表达自己的意愿» : Option Bool) : Option Bool :=
  if «主体为参加联名的代表» && «已确认适用» then
    «行为_确认代表建议、批评和意见的内容能够真实表达自己的意愿»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808177e75f8801784a3dd9006b66

/- 《陕西省人民代表大会常务委员会关于修改<陕西省实施中华人民共和国环境保护法办法>等八部地方性法规的决定》 · 原文第 206 行起
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35365d12933
县级以上生态环境行政主管部门应当定期向本级人民政府报告本行政区域内水环境质量状况，并向社会公布。

行为要求。主体为县级以上生态环境行政主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081736ba7420173c35365d12933

def checkRule
    («主体为县级以上生态环境行政主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_定期向本级人民政府报告本行政区域内水环境质量状况，并向社会公布» : Option Bool) : Option Bool :=
  if «主体为县级以上生态环境行政主管部门» && «已确认适用» then
    «行为_定期向本级人民政府报告本行政区域内水环境质量状况，并向社会公布»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081736ba7420173c35365d12933

/- 《陕西省人民代表大会常务委员会关于贯彻实施《中华人民共和国行政处罚法》的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb9d8a0bee
行政执法人员未经培训合格的，不得从事行政处罚工作。

行政处罚工作禁限条件。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127cb9d8a0bee

def checkRule
    («行政执法人员» : Bool)
    («未经培训合格» : Bool) : Bool :=
  «行政执法人员» && «未经培训合格»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127cb9d8a0bee

/- 《陕西省县乡两级人民代表大会代表选举实施细则》 · 原文第 219 行起
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79e4e70a5dca
选举委员会和其他任何机关不得调换或者增减。

禁止。主体为选举委员会和其他任何机关。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817f3b2e8d017f79e4e70a5dca

def checkRule
    («主体为选举委员会和其他任何机关» : Bool)
    («已确认适用» : Bool)
    («行为_调换或者增减» : Option Bool) : Option Bool :=
  if «主体为选举委员会和其他任何机关» && «已确认适用» then
    «行为_调换或者增减».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817f3b2e8d017f79e4e70a5dca

/- 《陕西省文物保护条例》 · 原文第 51 行起
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434ca62ec0082
本条例适用于本省行政区域内的文物保护工作及其相关活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081736bb19d017434ca62ec0082

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_文物保护工作及其相关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_文物保护工作及其相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081736bb19d017434ca62ec0082

/- 《陕西省民族工作条例》 · 原文第 181 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4b55f13bc
民族幼儿园和民族学校应当开展民族政策、民族团结和民族常识的教育。

行为要求。主体为民族幼儿园和民族学校。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d4b55f13bc

def checkRule
    («主体为民族幼儿园和民族学校» : Bool)
    («已确认适用» : Bool)
    («行为_开展民族政策、民族团结和民族常识的教育» : Option Bool) : Option Bool :=
  if «主体为民族幼儿园和民族学校» && «已确认适用» then
    «行为_开展民族政策、民族团结和民族常识的教育»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d4b55f13bc

/- 《陕西省革命文物保护利用条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b69c4223b80
本条例适用于本省行政区域内革命文物的调查认定、保护管理、传承利用以及相关工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818186024df301860b69c4223b80

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_革命文物的调查认定、保护管理、传承利用以及相关工作» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_革命文物的调查认定、保护管理、传承利用以及相关工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818186024df301860b69c4223b80
