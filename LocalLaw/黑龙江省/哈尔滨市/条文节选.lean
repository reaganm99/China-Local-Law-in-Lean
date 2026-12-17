import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《哈尔滨市人大常委会关于《哈尔滨市城市规划条例》第七十七条使用问题的解释》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161d00793fa0868
2012年1月1日前，已经按照城乡规划主管部门核准的规划条件进行国有土地上房屋拆迁或者征收的项目；已经取得国有土地出让手续或者建设用地规划许可证的项目，在办理后续规划行政许可时，可适用《哈尔滨市城市规划管理条例》中有关日照间距的规定。

日照间距旧规可选条件。只判断办理后续规划许可时，原文所列的三种既有事实是否有一项在界日前发生。
-/
namespace LocalLaw.Excerpts.V2c90e5ba617a3f5b0161d00793fa0868

def checkRule
    («是否后续规划许可» : Bool)
    («是否界日前按核准条件拆迁或征收» : Bool)
    («是否界日前取得出让手续» : Bool)
    («是否界日前取得用地规划许可证» : Bool) : Bool :=
  decide («是否后续规划许可» = true ∧ («是否界日前按核准条件拆迁或征收» = true ∨ «是否界日前取得出让手续» = true ∨ «是否界日前取得用地规划许可证» = true))

theorem checks :
    checkRule true true false false = true ∧
    checkRule true false true false = true ∧
    checkRule true false false true = true ∧
    checkRule true false false false = false ∧
    checkRule false true true true = false := by decide

end LocalLaw.Excerpts.V2c90e5ba617a3f5b0161d00793fa0868

/- 《哈尔滨市人大常委会关于禁止燃放烟花爆竹的决定》 · 原文第 22 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9a9530d4784
一、本市下列区域禁止燃放烟花爆竹：（一）市区四环路围合区域（含四环路）、松浦镇四环外区域、利民开发区、哈尔滨经济技术开发区、机场路沿线区域（新发镇、新农镇、太平镇）；

禁放区域中的四处。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0167e9a9530d4784

def checkRule
    («市区四环路围合区域含四环路» : Bool)
    («松浦镇四环外区域» : Bool)
    («利民开发区» : Bool)
    («哈尔滨经济技术开发区» : Bool) : Bool :=
  «市区四环路围合区域含四环路» || «松浦镇四环外区域» || «利民开发区» || «哈尔滨经济技术开发区»

theorem checks :
    checkRule false false false false = false ∧
    checkRule true false false false = true ∧
    checkRule false true false false = true ∧
    checkRule false false true false = true ∧
    checkRule false false false true = true := by decide

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0167e9a9530d4784

/- 《哈尔滨市人民代表大会常务委员会关于机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b215b0e8c19e4
一、地方性法规规定的行政机关职责和工作，《哈尔滨市机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规尚未修改之前，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6a291f86016b215b0e8c19e4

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

end LocalLaw.Excerpts.V2c90e5bb6a291f86016b215b0e8c19e4

/- 《哈尔滨市机动车排气污染防治条例》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f14e42b023f
本市行政区域内的机动车排气污染防治适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081736ba74201736f14e42b023f

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_机动车排气污染防治» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_机动车排气污染防治»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081736ba74201736f14e42b023f

/- 《哈尔滨市燃煤污染防治条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b6a05d2597e
本市行政区域内燃煤污染防治，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d4301762b6a05d2597e

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_燃煤污染防治» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_燃煤污染防治»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081752b7d4301762b6a05d2597e

/- 《哈尔滨市节约用水条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128850b8d3d01
本条例适用于本市行政区域内的节约用水及其监督管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128850b8d3d01

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_节约用水及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_节约用水及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128850b8d3d01

/- 《哈尔滨市防止二手烟草烟雾危害条例》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b46a82558c2
本条例适用于本市市区内防止二手烟草烟雾危害。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d4301762b46a82558c2

def checkRule
    («属于本市市区内所指地域» : Bool)
    («属于所列对象或事项_防止二手烟草烟雾危害» : Bool) : Bool :=
  «属于本市市区内所指地域» && «属于所列对象或事项_防止二手烟草烟雾危害»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081752b7d4301762b46a82558c2
