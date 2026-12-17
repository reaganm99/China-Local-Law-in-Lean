import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《关于坚决贯彻落实社会稳定和长治久安总目标坚定维护民族团结坚决反对民族分裂的决议》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282187516350
自治区各级国家机关要高举法治的旗帜，认真履行宪法和法律赋予的神圣职责，依法严厉打击民族分裂势力、宗教极端势力和暴力恐怖势力，坚决维护宪法和法律的权威和尊严，维护民族团结和社会稳定大局。

工作要求。主体为自治区各级国家机关。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282187516350

def checkRule
    («主体为自治区各级国家机关» : Bool)
    («已确认适用» : Bool)
    («行为_高举法治的旗帜，认真履行宪法和法律赋予的神圣职责，依法严厉打击民族分裂势力、宗教极端势力和暴力恐怖势力，坚决维护宪法和法律的权威和尊严，维护民族团结和社会稳定大局» : Option Bool) : Option Bool :=
  if «主体为自治区各级国家机关» && «已确认适用» then
    «行为_高举法治的旗帜，认真履行宪法和法律赋予的神圣职责，依法严厉打击民族分裂势力、宗教极端势力和暴力恐怖势力，坚决维护宪法和法律的权威和尊严，维护民族团结和社会稳定大局»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282187516350

/- 《关于强化实施科技兴新  推进创新驱动发展的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa801388652c
必须坚持科技面向经济社会发展的导向，把科技进步与创新作为转变发展方式的重要支撑和产业结构调整的中心环节

科技进步与创新的两项作用。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa801388652c

def checkRule
    («转变发展方式的重要支撑» : Bool)
    («产业结构调整的中心环节» : Bool) : Bool :=
  «转变发展方式的重要支撑» && «产业结构调整的中心环节»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa801388652c

/- 《关于进一步加强民族团结维护社会稳定为新疆的开发建设创造更加良好的社会环境的决议》 · 原文第 39 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa7af524308b
各级国家机关工作人员要旗帜鲜明地站到反分裂斗争的第一线，切实发挥模范带头作用，为维护祖国统一和民族团结作出应有的贡献。

工作要求。主体为各级国家机关工作人员。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016daa7af524308b

def checkRule
    («主体为各级国家机关工作人员» : Bool)
    («已确认适用» : Bool)
    («行为_旗帜鲜明地站到反分裂斗争的第一线，切实发挥模范带头作用，为维护祖国统一和民族团结作出应有的贡献» : Option Bool) : Option Bool :=
  if «主体为各级国家机关工作人员» && «已确认适用» then
    «行为_旗帜鲜明地站到反分裂斗争的第一线，切实发挥模范带头作用，为维护祖国统一和民族团结作出应有的贡献»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016daa7af524308b

/- 《新疆维吾尔自治区人民代表大会常务委员会关于1980年在全区开展县级直接选举的决议》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da96e036d2ff4
上半年继续以试点为主，做好普遍实行的准备，下半年分期分批进行

县级直接选举的年度安排。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016da96e036d2ff4

def checkRule
    («上半年以试点为主» : Bool)
    («下半年分期分批进行» : Bool) : Bool :=
  «上半年以试点为主» && «下半年分期分批进行»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016da96e036d2ff4

/- 《新疆维吾尔自治区人民代表大会常务委员会关于依法严厉打击严重暴力犯罪，坚决维护民族团结和社会稳定的决议》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa78195e64fa
各级国家机关要进一步加大法制宣传教育力度，增强全社会的法律意识和法治观念，努力营造人人学法、懂法、自觉遵守法律的良好社会氛围。

工作要求。主体为各级国家机关。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa78195e64fa

def checkRule
    («主体为各级国家机关» : Bool)
    («已确认适用» : Bool)
    («行为_进一步加大法制宣传教育力度，增强全社会的法律意识和法治观念，努力营造人人学法、懂法、自觉遵守法律的良好社会氛围» : Option Bool) : Option Bool :=
  if «主体为各级国家机关» && «已确认适用» then
    «行为_进一步加大法制宣传教育力度，增强全社会的法律意识和法治观念，努力营造人人学法、懂法、自觉遵守法律的良好社会氛围»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa78195e64fa

/- 《新疆维吾尔自治区人民代表大会常务委员会关于全面使用维吾尔、哈萨克老文字的决议》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3232774f17f6
在自治区全面使用维吾尔、哈萨克老文字。

决议所列两种文字。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f3232774f17f6

def checkRule
    («使用维吾尔老文字» : Bool)
    («使用哈萨克老文字» : Bool) : Bool :=
  «使用维吾尔老文字» && «使用哈萨克老文字»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f3232774f17f6

/- 《新疆维吾尔自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d1521141c7d
各级人大代表要切实履行职责，联系和带领广大人民群众积极践行生态文明理念，使尊重自然、顺应自然、保护自然的生态文明理念深入人心。

工作要求。主体为各级人大代表。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd01678d1521141c7d

def checkRule
    («主体为各级人大代表» : Bool)
    («已确认适用» : Bool)
    («行为_切实履行职责，联系和带领广大人民群众积极践行生态文明理念，使尊重自然、顺应自然、保护自然的生态文明理念深入人心» : Option Bool) : Option Bool :=
  if «主体为各级人大代表» && «已确认适用» then
    «行为_切实履行职责，联系和带领广大人民群众积极践行生态文明理念，使尊重自然、顺应自然、保护自然的生态文明理念深入人心»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5bb65c68cfd01678d1521141c7d

/- 《新疆维吾尔自治区人民代表大会常务委员会关于加强经济立法工作的决议》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3222db5d17a9
自治区人民政府要组织有关部门积极开展调查论证，于明年5月底以前提出１９９３－１９９５年立法项目规划意见，报送自治区人大常委会。

工作要求。主体为自治区人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f3222db5d17a9

def checkRule
    («主体为自治区人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_组织有关部门积极开展调查论证，于明年5月底以前提出１９９３－１９９５年立法项目规划意见，报送自治区人大常委会» : Option Bool) : Option Bool :=
  if «主体为自治区人民政府» && «已确认适用» then
    «行为_组织有关部门积极开展调查论证，于明年5月底以前提出１９９３－１９９５年立法项目规划意见，报送自治区人大常委会»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f3222db5d17a9

/- 《新疆维吾尔自治区人民代表大会常务委员会关于加强自身建设做好人大工作的决定》 · 原文第 34 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32275a7d17bd
常务委员会要在贯彻依法治国方针，推进依法治区进程中发挥主导作用，努力把各项工作逐步纳入法制轨道。

工作要求。主体为常务委员会。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f32275a7d17bd

def checkRule
    («主体为常务委员会» : Bool)
    («已确认适用» : Bool)
    («行为_在贯彻依法治国方针，推进依法治区进程中发挥主导作用，努力把各项工作逐步纳入法制轨道» : Option Bool) : Option Bool :=
  if «主体为常务委员会» && «已确认适用» then
    «行为_在贯彻依法治国方针，推进依法治区进程中发挥主导作用，努力把各项工作逐步纳入法制轨道»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f32275a7d17bd

/- 《新疆维吾尔自治区人民代表大会常务委员会关于县、乡两级人民代表大会代表选举时间的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da98c96e46466
县、乡两级人民代表大会代表的选举，在1984年年底以前进行。

所列选举层级。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016da98c96e46466

def checkRule
    («县级» : Bool)
    («乡级» : Bool) : Bool :=
  «县级» || «乡级»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016da98c96e46466

/- 《新疆维吾尔自治区人民代表大会常务委员会关于坚决捍卫宪法和法律尊严依法严厉打击暴力恐怖犯罪的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa7efa826520
各级司法机关要坚决履行宪法和法律赋予的神圣职责，对暴力恐怖犯罪分子，依法快侦、快捕、快诉、快判，特别是对暴力恐怖团伙首要分子、骨干分子和累犯，坚决依法从重处罚。

工作要求。主体为各级司法机关。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa7efa826520

def checkRule
    («主体为各级司法机关» : Bool)
    («已确认适用» : Bool)
    («行为_坚决履行宪法和法律赋予的神圣职责，对暴力恐怖犯罪分子，依法快侦、快捕、快诉、快判，特别是对暴力恐怖团伙首要分子、骨干分子和累犯，坚决依法从重处罚» : Option Bool) : Option Bool :=
  if «主体为各级司法机关» && «已确认适用» then
    «行为_坚决履行宪法和法律赋予的神圣职责，对暴力恐怖犯罪分子，依法快侦、快捕、快诉、快判，特别是对暴力恐怖团伙首要分子、骨干分子和累犯，坚决依法从重处罚»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa7efa826520

/- 《新疆维吾尔自治区人民代表大会常务委员会关于批准自治区人民检察院设立三个派出机构的决议》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da99810313018
批准设立新疆维吾尔自治区牌楼农垦区人民检察院、新疆维吾尔自治区于田农垦区人民检察院、新疆维吾尔自治乌鲁木齐工矿区人民检察院，作为自治区人民检察院的派出机构，行使县级人民检察院的职权。

批准设立的派出机构。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016da99810313018

def checkRule
    («牌楼农垦区人民检察院» : Bool)
    («于田农垦区人民检察院» : Bool)
    («乌鲁木齐工矿区人民检察院» : Bool) : Bool :=
  «牌楼农垦区人民检察院» || «于田农垦区人民检察院» || «乌鲁木齐工矿区人民检察院»

theorem checks :
    checkRule false false false = false ∧
    checkRule true false false = true ∧
    checkRule false true false = true ∧
    checkRule false false true = true := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016da99810313018

/- 《新疆维吾尔自治区人民代表大会常务委员会关于批准设立阿克苏塔里木地区人民检察院的决议》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa81be596532
批准设立新疆维吾尔自治区阿克苏塔里木地区人民检察院的议案。根据《中华人民共和国人民检察院组织法》有关规定，自治区人大常委会决定：批准设立新疆维吾尔自治区阿克苏塔里木地区人民检察院，作为自治区人民检察院的派出机构,行使县级人民检察院的职权。

阿克苏塔里木地区人民检察院的定位。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa81be596532

def checkRule
    («自治区人民检察院的派出机构» : Bool)
    («行使县级人民检察院职权» : Bool) : Bool :=
  «自治区人民检察院的派出机构» && «行使县级人民检察院职权»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa81be596532

/- 《新疆维吾尔自治区人民代表大会常务委员会关于授权自治区人大常委会法制委员会承担地方性法规草案统一审议工作的决定》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa74605664f2
授权自治区人大常委会法制委员会承担地方性法规草案的统一审议工作，向常委会提出地方性法规草案审议结果的报告和草案修改稿。

统一审议后提交的两份材料。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa74605664f2

def checkRule
    («审议结果报告» : Bool)
    («草案修改稿» : Bool) : Bool :=
  «审议结果报告» && «草案修改稿»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa74605664f2

/- 《新疆维吾尔自治区人民代表大会常务委员会关于提高地方立法质量有关事项的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3236f212180e
地方性法规实施时间不到五年的，原则上不列入立法计划修改项目。

原则上不列入修改计划的年限条件。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f3236f212180e

def checkRule
    («已实施整年数» : Nat) : Bool :=
  decide («已实施整年数» < 5)

theorem checks :
    checkRule 4 = true ∧
    checkRule 5 = false ∧
    checkRule 6 = false := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f3236f212180e

/- 《新疆维吾尔自治区人民代表大会常务委员会关于深入学习贯彻落实中央、自治区党委重大决策部署，推进新疆跨越式发展和长治久安的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa81a6e430a1
各级国家机关、企事业单位要按照自治区党委的要求，组织全区各族干部群众认真学习、深刻领会

组织学习的主体范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016daa81a6e430a1

def checkRule
    («覆盖各级国家机关» : Bool)
    («覆盖企事业单位» : Bool) : Bool :=
  «覆盖各级国家机关» && «覆盖企事业单位»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016daa81a6e430a1

/- 《新疆维吾尔自治区人民代表大会常务委员会关于确定伊犁哈萨克自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3234e4541802
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f3234e4541802

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f3234e4541802

/- 《新疆维吾尔自治区人民代表大会常务委员会关于确定克拉玛依市、昌吉回族自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b4e1e30dd
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016daa8b4e1e30dd

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016daa8b4e1e30dd

/- 《新疆维吾尔自治区人民代表大会常务委员会关于确定博尔塔拉蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa84f33e6542
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa84f33e6542

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016daa84f33e6542

/- 《新疆维吾尔自治区人民代表大会常务委员会关于确定哈密市人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bb00d6eb1
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282bb00d6eb1

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282bb00d6eb1

/- 《新疆维吾尔自治区人民代表大会常务委员会关于确定巴音郭楞蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c54f637d1e76
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.Vff808081713927d10171c54f637d1e76

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.Vff808081713927d10171c54f637d1e76

/- 《新疆维吾尔自治区人民代表大会常务委员会关于紧紧围绕社会稳定和长治久安总目标  进一步发挥人大代表作用的决议》 · 原文第 51 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f322a9f7c17ce
基层生产一线的代表要主动学习掌握致富技能，在脱贫攻坚中发挥示范引领作用。

工作要求。主体为基层生产一线的代表。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f322a9f7c17ce

def checkRule
    («主体为基层生产一线的代表» : Bool)
    («已确认适用» : Bool)
    («行为_主动学习掌握致富技能，在脱贫攻坚中发挥示范引领作用» : Option Bool) : Option Bool :=
  if «主体为基层生产一线的代表» && «已确认适用» then
    «行为_主动学习掌握致富技能，在脱贫攻坚中发挥示范引领作用»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f322a9f7c17ce

/- 《新疆维吾尔自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bb2133dd42c34
一、现行地方性法规规定的行政机关职责和工作，《新疆维吾尔自治区机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016bb2133dd42c34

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

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016bb2133dd42c34

/- 《新疆维吾尔自治区人民代表大会常务委员会关于自治区资源税具体适用税率、计征方式及减免税办法的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a1fb18890412
砂石、其他粘土、天然卤水资源税实行从量计征。

从量计征的资源税目。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.Vff8081819150415e0191a1fb18890412

def checkRule
    («砂石» : Bool)
    («其他粘土» : Bool)
    («天然卤水» : Bool) : Bool :=
  «砂石» || «其他粘土» || «天然卤水»

theorem checks :
    checkRule false false false = false ∧
    checkRule true false false = true ∧
    checkRule false true false = true ∧
    checkRule false false true = true := by decide

end LocalLaw.Excerpts.Vff8081819150415e0191a1fb18890412

/- 《新疆维吾尔自治区人民代表大会常务委员会关于规章设定行政罚款处罚限额的规定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da99b45066487
非经营活动中违法行为设定行政罚款处罚，公民不得超过200元

公民非经营活动罚款设定上限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016da99b45066487

def checkRule
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ 200)

theorem checks :
    checkRule 199 = true ∧
    checkRule 200 = true ∧
    checkRule 201 = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016da99b45066487

/- 《新疆维吾尔自治区农村集体经济审计条例》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c5fb177630f
本条例适用于自治区行政区域内对农村集体经济组织及其所属单位和占有、使用农村集体经济组织资产的其他单位经济活动的审计监督。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016d7c5fb177630f

def checkRule
    («属于自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_对农村集体经济组织及其所属单位和占有、使用农村集体经济组织资产的其他单位经济活动的审计监督» : Bool) : Bool :=
  «属于自治区行政区域内所指地域» && «属于所列对象或事项_对农村集体经济组织及其所属单位和占有、使用农村集体经济组织资产的其他单位经济活动的审计监督»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016d7c5fb177630f

/- 《新疆维吾尔自治区实施《中华人民共和国残疾人保障法》办法》 · 原文第 70 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128735d7e3153
医疗卫生机构应当对新出生的残疾婴儿建立档案。

行为要求。主体为医疗卫生机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128735d7e3153

def checkRule
    («主体为医疗卫生机构» : Bool)
    («已确认适用» : Bool)
    («行为_对新出生的残疾婴儿建立档案» : Option Bool) : Option Bool :=
  if «主体为医疗卫生机构» && «已确认适用» then
    «行为_对新出生的残疾婴儿建立档案»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128735d7e3153

/- 《新疆维吾尔自治区电话和互联网用户真实身份信息登记管理条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282598b067ff
自治区范围内开展电话和互联网用户真实身份信息登记及其监督管理工作适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282598b067ff

def checkRule
    («属于自治区范围内所指地域» : Bool)
    («属于所列对象或事项_开展电话和互联网用户真实身份信息登记及其监督管理工作» : Bool) : Bool :=
  «属于自治区范围内所指地域» && «属于所列对象或事项_开展电话和互联网用户真实身份信息登记及其监督管理工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282598b067ff

/- 《新疆维吾尔自治区第五届人民代表大会第五次会议关于大会议案工作的决定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3210b4661762
自治区人民代表大会举行会议的时候，主席团、常务委员会、人民政府和代表(有三人以上附议，或者以代表团名义)，都可以提出议案。

代表提出议案。只判断会议期间代表提出议案的两种途径。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f3210b4661762

def checkRule
    («是否在会议期间» : Bool)
    («附议人数» : Nat)
    («是否以代表团名义» : Bool) : Bool :=
  decide («是否在会议期间» = true ∧ («附议人数» ≥ 3 ∨ «是否以代表团名义» = true))

theorem checks :
    checkRule true 3 false = true ∧
    checkRule true 2 false = false ∧
    checkRule true 0 true = true ∧
    checkRule false 3 true = false := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f3210b4661762

/- 《新疆维吾尔自治区第五届人民代表大会第五次会议关于新疆维吾尔自治区第六届人民代表大会代表名额和选举问题的决议》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da96b901d6457
人口特少的县、自治县，代表名额不得少于3人。

人口特少县和自治县的代表名额下限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016da96b901d6457

def checkRule
    («代表名额» : Nat) : Bool :=
  decide («代表名额» ≥ 3)

theorem checks :
    checkRule 2 = false ∧
    checkRule 3 = true ∧
    checkRule 4 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016da96b901d6457

/- 《新疆维吾尔自治区第六届人民代表大会第二次会议关于认真实施《中华人民共和国民族区域自治法》的决议》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da996be083011
大量培养少数民族的各级干部、各种专业人才和技术工人

决议中的人才培养对象。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016da996be083011

def checkRule
    («各级干部» : Bool)
    («各种专业人才» : Bool)
    («技术工人» : Bool) : Bool :=
  «各级干部» && «各种专业人才» && «技术工人»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016da996be083011

/- 《新疆维吾尔自治区第六届人民代表大会第六次会议关于代表提出议案及其审议程序的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f320af111174a
一个代表团或十名以上的代表联名

代表联名提出议案的人数门槛。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f320af111174a

def checkRule
    («联名代表人数» : Nat) : Bool :=
  decide («联名代表人数» ≥ 10)

theorem checks :
    checkRule 9 = false ∧
    checkRule 10 = true ∧
    checkRule 11 = true := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f320af111174a

/- 《新疆维吾尔自治区第六届人民代表大会第六次会议关于新疆维吾尔自治区第七届人民代表大会代表名额和选举问题的决议》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da9932c2d6478
自治区第七届人民代表大会代表名额为550人

第七届自治区代表名额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016da9932c2d6478

def checkRule
    («代表名额» : Nat) : Bool :=
  decide («代表名额» = 550)

theorem checks :
    checkRule 549 = false ∧
    checkRule 550 = true ∧
    checkRule 551 = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016da9932c2d6478

/- 《新疆维吾尔自治区第十二届人民代表大会常务委员会关于加强自身建设、提高工作水平的决定》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f320dfd0b1755
要加强对法律、法规实施情况的监督

实施情况监督的两类对象。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f320dfd0b1755

def checkRule
    («法律实施情况» : Bool)
    («法规实施情况» : Bool) : Bool :=
  «法律实施情况» && «法规实施情况»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f320dfd0b1755

/- 《新疆维吾尔自治区语言文字工作条例》 · 原文第 101 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288789573ee9
工作人员不得以不通晓来信来访者的语言文字为由，拒绝或者拖延服务。

禁止。主体为工作人员。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161288789573ee9

def checkRule
    («主体为工作人员» : Bool)
    («已确认适用» : Bool)
    («行为_以不通晓来信来访者的语言文字为由，拒绝或者拖延服务» : Option Bool) : Option Bool :=
  if «主体为工作人员» && «已确认适用» then
    «行为_以不通晓来信来访者的语言文字为由，拒绝或者拖延服务».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161288789573ee9

/- 《新疆维吾尔自治区非物质文化遗产保护条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71decdf02df6
本条例适用于自治区行政区域内非物质文化遗产的保护、传承、利用和管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016d71decdf02df6

def checkRule
    («属于自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_非物质文化遗产的保护、传承、利用和管理» : Bool) : Bool :=
  «属于自治区行政区域内所指地域» && «属于所列对象或事项_非物质文化遗产的保护、传承、利用和管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016d71decdf02df6
