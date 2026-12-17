import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282997936c71
南京市江北新区管理委员会（以下称新区管委会）是市人民政府派出机构，履行下列主要职责：（一）统筹协调江北新区改革发展和体制机制创新；

管委会第一项职责中的协调事项。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282997936c71

def checkRule
    («统筹协调新区改革发展» : Bool)
    («统筹协调体制机制创新» : Bool) : Bool :=
  «统筹协调新区改革发展» && «统筹协调体制机制创新»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282997936c71
