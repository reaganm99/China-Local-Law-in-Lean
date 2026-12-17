import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《忻州市住宅物业管理条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f27aa960b1097
业主大会及其业主委员会应当依法履行自治管理职责，接受居（村）民委员会的指导。

行为要求。主体为业主大会及其业主委员会。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f27aa960b1097

def checkRule
    («主体为业主大会及其业主委员会» : Bool)
    («已确认适用» : Bool)
    («行为_依法履行自治管理职责，接受居（村）民委员会的指导» : Option Bool) : Option Bool :=
  if «主体为业主大会及其业主委员会» && «已确认适用» then
    «行为_依法履行自治管理职责，接受居（村）民委员会的指导»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f27aa960b1097

/- 《忻州市养犬管理条例》 · 原文第 151 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016998db85de68db
本条例自2019年5月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5bb692e8155016998db85de68db

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190501)

theorem checks :
    checkRule 20190430 = false ∧
    checkRule 20190501 = true ∧
    checkRule 20190502 = true := by decide

end LocalLaw.Excerpts.V2c90e5bb692e8155016998db85de68db

/- 《忻州市大气污染防治条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747aef1f3112e6
本条例适用于本市行政区域内大气污染防治及其监督管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808174681d4a01747aef1f3112e6

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_大气污染防治及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_大气污染防治及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808174681d4a01747aef1f3112e6

/- 《忻州市文明行为促进条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe53a696475d
本条例适用于本市行政区域内的文明行为促进工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816eea6bee016efe53a696475d

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_文明行为促进工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_文明行为促进工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816eea6bee016efe53a696475d

/- 《忻州市滹沱河流域生态修复与保护条例》 · 原文第 98 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e008b0fb9059a
任何单位和个人不得擅自变更水源涵养林地和天然草甸用途。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016e008b0fb9059a

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_擅自变更水源涵养林地和天然草甸用途» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_擅自变更水源涵养林地和天然草甸用途».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016e008b0fb9059a

/- 《忻州市电梯安全管理条例》 · 原文第 129 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfcbc07d10512
电梯维护保养单位不得将维护保养业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包。

禁止。主体为电梯维护保养单位。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016dfcbc07d10512

def checkRule
    («主体为电梯维护保养单位» : Bool)
    («已确认适用» : Bool)
    («行为_将维护保养业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包» : Option Bool) : Option Bool :=
  if «主体为电梯维护保养单位» && «已确认适用» then
    «行为_将维护保养业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016dfcbc07d10512
