import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《福建省中医药条例》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816134ae1e043f
本条例适用于本省行政区域内的中医药事业发展以及相关监督管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818160c15201816134ae1e043f

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_中医药事业发展以及相关监督管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_中医药事业发展以及相关监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818160c15201816134ae1e043f

/- 《福建省人大代表大会常务委员会关于加强人民检察院对诉讼活动的法律监督工作的决定》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffcc1e4109
公安机关应当建立完善与人民检察院的信息通报制度，定期向人民检察院通报发案、立案、破案、撤案、刑事拘留、刑罚执行和监管情况，逐步实现刑事案件信息网络互联互通。

行为要求。主体为公安机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ffcc1e4109

def checkRule
    («主体为公安机关» : Bool)
    («已确认适用» : Bool)
    («行为_建立完善与人民检察院的信息通报制度，定期向人民检察院通报发案、立案、破案、撤案、刑事拘留、刑罚执行和监管情况，逐步实现刑事案件信息网络互联互通» : Option Bool) : Option Bool :=
  if «主体为公安机关» && «已确认适用» then
    «行为_建立完善与人民检察院的信息通报制度，定期向人民检察院通报发案、立案、破案、撤案、刑事拘留、刑罚执行和监管情况，逐步实现刑事案件信息网络互联互通»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ffcc1e4109

/- 《福建省人民代表大会关于促进海峡西岸经济区建设的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d6cb3616
全省各级国家机关要从科学执政、民主执政、依法执政的高度，按照《纲要》提出的指导思想、总体目标和主要任务，结合本地区本部门实际，准确定位，主动融入，求真务实，开拓创新，促进新一轮发展基本构想、基本思路、基本态势、基本格局的进一步形成，把我省社会主义各项事业推向前进。

工作要求。主体为全省各级国家机关。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f5d6cb3616

def checkRule
    («主体为全省各级国家机关» : Bool)
    («已确认适用» : Bool)
    («行为_从科学执政、民主执政、依法执政的高度，按照《纲要》提出的指导思想、总体目标和主要任务，结合本地区本部门实际，准确定位，主动融入，求真务实，开拓创新，促进新一轮发展基本构想、基本思路、基本态势、基本格局的进一步形成，把我省社会主义各项事业推向前进» : Option Bool) : Option Bool :=
  if «主体为全省各级国家机关» && «已确认适用» then
    «行为_从科学执政、民主执政、依法执政的高度，按照《纲要》提出的指导思想、总体目标和主要任务，结合本地区本部门实际，准确定位，主动融入，求真务实，开拓创新，促进新一轮发展基本构想、基本思路、基本态势、基本格局的进一步形成，把我省社会主义各项事业推向前进»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f5d6cb3616

/- 《福建省人民代表大会常务委员会关于依法全力做好新型冠状病毒肺炎疫情防控工作的决定》 · 原文第 65 行起
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c374d29105b3
任何单位和个人不得编造、传播有关疫情的虚假信息。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816fbc57c10170c374d29105b3

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_编造、传播有关疫情的虚假信息» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_编造、传播有关疫情的虚假信息».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816fbc57c10170c374d29105b3

/- 《福建省人民代表大会常务委员会关于促进生态文明建设的决定》 · 原文第 72 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df7ffed4428e
司法机关应当坚持公正司法，依法惩处破坏资源、污染环境的单位和个人。

行为要求。主体为司法机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba65c68cf70167df7ffed4428e

def checkRule
    («主体为司法机关» : Bool)
    («已确认适用» : Bool)
    («行为_坚持公正司法，依法惩处破坏资源、污染环境的单位和个人» : Option Bool) : Option Bool :=
  if «主体为司法机关» && «已确认适用» then
    «行为_坚持公正司法，依法惩处破坏资源、污染环境的单位和个人»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba65c68cf70167df7ffed4428e

/- 《福建省人民代表大会常务委员会关于停止执行本省地方性法规中若干行政许可事项有关规定的决定》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7ed74fe8
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161280f7ed74fe8

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161280f7ed74fe8

/- 《福建省人民代表大会常务委员会关于全面推进依法治省的决议》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128005b0641ab
全省各级人大及其常委会应当加强对宪法和法律法规实施情况的监督检查，维护宪法和法律权威。

行为要求。主体为全省各级人大及其常委会。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128005b0641ab

def checkRule
    («主体为全省各级人大及其常委会» : Bool)
    («已确认适用» : Bool)
    («行为_加强对宪法和法律法规实施情况的监督检查，维护宪法和法律权威» : Option Bool) : Option Bool :=
  if «主体为全省各级人大及其常委会» && «已确认适用» then
    «行为_加强对宪法和法律法规实施情况的监督检查，维护宪法和法律权威»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128005b0641ab

/- 《福建省人民代表大会常务委员会关于加强公共卫生工作的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128126d3152fe
各级人民政府应当广泛开展爱国卫生运动。

行为要求。主体为各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128126d3152fe

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_广泛开展爱国卫生运动» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_广泛开展爱国卫生运动»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128126d3152fe

/- 《福建省人民代表大会常务委员会关于加强法制宣传教育的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f08b763048
司法行政部门要抓好法制宣传教育规划的组织实施，协调、指导、检查法制宣传教育工作；

工作要求。主体为司法行政部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f08b763048

def checkRule
    («主体为司法行政部门» : Bool)
    («已确认适用» : Bool)
    («行为_抓好法制宣传教育规划的组织实施，协调、指导、检查法制宣传教育工作» : Option Bool) : Option Bool :=
  if «主体为司法行政部门» && «已确认适用» then
    «行为_抓好法制宣传教育规划的组织实施，协调、指导、检查法制宣传教育工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f08b763048

/- 《福建省人民代表大会常务委员会关于加强社会保障工作监督的决定》 · 原文第 59 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128775bc9354e
有关部门应当积极配合，并提供真实情况。

行为要求。主体为有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128775bc9354e

def checkRule
    («主体为有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_积极配合，并提供真实情况» : Option Bool) : Option Bool :=
  if «主体为有关部门» && «已确认适用» then
    «行为_积极配合，并提供真实情况»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128775bc9354e

/- 《福建省人民代表大会常务委员会关于加快推进平潭综合实验区开放开发的决定》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5566f3585
各级人民政府应当发挥各自优势，主动融入，主动对接，采取有效措施与实验区互动发展。

行为要求。主体为各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f5566f3585

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_发挥各自优势，主动融入，主动对接，采取有效措施与实验区互动发展» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_发挥各自优势，主动融入，主动对接，采取有效措施与实验区互动发展»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f5566f3585

/- 《福建省人民代表大会常务委员会关于厦门市人民代表大会及其常务委员会变更或修改原由省人大常委会通过的厦门经济特区单行经济法规的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb144c3bfd
在对原由省人大常委会审议通过的厦门经济特区单行经济法规进行变更或修改时，不必逐项报省人大常委会作出终止决定，自新法规生效之日起，原法规自行终止。

原单行经济法规自行终止。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fb144c3bfd

def checkRule
    («属于本决定所述法规变更或修改» : Bool)
    («新法规已经生效» : Bool) : Bool :=
  «属于本决定所述法规变更或修改» && «新法规已经生效»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fb144c3bfd

/- 《福建省人民代表大会常务委员会关于在中国(福建)自由贸易试验区暂时调整实施本省有关地方性法规规定的决定》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe26353f42
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fe26353f42

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fe26353f42

/- 《福建省人民代表大会常务委员会关于授权省及设区的市人民政府为保障重大国际性活动筹备和举办工作规定临时性行政措施的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eb1a8600e
本决定自公布之日起施行，期限至2017年9月30日。

公布日至规定期限。只核对所列起止日，含首尾两日。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161281eb1a8600e

def checkRule
    («公布日期» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布日期» ≤ «查询日期» ∧ «查询日期» ≤ 20170930)

theorem checks :
    checkRule 20170930 20170929 = false ∧
    checkRule 20170929 20170929 = true ∧
    checkRule 20170929 20170930 = true ∧
    checkRule 20170929 20171001 = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161281eb1a8600e

/- 《福建省人民代表大会常务委员会关于深入学习宣传和贯彻实施《中华人民共和国宪法》的决定》 · 原文第 55 行起
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016545ad144c02e8
各级领导干部和人大代表应当模范学习宣传和贯彻实施宪法。

行为要求。主体为各级领导干部和人大代表。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b964fa7f8c016545ad144c02e8

def checkRule
    («主体为各级领导干部和人大代表» : Bool)
    («已确认适用» : Bool)
    («行为_模范学习宣传和贯彻实施宪法» : Option Bool) : Option Bool :=
  if «主体为各级领导干部和人大代表» && «已确认适用» then
    «行为_模范学习宣传和贯彻实施宪法»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b964fa7f8c016545ad144c02e8

/- 《福建省人民代表大会常务委员会关于漳州等七个设区的市人民代表大会及其常务委员会开始制定地方性法规的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7091f377a
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f7091f377a

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f7091f377a

/- 《福建省人民代表大会常务委员会关于省人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166ce67608b0e30
一、现行地方性法规规定的行政机关职责和工作，《福建省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5ba65c68cf70166ce67608b0e30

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

end LocalLaw.Excerpts.V2c90e5ba65c68cf70166ce67608b0e30

/- 《福建省人民代表大会常务委员会关于设立福建省人民代表大会常务委员会平潭综合实验区工作委员会的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df832d56427d
设立福建省人民代表大会常务委员会平潭综合实验区工作委员会。

所设机构的归属与名称。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0167df832d56427d

def checkRule
    («隶属福建省人大常委会» : Bool)
    («名称为平潭综合实验区工作委员会» : Bool) : Bool :=
  «隶属福建省人大常委会» && «名称为平潭综合实验区工作委员会»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0167df832d56427d

/- 《福建省人民代表大会常务委员会关于设立福建省环卫工人节的决定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f77d483802
决定将每年10月26日定为福建省环卫工人节。

节日或纪念日。核对节选中指定的日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f77d483802

def checkRule
    («月份» : Nat)
    («日» : Nat) : Bool :=
  decide («月份» = 10 ∧ «日» = 26)

theorem checks :
    checkRule 10 26 = true ∧
    checkRule 10 25 = false ∧
    checkRule 9 26 = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f77d483802

/- 《福建省人民代表大会常务委员会关于进一步推进数字福建建设的决定》 · 原文第 61 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434db7a0c5de8
地方各级人民政府应当支持信息化技术研发，促进技术成果向现实生产力转化。

行为要求。主体为地方各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b96214c501016434db7a0c5de8

def checkRule
    («主体为地方各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_支持信息化技术研发，促进技术成果向现实生产力转化» : Option Bool) : Option Bool :=
  if «主体为地方各级人民政府» && «已确认适用» then
    «行为_支持信息化技术研发，促进技术成果向现实生产力转化»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b96214c501016434db7a0c5de8

/- 《福建省儿童乘坐机动车使用安全座椅的规定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2de6d3122f06
父母等监护人或者其他成年亲友携带不满四周岁儿童驾驶或者乘坐小型、微型载客汽车，应当在车辆后排规范使用儿童安全座椅，儿童因疾病或者其他身体原因无法使用的除外。

儿童安全座椅使用义务。判断后排规范使用义务是否触发。身体原因包含疾病。
-/
namespace LocalLaw.Excerpts.Vff80818179faa403017a2de6d3122f06

def checkRule
    («是否所列成人携带» : Bool)
    («是否小型或微型载客汽车» : Bool)
    («周岁» : Nat)
    («是否因身体原因无法使用» : Bool) : Bool :=
  decide («是否所列成人携带» = true ∧ «是否小型或微型载客汽车» = true ∧ «周岁» < 4 ∧ «是否因身体原因无法使用» = false)

theorem checks :
    checkRule true true 3 false = true ∧
    checkRule true true 4 false = false ∧
    checkRule true true 3 true = false ∧
    checkRule false true 3 false = false ∧
    checkRule true false 3 false = false := by decide

end LocalLaw.Excerpts.Vff80818179faa403017a2de6d3122f06

/- 《福建省公安机关警务辅助人员管理条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e5c9106c31
本省行政区域内公安机关警务辅助人员的招聘、履职、保障、管理和监督适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181844232f7018529e5c9106c31

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_公安机关警务辅助人员的招聘、履职、保障、管理和监督» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_公安机关警务辅助人员的招聘、履职、保障、管理和监督»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181844232f7018529e5c9106c31

/- 《福建省养老服务条例》 · 原文第 50 行起
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601840e32791676d3
本省行政区域内养老服务及其监督管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818364d9f601840e32791676d3

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_养老服务及其监督管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_养老服务及其监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818364d9f601840e32791676d3

/- 《福建省动物防疫条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f33569b713b7
本条例适用于本省行政区域内的动物防疫及其监督管理活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818182ee363f0182f33569b713b7

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_动物防疫及其监督管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_动物防疫及其监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818182ee363f0182f33569b713b7

/- 《福建省司法鉴定管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b0180461d1db317ed
本省行政区域内司法鉴定机构、司法鉴定人以及司法鉴定活动的监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817fd9859b0180461d1db317ed

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_司法鉴定机构、司法鉴定人以及司法鉴定活动的监督管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_司法鉴定机构、司法鉴定人以及司法鉴定活动的监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817fd9859b0180461d1db317ed

/- 《福建省大数据发展条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08aaeda51afc
本省行政区域内大数据发展及其相关活动适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e00906b017e08aaeda51afc

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_大数据发展及其相关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_大数据发展及其相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e00906b017e08aaeda51afc

/- 《福建省流动人口服务管理条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016df6b08e960158
本条例适用于本省行政区域内的流动人口的居住管理、公共服务和权益保障。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016df6b08e960158

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_流动人口的居住管理、公共服务和权益保障» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_流动人口的居住管理、公共服务和权益保障»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016df6b08e960158

/- 《福建省禁止中小学幼儿园学生携带手机进入课堂的规定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f34f8a501460
教育督导机构应当对学校手机管理情况进行监督。

行为要求。主体为教育督导机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818182ee363f0182f34f8a501460

def checkRule
    («主体为教育督导机构» : Bool)
    («已确认适用» : Bool)
    («行为_对学校手机管理情况进行监督» : Option Bool) : Option Bool :=
  if «主体为教育督导机构» && «已确认适用» then
    «行为_对学校手机管理情况进行监督»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818182ee363f0182f34f8a501460

/- 《福建省终身教育促进条例》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b2024337
本条例适用于本省行政区域内现代国民教育体系之外有组织的终身教育活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612801b2024337

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_现代国民教育体系之外有组织的终身教育活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_现代国民教育体系之外有组织的终身教育活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612801b2024337

/- 《福建省邮政条例》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=ff8081818160c5540181613041e504a9
在本省行政区域内从事邮政业规划、建设、服务、管理、监督等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818160c5540181613041e504a9

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事邮政业规划、建设、服务、管理、监督等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事邮政业规划、建设、服务、管理、监督等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818160c5540181613041e504a9

/- 《福建省铁路安全管理条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08adf0af1bc0
本省行政区域内铁路安全管理活动适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e008c43017e08adf0af1bc0

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_铁路安全管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_铁路安全管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e008c43017e08adf0af1bc0

/- 《福建省餐饮服务从业人员佩戴口罩的规定》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc383bd547ad
从事加工制作、传菜等接触直接入口食品工作的餐饮服务从业人员（以下简称从业人员），在工作时应当规范佩戴清洁的口罩。

工作时佩戴口罩的要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff80808177e75f880178fc383bd547ad

def checkRule
    («规范佩戴口罩» : Bool)
    («所戴口罩清洁» : Bool) : Bool :=
  «规范佩戴口罩» && «所戴口罩清洁»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808177e75f880178fc383bd547ad
