import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《安徽省人民代表大会代表视察办法》 · 原文第 56 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d56c10c19
被视察单位要如实反映情况，并听取代表的意见、建议。

工作要求。主体为被视察单位。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161284d56c10c19

def checkRule
    («主体为被视察单位» : Bool)
    («已确认适用» : Bool)
    («行为_如实反映情况，并听取代表的意见、建议» : Option Bool) : Option Bool :=
  if «主体为被视察单位» && «已确认适用» then
    «行为_如实反映情况，并听取代表的意见、建议»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161284d56c10c19

/- 《安徽省人民代表大会常务委员会关于安徽省耕地占用税适用税额的决定》 · 原文第 36 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdaf04a6b4e87
本决定自2019年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016cdaf04a6b4e87

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190901)

theorem checks :
    checkRule 20190831 = false ∧
    checkRule 20190901 = true ∧
    checkRule 20190902 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016cdaf04a6b4e87

/- 《安徽省全民健身条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843570902ce
本条例适用于本省行政区域内全民健身活动及其指导和监督工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612843570902ce

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_全民健身活动及其指导和监督工作» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_全民健身活动及其指导和监督工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612843570902ce

/- 《安徽省大气污染防治条例》 · 原文第 303 行起
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec004a352686d
任何单位和个人不得制造、销售、进口、使用污染物排放超过规定排放标准的机动车和船舶。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816eb1afb8016ec004a352686d

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_制造、销售、进口、使用污染物排放超过规定排放标准的机动车和船舶» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_制造、销售、进口、使用污染物排放超过规定排放标准的机动车和船舶».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816eb1afb8016ec004a352686d

/- 《安徽省实施《中华人民共和国军事设施保护法》若干规定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838e5e97863
各级人民政府和军事机关必须共同保护军事设施，维护国防利益。

行为要求。主体为各级人民政府和军事机关。仅核对“必须”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612838e5e97863

def checkRule
    («主体为各级人民政府和军事机关» : Bool)
    («已确认适用» : Bool)
    («行为_共同保护军事设施，维护国防利益» : Option Bool) : Option Bool :=
  if «主体为各级人民政府和军事机关» && «已确认适用» then
    «行为_共同保护军事设施，维护国防利益»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612838e5e97863

/- 《安徽省实施《中华人民共和国村民委员会组织法》办法》 · 原文第 62 行起
https://flk.npc.gov.cn/detail?id=ff8080817208270701724ff2f5c026d1
其他任何组织和个人不得指定、委派或者撤换村民代表。

禁止。主体为其他任何组织和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080817208270701724ff2f5c026d1

def checkRule
    («主体为其他任何组织和个人» : Bool)
    («已确认适用» : Bool)
    («行为_指定、委派或者撤换村民代表» : Option Bool) : Option Bool :=
  if «主体为其他任何组织和个人» && «已确认适用» then
    «行为_指定、委派或者撤换村民代表».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080817208270701724ff2f5c026d1

/- 《安徽省实施《中华人民共和国集会游行示威法》办法》 · 原文第 124 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d82cc7cff
本办法自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161283d82cc7cff

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161283d82cc7cff

/- 《安徽省实施宪法宣誓制度办法》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc6148e650707
单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》文本，右手举拳，诵读誓词。

单独宣誓的动作。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081817dc2b0a3017dc6148e650707

def checkRule
    («左手抚按宪法文本» : Bool)
    («右手举拳» : Bool)
    («诵读誓词» : Bool) : Bool :=
  «左手抚按宪法文本» && «右手举拳» && «诵读誓词»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.Vff8081817dc2b0a3017dc6148e650707

/- 《安徽省林木种子条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744a7a220d26
本条例适用于本省行政区域内从事林木品种选育和林木种子生产、经营、使用、管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818073c85f0180744a7a220d26

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事林木品种选育和林木种子生产、经营、使用、管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事林木品种选育和林木种子生产、经营、使用、管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818073c85f0180744a7a220d26

/- 《安徽省涉案财产价格鉴定条例》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a21357987
本条例适用于本省行政区域内涉案财产的价格鉴定。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161283a21357987

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_涉案财产的价格鉴定» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_涉案财产的价格鉴定»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161283a21357987

/- 《安徽省港口条例》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=ff8081818073c77c01807447e46f0c91
本条例适用于本省行政区域内港口规划、建设、维护、经营、管理及其相关活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818073c77c01807447e46f0c91

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_港口规划、建设、维护、经营、管理及其相关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_港口规划、建设、维护、经营、管理及其相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818073c77c01807447e46f0c91

/- 《安徽省皖南古民居保护条例》 · 原文第 137 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b3130132
本条例自1998年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612841b3130132

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 19980101)

theorem checks :
    checkRule 19971231 = false ∧
    checkRule 19980101 = true ∧
    checkRule 19980102 = true := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612841b3130132

/- 《安徽省社会治安综合治理条例》 · 原文第 36 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838f2ae7870
本省行政区域内的国家机关、武装力量、社会团体、企业事业单位和其他组织及公民，均适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612838f2ae7870

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_国家机关、武装力量、社会团体、企业事业单位和其他组织及公民» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_国家机关、武装力量、社会团体、企业事业单位和其他组织及公民»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612838f2ae7870

/- 《安徽省社会科学普及条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185609fa1a47e0b
本条例适用于本省行政区域内的社会科学普及活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181842c261c0185609fa1a47e0b

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_社会科学普及活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_社会科学普及活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181842c261c0185609fa1a47e0b

/- 《安徽省科学技术进步条例》 · 原文第 123 行起
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c22c2245700
高新技术企业应当按照国家有关规定提取一定比例的资金用于研究开发。

行为要求。主体为高新技术企业。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181813ca99901814c22c2245700

def checkRule
    («主体为高新技术企业» : Bool)
    («已确认适用» : Bool)
    («行为_按照国家有关规定提取一定比例的资金用于研究开发» : Option Bool) : Option Bool :=
  if «主体为高新技术企业» && «已确认适用» then
    «行为_按照国家有关规定提取一定比例的资金用于研究开发»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181813ca99901814c22c2245700

/- 《安徽省蚕种管理条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceac2d3d06aa
本条例适用于本省行政区域内从事蚕遗传资源保护、新品种选育和推广、蚕种生产经营和管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816ecb2302016eceac2d3d06aa

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事蚕遗传资源保护、新品种选育和推广、蚕种生产经营和管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事蚕遗传资源保护、新品种选育和推广、蚕种生产经营和管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816ecb2302016eceac2d3d06aa

/- 《安徽省高速公路管理条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836d9db765d
本条例适用于在本省行政区域内高速公路上通行的车辆、乘车人以及在高速公路管理范围内从事其他活动的单位和个人。

适用范围。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612836d9db765d

def checkRule
    («本省高速公路上通行的车辆或乘车人» : Bool)
    («高速公路管理范围内从事其他活动的单位或个人» : Bool) : Bool :=
  «本省高速公路上通行的车辆或乘车人» || «高速公路管理范围内从事其他活动的单位或个人»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612836d9db765d
