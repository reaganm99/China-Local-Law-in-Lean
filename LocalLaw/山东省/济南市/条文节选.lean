import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《济南市人民代表大会常务委员会关于《济南市人民代表大会常务委员会讨论决定重大事项的规定》等八十件地方性法规适用的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979e017b26330
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V2c90e5bb692e8155016979e017b26330

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V2c90e5bb692e8155016979e017b26330

/- 《济南市客运出租汽车管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843b0f7b122359
本市行政区域内的客运出租汽车经营活动及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181842c27da01843b0f7b122359

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_客运出租汽车经营活动及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_客运出租汽车经营活动及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181842c27da01843b0f7b122359

/- 《济南市性病防治条例》 · 原文第 110 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285482f913fe
任何单位和个人不得歧视性病病人。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161285482f913fe

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_歧视性病病人» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_歧视性病病人».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161285482f913fe
