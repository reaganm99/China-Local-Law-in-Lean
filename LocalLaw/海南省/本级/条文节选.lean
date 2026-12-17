import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《关于加快积压房地产产权确认工作的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2cbbf32ac
应从1999年10月1日起60日内依法办理有关产权登记手续。

自所列日期起的办理期限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f2cbbf32ac

def checkRule
    («期限日数» : Nat) : Bool :=
  decide («期限日数» = 60)

theorem checks :
    checkRule 59 = false ∧
    checkRule 60 = true ∧
    checkRule 61 = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f2cbbf32ac

/- 《海南省人民代表大会关于全面推进依法治省的决议》 · 原文第 53 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe0a9e3f22
必须深入学习邓小平民主法制理论、宪法和与工作职责相关的法律法规。

学习内容中的两项。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fe0a9e3f22

def checkRule
    («学习宪法» : Bool)
    («学习与工作职责相关的法律法规» : Bool) : Bool :=
  «学习宪法» && «学习与工作职责相关的法律法规»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fe0a9e3f22

/- 《海南省人民代表大会关于加强信用建设的决定》 · 原文第 66 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810663450c6
新闻出版部门应当组织编写简明、通俗的信用知识读物，紧密联系实际，普及信用知识。

行为要求。主体为新闻出版部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612810663450c6

def checkRule
    («主体为新闻出版部门» : Bool)
    («已确认适用» : Bool)
    («行为_组织编写简明、通俗的信用知识读物，紧密联系实际，普及信用知识» : Option Bool) : Option Bool :=
  if «主体为新闻出版部门» && «已确认适用» then
    «行为_组织编写简明、通俗的信用知识读物，紧密联系实际，普及信用知识»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612810663450c6

/- 《海南省人民代表大会关于建设生态省的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43c4d3450
各级人民政府要切实加强领导，采取有效措施，保证大纲贯彻实施。

工作要求。主体为各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f43c4d3450

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_切实加强领导，采取有效措施，保证大纲贯彻实施» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_切实加强领导，采取有效措施，保证大纲贯彻实施»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f43c4d3450

/- 《海南省人民代表大会关于推进海南国际旅游岛建设发展的决议》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f909a839b3
各级人民政府要在海南国际旅游岛建设发展中切实担负起具体组织实施的职责。

工作要求。主体为各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f909a839b3

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_在海南国际旅游岛建设发展中切实担负起具体组织实施的职责» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_在海南国际旅游岛建设发展中切实担负起具体组织实施的职责»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f909a839b3

/- 《海南省人民代表大会常务委员会关于三亚市开始制定地方性法规时间的决定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4cb6c34eb
三亚市人民代表大会及其常务委员会自2015年6月1日起开始制定地方性法规。

三亚市开始制定地方性法规。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f4cb6c34eb

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20150601)

theorem checks :
    checkRule 20150531 = false ∧
    checkRule 20150601 = true ∧
    checkRule 20150602 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f4cb6c34eb

/- 《海南省人民代表大会常务委员会关于三沙市开始制定地方性法规时间的决定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a0594640
三沙市人民代表大会及其常务委员会自2015年8月1日起开始制定地方性法规。

三沙市开始制定地方性法规。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612804a0594640

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20150801)

theorem checks :
    checkRule 20150731 = false ∧
    checkRule 20150801 = true ∧
    checkRule 20150802 = true := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612804a0594640

/- 《海南省人民代表大会常务委员会关于依法防控新型冠状病毒肺炎疫情 坚决打赢疫情防控阻击战的决定》 · 原文第 64 行起
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017065c9e6277075
任何单位和个人不得阻碍医疗机构、医务人员正常的诊疗和救治工作，对在疫情防控工作中侵犯医务人员安全、扰乱医疗秩序的违法犯罪行为，由公安机关采取措施依法处置；

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816fbc57c1017065c9e6277075

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_阻碍医疗机构、医务人员正常的诊疗和救治工作，对在疫情防控工作中侵犯医务人员安全、扰乱医疗秩序的违法犯罪行为，由公安机关采取措施依法处置» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_阻碍医疗机构、医务人员正常的诊疗和救治工作，对在疫情防控工作中侵犯医务人员安全、扰乱医疗秩序的违法犯罪行为，由公安机关采取措施依法处置».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816fbc57c1017065c9e6277075

/- 《海南省人民代表大会常务委员会关于加强人民检察院法律监督工作的决议》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee4d932e16
应当忠实履行宪法和法律赋予的法律监督职责，坚持党的事业至上、人民利益至上

法律监督工作的两项要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ee4d932e16

def checkRule
    («履行宪法和法律赋予的监督职责» : Bool)
    («坚持人民利益至上» : Bool) : Bool :=
  «履行宪法和法律赋予的监督职责» && «坚持人民利益至上»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ee4d932e16

/- 《海南省人民代表大会常务委员会关于加强全省人民法院执行工作的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeabf2db0
应当积极推行执行方式和执行管理体制改革，切实加强对执行工作的领导，充实执行力量，提高执行人员素质和执法水平

执行工作的两项改革。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127edeabf2db0

def checkRule
    («推行执行方式改革» : Bool)
    («推行执行管理体制改革» : Bool) : Bool :=
  «推行执行方式改革» && «推行执行管理体制改革»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127edeabf2db0

/- 《海南省人民代表大会常务委员会关于加强治理向企业乱收费、乱罚款和各种摊派，减轻企业税外负担的决定》 · 原文第 39 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbdc053cce
收费单位应当提供相关的文件、账簿、票据，接受政府指定的机构检审。

行为要求。主体为收费单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fbdc053cce

def checkRule
    («主体为收费单位» : Bool)
    («已确认适用» : Bool)
    («行为_提供相关的文件、账簿、票据，接受政府指定的机构检审» : Option Bool) : Option Bool :=
  if «主体为收费单位» && «已确认适用» then
    «行为_提供相关的文件、账簿、票据，接受政府指定的机构检审»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fbdc053cce

/- 《海南省人民代表大会常务委员会关于坚持科学发展、实现绿色崛起全面加快海南国际旅游岛建设的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128046d76460c
全省各级人民政府要切实担当起全面加快建设海南国际旅游岛的具体组织实施和服务保障职责。

工作要求。主体为全省各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128046d76460c

def checkRule
    («主体为全省各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_切实担当起全面加快建设海南国际旅游岛的具体组织实施和服务保障职责» : Option Bool) : Option Bool :=
  if «主体为全省各级人民政府» && «已确认适用» then
    «行为_切实担当起全面加快建设海南国际旅游岛的具体组织实施和服务保障职责»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128046d76460c

/- 《海南省人民代表大会常务委员会关于宣传、贯彻实施《中华人民共和国民族区域自治法》的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f798760ef
省人民政府要深入调查研究，广泛听取意见，依照新公布的民族区域自治法的精神尽快提出《海南省实施〈中华人民共和国民族区域自治法〉的若干规定》的修正案草案，尽早完成修订工作。

工作要求。主体为省人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161281f798760ef

def checkRule
    («主体为省人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_深入调查研究，广泛听取意见，依照新公布的民族区域自治法的精神尽快提出《海南省实施〈中华人民共和国民族区域自治法〉的若干规定》的修正案草案，尽早完成修订工作» : Option Bool) : Option Bool :=
  if «主体为省人民政府» && «已确认适用» then
    «行为_深入调查研究，广泛听取意见，依照新公布的民族区域自治法的精神尽快提出《海南省实施〈中华人民共和国民族区域自治法〉的若干规定》的修正案草案，尽早完成修订工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161281f798760ef

/- 《海南省人民代表大会常务委员会关于批准调整儋州市白蝶贝等自然保护区的决定》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa7c153b49
海南省第一届人民代表大会常务委员会第二十八次会议审议了海南省人民政府《关于提请审议调整儋州市白蝶贝等自然保护区的议案》，决定批准省人民政府在议案中提出的调整范围

自然保护区调整事项。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fa7c153b49

def checkRule
    («省政府提出调整范围» : Bool)
    («省人大常委会批准» : Bool) : Bool :=
  «省政府提出调整范围» && «省人大常委会批准»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fa7c153b49

/- 《海南省人民代表大会常务委员会关于推进海南农垦管理体制改革的决定》 · 原文第 53 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810335f5090
省人民政府应当统筹农垦与市、县、自治县土地利用总体规划。

行为要求。主体为省人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612810335f5090

def checkRule
    («主体为省人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_统筹农垦与市、县、自治县土地利用总体规划» : Option Bool) : Option Bool :=
  if «主体为省人民政府» && «已确认适用» then
    «行为_统筹农垦与市、县、自治县土地利用总体规划»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612810335f5090

/- 《海南省人民代表大会常务委员会关于海南省大气污染物和水污染物环境保护税适用税额的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d2676278
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612820d2676278

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612820d2676278

/- 《海南省人民代表大会常务委员会关于清理地方性法规、规章及行政执法机构的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280eefcc4f4b
行政机关不得以法律、法规和规章以外的其他规范性文件委托非行政机关的组织实施行政处罚。

禁止。主体为行政机关。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161280eefcc4f4b

def checkRule
    («主体为行政机关» : Bool)
    («已确认适用» : Bool)
    («行为_以法律、法规和规章以外的其他规范性文件委托非行政机关的组织实施行政处罚» : Option Bool) : Option Bool :=
  if «主体为行政机关» && «已确认适用» then
    «行为_以法律、法规和规章以外的其他规范性文件委托非行政机关的组织实施行政处罚».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161280eefcc4f4b

/- 《海南省人民代表大会常务委员会关于省人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689d1946670490
一、现行地方性法规规定的行政机关职责和工作，《海南省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5b96888241901689d1946670490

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

end LocalLaw.Excerpts.V2c90e5b96888241901689d1946670490

/- 《海南省人民代表大会常务委员会关于确定椰子树、黄花梨为“省树”，三角梅为“省花”的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fddf223ef3
决定确定椰子树、黄花梨为"省树"，三角梅为"省花"。

所列省树。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fddf223ef3

def checkRule
    («椰子树» : Bool)
    («黄花梨» : Bool) : Bool :=
  «椰子树» || «黄花梨»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fddf223ef3

/- 《海南省人民代表大会常务委员会关于设立“海南省环卫工人节”的决定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e295832186
决定从2003年起每年10月26日为"海南省环卫工人节"。

节日或纪念日。核对节选中指定的日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e295832186

def checkRule
    («年份» : Nat)
    («月份» : Nat)
    («日» : Nat) : Bool :=
  decide («年份» ≥ 2003 ∧ «月份» = 10 ∧ «日» = 26)

theorem checks :
    checkRule 2002 10 26 = false ∧
    checkRule 2003 10 26 = true ∧
    checkRule 2003 10 25 = false ∧
    checkRule 2003 9 26 = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e295832186

/- 《海南省人民代表大会常务委员会关于贯彻落实《海南国际旅游岛建设发展规划纲要》的决议》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef17b82eec
各级人大代表要在建设海南国际旅游岛的实践进程中发挥模范带头作用。

工作要求。主体为各级人大代表。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ef17b82eec

def checkRule
    («主体为各级人大代表» : Bool)
    («已确认适用» : Bool)
    («行为_在建设海南国际旅游岛的实践进程中发挥模范带头作用» : Option Bool) : Option Bool :=
  if «主体为各级人大代表» && «已确认适用» then
    «行为_在建设海南国际旅游岛的实践进程中发挥模范带头作用»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ef17b82eec

/- 《海南省实施《中华人民共和国老年人权益保障法》若干规定》 · 原文第 89 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d61f943c6
赡养人及其配偶和其他家庭成员不得虐待、遗弃老年人。

禁止。主体为赡养人及其配偶和其他家庭成员。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161288d61f943c6

def checkRule
    («主体为赡养人及其配偶和其他家庭成员» : Bool)
    («已确认适用» : Bool)
    («行为_虐待、遗弃老年人» : Option Bool) : Option Bool :=
  if «主体为赡养人及其配偶和其他家庭成员» && «已确认适用» then
    «行为_虐待、遗弃老年人».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161288d61f943c6

/- 《海南省归侨侨眷权益保护若干规定》 · 原文第 34 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286175852092
县级以上人民政府其他有关部门应当在各自职责范围内做好保护归侨、侨眷合法权益的工作。

行为要求。主体为县级以上人民政府其他有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161286175852092

def checkRule
    («主体为县级以上人民政府其他有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_在各自职责范围内做好保护归侨、侨眷合法权益的工作» : Option Bool) : Option Bool :=
  if «主体为县级以上人民政府其他有关部门» && «已确认适用» then
    «行为_在各自职责范围内做好保护归侨、侨眷合法权益的工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161286175852092

/- 《海南省海洋环境保护规定修正案（二）》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dab3c70f7
海洋工程建设项目单位应当对海洋环境进行科学调查，编制海洋环境影响报告书（表），并在建设项目开工前，报海洋行政主管部门审查批准。

行为要求。主体为海洋工程建设项目单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282dab3c70f7

def checkRule
    («主体为海洋工程建设项目单位» : Bool)
    («已确认适用» : Bool)
    («行为_对海洋环境进行科学调查，编制海洋环境影响报告书（表），并在建设项目开工前，报海洋行政主管部门审查批准» : Option Bool) : Option Bool :=
  if «主体为海洋工程建设项目单位» && «已确认适用» then
    «行为_对海洋环境进行科学调查，编制海洋环境影响报告书（表），并在建设项目开工前，报海洋行政主管部门审查批准»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282dab3c70f7

/- 《海南省电动自行车管理条例》 · 原文第 53 行起
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a501b740812b4
学校应当对学生加强电动自行车的交通安全教育，将其纳入法治宣传教育内容。

行为要求。主体为学校。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817a389105017a501b740812b4

def checkRule
    («主体为学校» : Bool)
    («已确认适用» : Bool)
    («行为_对学生加强电动自行车的交通安全教育，将其纳入法治宣传教育内容» : Option Bool) : Option Bool :=
  if «主体为学校» && «已确认适用» then
    «行为_对学生加强电动自行车的交通安全教育，将其纳入法治宣传教育内容»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817a389105017a501b740812b4

/- 《海南省见义勇为人员奖励和保障规定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d686767431c9
本规定适用于本省行政区域内见义勇为人员的奖励和保障。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818181cdceb30181d686767431c9

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_见义勇为人员的奖励和保障» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_见义勇为人员的奖励和保障»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818181cdceb30181d686767431c9
