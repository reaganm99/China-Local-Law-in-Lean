import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政审批和备案事项的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff808081736ba742017414f8bd346516
广州市人民政府及其各有关部门要认真做好有关行政审批和备案事项取消后的事中、事后监督管理工作，防止管理不力或管理缺失。

工作要求。主体为广州市人民政府及其各有关部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081736ba742017414f8bd346516

def checkRule
    («主体为广州市人民政府及其各有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_认真做好有关行政审批和备案事项取消后的事中、事后监督管理工作，防止管理不力或管理缺失» : Option Bool) : Option Bool :=
  if «主体为广州市人民政府及其各有关部门» && «已确认适用» then
    «行为_认真做好有关行政审批和备案事项取消后的事中、事后监督管理工作，防止管理不力或管理缺失»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081736ba742017414f8bd346516

/- 《广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287eab85391c
市人民政府及其各有关部门要认真做好有关行政许可事项取消以后的监督管理工作，防止出现管理脱节。

工作要求。主体为市人民政府及其各有关部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161287eab85391c

def checkRule
    («主体为市人民政府及其各有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_认真做好有关行政许可事项取消以后的监督管理工作，防止出现管理脱节» : Option Bool) : Option Bool :=
  if «主体为市人民政府及其各有关部门» && «已确认适用» then
    «行为_认真做好有关行政许可事项取消以后的监督管理工作，防止出现管理脱节»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161287eab85391c

/- 《广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项（第二批）的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287eb3983921
决定取消广州市地方性法规中的3项行政许可事项。

本批取消许可数量。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161287eb3983921

def checkRule
    («许可项数» : Nat) : Bool :=
  decide («许可项数» = 3)

theorem checks :
    checkRule 2 = false ∧
    checkRule 3 = true ∧
    checkRule 4 = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161287eb3983921

/- 《广州市增城经济技术开发区条例》 · 原文第 71 行起
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f94d809505ed
市人民政府有关部门应当通过现场指导、日常检查、随机抽查等方式，加强指导和监督。

行为要求。主体为市人民政府有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818187c29b500187f94d809505ed

def checkRule
    («主体为市人民政府有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_通过现场指导、日常检查、随机抽查等方式，加强指导和监督» : Option Bool) : Option Bool :=
  if «主体为市人民政府有关部门» && «已确认适用» then
    «行为_通过现场指导、日常检查、随机抽查等方式，加强指导和监督»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818187c29b500187f94d809505ed

/- 《广州市志愿服务规定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff80818186024df301860715cc0320f2
本规定适用于本市行政区域内开展的志愿服务以及与志愿服务有关的活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818186024df301860715cc0320f2

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_开展的志愿服务以及与志愿服务有关的活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_开展的志愿服务以及与志愿服务有关的活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818186024df301860715cc0320f2

/- 《广州市文明行为促进条例》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=ff808081749157b20174a02b03240702
本条例适用于本市行政区域内的文明行为促进工作及相关活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081749157b20174a02b03240702

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_文明行为促进工作及相关活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_文明行为促进工作及相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081749157b20174a02b03240702

/- 《广州市母乳喂养促进条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741fcafc7770f8
本条例适用于本市行政区域内母乳喂养促进活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081736bb19d01741fcafc7770f8

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_母乳喂养促进活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_母乳喂养促进活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081736bb19d01741fcafc7770f8

/- 《广州市水上治安管理条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855c8a61527
本市行政区域内的江、河水上的治安管理适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612855c8a61527

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_江、河水上的治安管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_江、河水上的治安管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612855c8a61527

/- 《广州市社会急救医疗管理条例》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=ff80818186548a900186733fe7a7020f
本条例适用于本市行政区域内的社会急救医疗活动及其监督管理工作，包括院前医疗急救和社会公众急救。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818186548a900186733fe7a7020f

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_社会急救医疗活动及其监督管理工作，包括院前医疗急救和社会公众急救» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_社会急救医疗活动及其监督管理工作，包括院前医疗急救和社会公众急救»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818186548a900186733fe7a7020f

/- 《广州市青年创新创业促进条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186071b644f2812
本条例适用于本市行政区域内青年创新创业活动及其相关管理、服务等工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818186024faf0186071b644f2812

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_青年创新创业活动及其相关管理、服务等工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_青年创新创业活动及其相关管理、服务等工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818186024faf0186071b644f2812
