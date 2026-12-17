import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《吉木乃县萨吾尔山冰川水资源保护区域管理条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1d81e5201558
第三条在冰川水资源保护区域的生产、生活、建设、管理等活动必须遵守本条例。

适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080816f135f46016f1d81e5201558

def checkRule
    («冰川水资源保护区域内» : Bool)
    («生产生活建设管理等活动» : Bool) : Bool :=
  «冰川水资源保护区域内» && «生产生活建设管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816f135f46016f1d81e5201558

/- 《塔城市河流生态保护条例》 · 原文第 108 行起
https://flk.npc.gov.cn/detail?id=ff80818186024df301860c7f0b3c4c99
本条例自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.Vff80818186024df301860c7f0b3c4c99

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.Vff80818186024df301860c7f0b3c4c99
