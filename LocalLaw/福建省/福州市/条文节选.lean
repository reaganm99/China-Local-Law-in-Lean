import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《关于在中国(福建)自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807af714989
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612807af714989

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612807af714989

/- 《福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601840df77a447486
统一规划、统一标准、统一监测、统一防治措施

闽江流域协同保护的四项措施。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081818364d9f601840df77a447486

def checkRule
    («统一规划» : Bool)
    («统一标准» : Bool)
    («统一监测» : Bool)
    («统一防治措施» : Bool) : Bool :=
  «统一规划» && «统一标准» && «统一监测» && «统一防治措施»

theorem checks :
    checkRule true true true true = true ∧
    checkRule false true true true = false ∧
    checkRule true false true true = false ∧
    checkRule true true false true = false ∧
    checkRule true true true false = false := by decide

end LocalLaw.Excerpts.Vff8081818364d9f601840df77a447486

/- 《福州市关于集会游行示威的若干规定》 · 原文第 78 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128109c7d50fe
本规定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128109c7d50fe

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128109c7d50fe

/- 《福州市城市道路建设与管理办法》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff28964063
本办法适用于本市行政区域内城市道路的规划、建设、养护、维修和路政管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ff28964063

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_城市道路的规划、建设、养护、维修和路政管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_城市道路的规划、建设、养护、维修和路政管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ff28964063

/- 《福州市气象探测环境和设施保护规定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128675a942619
在本市行政区域内气象探测环境和设施的保护，适用本规定。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128675a942619

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_气象探测环境和设施的保护» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_气象探测环境和设施的保护»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128675a942619

/- 《福州市河道采砂管理办法》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128640ca62303
本办法适用于福州市行政区域内的江河、溪流、湖泊范围内的采砂（包括吹砂、挖砂、采石、取土、淘金）管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128640ca62303

def checkRule
    («属于福州市行政区域内所指地域» : Bool)
    («属于所列对象或事项_江河、溪流、湖泊范围内的采砂（包括吹砂、挖砂、采石、取土、淘金）管理» : Bool) : Bool :=
  «属于福州市行政区域内所指地域» && «属于所列对象或事项_江河、溪流、湖泊范围内的采砂（包括吹砂、挖砂、采石、取土、淘金）管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128640ca62303

/- 《福州市法律援助条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe385b3f58
本条例适用于本市行政区域内的法律援助工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fe385b3f58

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_法律援助工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_法律援助工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fe385b3f58

/- 《福州市茉莉花茶保护规定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803125144b7
本市行政区域内用于制茶的茉莉花种植、茉莉花茶加工制作、茉莉花茶品牌保护等适用本规定。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612803125144b7

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_用于制茶的茉莉花种植、茉莉花茶加工制作、茉莉花茶品牌保护等» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_用于制茶的茉莉花种植、茉莉花茶加工制作、茉莉花茶品牌保护等»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612803125144b7

/- 《福州市荣誉市民称号授予条例》 · 原文第 59 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280272b2440c
各主管部门应当对申报材料进行核实。

行为要求。主体为各主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161280272b2440c

def checkRule
    («主体为各主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_对申报材料进行核实» : Option Bool) : Option Bool :=
  if «主体为各主管部门» && «已确认适用» then
    «行为_对申报材料进行核实»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161280272b2440c

/- 《福州市行政服务条例》 · 原文第 115 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f30aa4f90
行政服务部门应当向行政服务管理机构提出列入目录的行政服务事项。

行为要求。主体为行政服务部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161280f30aa4f90

def checkRule
    («主体为行政服务部门» : Bool)
    («已确认适用» : Bool)
    («行为_向行政服务管理机构提出列入目录的行政服务事项» : Option Bool) : Option Bool :=
  if «主体为行政服务部门» && «已确认适用» then
    «行为_向行政服务管理机构提出列入目录的行政服务事项»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161280f30aa4f90

/- 《福州市闽江河口湿地自然保护区管理办法》 · 原文第 116 行起
https://flk.npc.gov.cn/detail?id=ff808181844230ec018529f59d0801a7
相关主管部门应当在规定期限内对违法行为予以处罚，并将处理情况告知保护区管理机构。

行为要求。主体为相关主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181844230ec018529f59d0801a7

def checkRule
    («主体为相关主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_在规定期限内对违法行为予以处罚，并将处理情况告知保护区管理机构» : Option Bool) : Option Bool :=
  if «主体为相关主管部门» && «已确认适用» then
    «行为_在规定期限内对违法行为予以处罚，并将处理情况告知保护区管理机构»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181844230ec018529f59d0801a7
