import Std

/- 《呼和浩特市大青山前坡生态保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2019-01-19，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大青山前坡生态保护条例»

/- 原文
第十八条　市人民政府和土默特左旗、新城区、回民区、赛罕区人民政府生态环境主管部门应当采取措施，加强大青山前坡生态保护区域内的饮用水水源地保护。依法划定畜禽养殖的禁养区和限养区并向社会公布。引导和鼓励发展生态农业，优化种植结构，推广植物病虫害综合防治和配方施肥技术，防止造成水体污染。
-/

/- 畜禽养殖禁养区和限养区。依法划定两类区域并向社会公布。 -/
def zoningMeasuresComplete (prohibitedZone restrictedZone publicNotice : Bool) : Bool :=
  prohibitedZone && restrictedZone && publicNotice

theorem publicationDoesNotReplaceRestrictedDesignation (prohibitedZone : Bool) :
    zoningMeasuresComplete prohibitedZone false true = false := by
  cases prohibitedZone <;> decide

example : zoningMeasuresComplete true true true = true := by decide
example : zoningMeasuresComplete true true false = false := by decide

/- 原文
第二十一条　土默特左旗、新城区、回民区、赛罕区人民政府以及市林业和草原、应急管理等主管部门，应当组织所辖区域内各单位、居民建立防火联防机制，制定防火公约，监督检查大青山前坡生态保护区域内的防火工作。
-/

/- 所辖区域的防火联防工作。有关政府和主管部门组织建立联防机制、制定公约并开展监督检查。 -/
def jointPreventionWorkComplete (jointMechanism agreement inspection : Bool) : Bool :=
  jointMechanism && agreement && inspection

theorem inspectionStillRequired (inspection : Bool) :
    jointPreventionWorkComplete true true inspection = inspection := by
  cases inspection <;> decide

example : jointPreventionWorkComplete true true true = true := by decide
example : jointPreventionWorkComplete true false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大青山前坡生态保护条例»
