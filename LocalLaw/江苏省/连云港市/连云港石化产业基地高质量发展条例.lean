import Std

/- 《连云港石化产业基地高质量发展条例》
连云港市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港石化产业基地高质量发展条例»

/- 原文
第三十四条　市人民政府根据石化产业基地发展需要，按照应放尽放、权责一致的原则，将与石化产业基地高质量发展相关的经济管理、投资服务等权限依法赋予徐圩新区管理机构行使，并对承接工作进行指导、协调和监督。对于其他依法不能赋权且确有必要在徐圩新区办理的事项，有关部门和单位可以在徐圩政务服务中心设点办理。
徐圩新区管理机构应当按照规定向社会公布政务服务事项清单，及时动态调整，方便市场主体查询。
-/

/- 第一款的设点办理分支。其他事项依法不能赋权且确需在徐圩新区办理时，有关部门和单位可以在徐圩政务服务中心设点办理 -/
def servicePointEligible (cannotDelegate necessaryInNewArea : Bool) : Bool :=
  cannotDelegate && necessaryInNewArea

theorem delegableMatterFailsServicePointRule (necessaryInNewArea : Bool) :
    servicePointEligible false necessaryInNewArea = false := rfl

example : servicePointEligible true true = true := by decide
example : servicePointEligible true false = false := by decide

/- 原文
第四十条　鼓励和支持徐圩新区管理机构在现行法治框架内积极探索石化产业基地高质量发展的改革措施，落实容错纠错机制，对探索中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的，对有关单位和个人可以予以免责或者减轻责任。
-/

/- 改革探索的容错纠错。在法治框架内的探索发生失误或偏差、符合规定条件、勤勉尽责且未牟取私利时，可以免责或减轻责任 -/
def reformReliefEligible (lawfulExploration mistake deviation prescribed diligent privateGain : Bool) :
    Bool :=
  lawfulExploration && (mistake || deviation) && prescribed && diligent && !privateGain

theorem privateGainPrecludesReformRelief
    (lawfulExploration mistake deviation prescribed diligent : Bool) :
    reformReliefEligible lawfulExploration mistake deviation prescribed diligent true = false := by
  simp [reformReliefEligible]

example : reformReliefEligible true false true true true false = true := by decide
example : reformReliefEligible true true false true false false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港石化产业基地高质量发展条例»
