import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a016812ed63d00165
收购单位应当如实记录幼鱼来源、种类、数量及加工利用等情况。

行为要求。主体为收购单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba67fb093a016812ed63d00165

def checkRule
    («主体为收购单位» : Bool)
    («已确认适用» : Bool)
    («行为_如实记录幼鱼来源、种类、数量及加工利用等情况» : Option Bool) : Option Bool :=
  if «主体为收购单位» && «已确认适用» then
    «行为_如实记录幼鱼来源、种类、数量及加工利用等情况»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba67fb093a016812ed63d00165

/- 《浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定》 · 原文第 53 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5b91435f3
有关部门和单位不得阻扰、延误改革创新政策措施的实施。

禁止。主体为有关部门和单位。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f5b91435f3

def checkRule
    («主体为有关部门和单位» : Bool)
    («已确认适用» : Bool)
    («行为_阻扰、延误改革创新政策措施的实施» : Option Bool) : Option Bool :=
  if «主体为有关部门和单位» && «已确认适用» then
    «行为_阻扰、延误改革创新政策措施的实施».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f5b91435f3

/- 《浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ad1a35e5
县级以上人民政府应当完善经济社会发展考核评价体系，把资源消耗、环境损害、生态效益等体现生态文明建设状况的指标纳入对下级人民政府的考核内容；

行为要求。主体为县级以上人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f5ad1a35e5

def checkRule
    («主体为县级以上人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_完善经济社会发展考核评价体系，把资源消耗、环境损害、生态效益等体现生态文明建设状况的指标纳入对下级人民政府的考核内容» : Option Bool) : Option Bool :=
  if «主体为县级以上人民政府» && «已确认适用» then
    «行为_完善经济社会发展考核评价体系，把资源消耗、环境损害、生态效益等体现生态文明建设状况的指标纳入对下级人民政府的考核内容»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f5ad1a35e5

/- 《浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定》 · 原文第 108 行起
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c501f48b1de6
各级人民政府应当支持、指导、帮助受影响的农户和经营者调整、转变生产经营活动，根据实际情况依法给予一定补偿。

行为要求。主体为各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081713927d10171c501f48b1de6

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_支持、指导、帮助受影响的农户和经营者调整、转变生产经营活动，根据实际情况依法给予一定补偿» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_支持、指导、帮助受影响的农户和经营者调整、转变生产经营活动，根据实际情况依法给予一定补偿»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081713927d10171c501f48b1de6

/- 《浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6638336bc
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f6638336bc

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f6638336bc

/- 《浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d22057056
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282d22057056

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282d22057056

/- 《浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f705d13776
本决定自2014年7月1日起施行。

决定的起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f705d13776

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20140701)

theorem checks :
    checkRule 20140630 = false ∧
    checkRule 20140701 = true ∧
    checkRule 20140702 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f705d13776

/- 《浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6722d36cd
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f6722d36cd

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f6722d36cd

/- 《浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6583f36ae
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f6583f36ae

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f6583f36ae

/- 《浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0d3757e4747
本决定自2019年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016cd0d3757e4747

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190901)

theorem checks :
    checkRule 20190831 = false ∧
    checkRule 20190901 = true ∧
    checkRule 20190902 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016cd0d3757e4747

/- 《浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f683a836e1
易受自然灾害危及人员应当服从当地人民政府及有关部门的统一指挥和安排，配合应急避险转移。

行为要求。主体为易受自然灾害危及人员。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f683a836e1

def checkRule
    («主体为易受自然灾害危及人员» : Bool)
    («已确认适用» : Bool)
    («行为_服从当地人民政府及有关部门的统一指挥和安排，配合应急避险转移» : Option Bool) : Option Bool :=
  if «主体为易受自然灾害危及人员» && «已确认适用» then
    «行为_服从当地人民政府及有关部门的统一指挥和安排，配合应急避险转移»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f683a836e1

/- 《浙江省农村生活污水处理设施管理条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e0203819f073f
本省行政区域内农村生活污水处理设施的建设改造、运行维护及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016e0203819f073f

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_农村生活污水处理设施的建设改造、运行维护及其监督管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_农村生活污水处理设施的建设改造、运行维护及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016e0203819f073f

/- 《浙江省各级人民代表大会常务委员会规范性文件备案审查条例》 · 原文第 313 行起
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197202075af17de
有关机关应当按照各自职责和信息数据共享、开放、利用的要求，参与数据库建设和维护。

行为要求。主体为有关机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181971b86bf0197202075af17de

def checkRule
    («主体为有关机关» : Bool)
    («已确认适用» : Bool)
    («行为_按照各自职责和信息数据共享、开放、利用的要求，参与数据库建设和维护» : Option Bool) : Option Bool :=
  if «主体为有关机关» && «已确认适用» then
    «行为_按照各自职责和信息数据共享、开放、利用的要求，参与数据库建设和维护»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181971b86bf0197202075af17de

/- 《浙江省土壤污染防治条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06531428c1c50
本条例适用于本省行政区域内的土壤污染防治以及相关活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081819ff541ea01a06531428c1c50

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_土壤污染防治以及相关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_土壤污染防治以及相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081819ff541ea01a06531428c1c50

/- 《浙江省无人驾驶航空器公共安全管理规定》 · 原文第 63 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc775c3034a
民用航空主管部门应当为无人驾驶航空器所有者登记提供便利。

行为要求。主体为民用航空主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016a4cc775c3034a

def checkRule
    («主体为民用航空主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_为无人驾驶航空器所有者登记提供便利» : Option Bool) : Option Bool :=
  if «主体为民用航空主管部门» && «已确认适用» then
    «行为_为无人驾驶航空器所有者登记提供便利»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016a4cc775c3034a

/- 《浙江省测绘地理信息条例》 · 原文第 261 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4cbd078202f4
省测绘地理信息主管部门应当组织编制并及时向社会公布全省测绘成果目录。

行为要求。主体为省测绘地理信息主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6a291f86016a4cbd078202f4

def checkRule
    («主体为省测绘地理信息主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_组织编制并及时向社会公布全省测绘成果目录» : Option Bool) : Option Bool :=
  if «主体为省测绘地理信息主管部门» && «已确认适用» then
    «行为_组织编制并及时向社会公布全省测绘成果目录»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5bb6a291f86016a4cbd078202f4
