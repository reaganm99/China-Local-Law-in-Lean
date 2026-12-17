import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《河北省乡镇和街道综合行政执法条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906e6b5ea5b65
本省行政区域内的乡镇和街道综合行政执法及其监督管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808177e75f88017906e6b5ea5b65

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_乡镇和街道综合行政执法及其监督管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_乡镇和街道综合行政执法及其监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808177e75f88017906e6b5ea5b65

/- 《河北省人民代表大会常务委员会关于加强人民法院执行工作的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a72b41ac0889
各级财政部门应当加大执行救助资金支持力度，促进申请执行人生活严重困难、被执行人确无履行能力的案件得到妥善解决。

行为要求。主体为各级财政部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b9688824190168a72b41ac0889

def checkRule
    («主体为各级财政部门» : Bool)
    («已确认适用» : Bool)
    («行为_加大执行救助资金支持力度，促进申请执行人生活严重困难、被执行人确无履行能力的案件得到妥善解决» : Option Bool) : Option Bool :=
  if «主体为各级财政部门» && «已确认适用» then
    «行为_加大执行救助资金支持力度，促进申请执行人生活严重困难、被执行人确无履行能力的案件得到妥善解决»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b9688824190168a72b41ac0889

/- 《河北省人民代表大会常务委员会关于加强滦河流域水资源保护和管理的决定》 · 原文第 48 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2245533f79
县级以上人民政府及其有关部门应当建立健全公众参与和投诉举报制度，畅通渠道，方便公众监督，对投诉举报问题及时受理，依法调查处理。

行为要求。主体为县级以上人民政府及其有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d4301756e2245533f79

def checkRule
    («主体为县级以上人民政府及其有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_建立健全公众参与和投诉举报制度，畅通渠道，方便公众监督，对投诉举报问题及时受理，依法调查处理» : Option Bool) : Option Bool :=
  if «主体为县级以上人民政府及其有关部门» && «已确认适用» then
    «行为_建立健全公众参与和投诉举报制度，畅通渠道，方便公众监督，对投诉举报问题及时受理，依法调查处理»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081752b7d4301756e2245533f79

/- 《河北省人民代表大会常务委员会关于推进京津冀协同创新共同体建设的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca43549196e59
应当共同支持雄安新区创新发展，推动具有前瞻性的创新试点示范项目、北京非首都功能疏解项目在雄安新区落地，推动创新型、高成长性科技企业向雄安新区转移

支持雄安新区创新发展的两项工作。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081818c24e05b018ca43549196e59

def checkRule
    («推动所列项目落地» : Bool)
    («推动创新型高成长性科技企业转移» : Bool) : Bool :=
  «推动所列项目落地» && «推动创新型高成长性科技企业转移»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818c24e05b018ca43549196e59

/- 《河北省人民代表大会常务委员会关于河北省资源税适用税率、计征方式及免征减征办法的决定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff8080817467025c017467a8dfb801f2
本省地热、其他粘土、砂石、矿泉水、天热卤水、石灰岩实行从量计征；

从量计征的部分税目。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.Vff8080817467025c017467a8dfb801f2

def checkRule
    («地热» : Bool)
    («砂石» : Bool)
    («矿泉水» : Bool)
    («石灰岩» : Bool) : Bool :=
  «地热» || «砂石» || «矿泉水» || «石灰岩»

theorem checks :
    checkRule false false false false = false ∧
    checkRule true false false false = true ∧
    checkRule false true false false = true ∧
    checkRule false false true false = true ∧
    checkRule false false false true = true := by decide

end LocalLaw.Excerpts.Vff8080817467025c017467a8dfb801f2

/- 《河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安新区分院人事任免暂行办法》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168834ed0b1197d
二、河北省人民代表大会常务委员会根据省人民检察院检察长的提名，决定河北省人民检察院雄安新区分院检察长的任免。

雄安新区分院检察长任免程序。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5b9681cdbbd0168834ed0b1197d

def checkRule
    («省人民检察院检察长提名» : Bool)
    («省人大常委会决定» : Bool) : Bool :=
  «省人民检察院检察长提名» && «省人大常委会决定»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b9681cdbbd0168834ed0b1197d

/- 《河北省人民代表大会常务委员会关于省重大发展战略法制化的决定》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818917b594b
上级机关及其有关部门应当检查、督促下级机关及其有关部门对省重大发展战略的正确实施。

行为要求。主体为上级机关及其有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612818917b594b

def checkRule
    («主体为上级机关及其有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_检查、督促下级机关及其有关部门对省重大发展战略的正确实施» : Option Bool) : Option Bool :=
  if «主体为上级机关及其有关部门» && «已确认适用» then
    «行为_检查、督促下级机关及其有关部门对省重大发展战略的正确实施»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612818917b594b

/- 《河北省人民代表大会常务委员会关于确定廊坊等四个设区的市行使地方立法权的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280557cf46f5
廊坊市、保定市、邢台市、秦皇岛市人民代表大会及其常务委员会自2015年8月1日起，可以依法对城乡建设与管理、环境保护、历史文化保护等方面的事项制定地方性法规。

所列四市立法授权的起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161280557cf46f5

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20150801)

theorem checks :
    checkRule 20150731 = false ∧
    checkRule 20150801 = true ∧
    checkRule 20150802 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161280557cf46f5

/- 《河北省人民代表大会常务委员会关于确定张家口等第二批设区的市开始行使地方立法权的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b411f5c5e
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161281b411f5c5e

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161281b411f5c5e

/- 《河北省人民代表大会常务委员会关于落实纾困惠企政策、保护和激发市场主体活力的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175b64fbf39748a
省人民政府应当建立督查制度，进行监督检查。

行为要求。主体为省人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d430175b64fbf39748a

def checkRule
    («主体为省人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_建立督查制度，进行监督检查» : Option Bool) : Option Bool :=
  if «主体为省人民政府» && «已确认适用» then
    «行为_建立督查制度，进行监督检查»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081752b7d430175b64fbf39748a

/- 《河北省人民代表大会常务委员会关于贯彻实施《中华人民共和国行政处罚法》的决定》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879519e369e
地方性法规和规章以外的其他规范性文件不得设定行政处罚。

落入设定行政处罚禁令。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612879519e369e

def checkRule
    («属于其他规范性文件» : Bool)
    («不属于地方性法规或规章» : Bool)
    («设定行政处罚» : Bool) : Bool :=
  «属于其他规范性文件» && «不属于地方性法规或规章» && «设定行政处罚»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612879519e369e

/- 《河北省公路条例》 · 原文第 52 行起
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e054bd16c0d99
在本省行政区域内从事公路的规划、建设、养护、经营、使用、保护和管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e008c43017e054bd16c0d99

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事公路的规划、建设、养护、经营、使用、保护和管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事公路的规划、建设、养护、经营、使用、保护和管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e008c43017e054bd16c0d99
