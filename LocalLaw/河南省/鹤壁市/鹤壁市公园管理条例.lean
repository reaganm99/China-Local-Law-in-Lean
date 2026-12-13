import Std

/- 《鹤壁市公园管理条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2023-10-26，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市公园管理条例»

/- 原文
第十四条　公园内危险地带应当设置警示标牌、救生设施，非游泳区、防火区、禁烟区应当设置明显的禁止标志。
公园内应当按照规定配备消防设施，保证疏散通道、安全出口、消防车通道畅通。
公园内应当配备专职或者兼职的安全管理人员，组织安全检查，排查安全隐患。
-/

/- 公园禁烟区标识。在公园禁烟区设置明显的禁止标志。 -/
def noSmokingSignRequirementMet (smokeFreeZone obviousProhibitionSign : Bool) : Bool :=
  !smokeFreeZone || obviousProhibitionSign

theorem no_obvious_sign_in_smoke_free_zone :
    noSmokingSignRequirementMet true false = false := by rfl

example : noSmokingSignRequirementMet true true = true := by decide
example : noSmokingSignRequirementMet true false = false := by decide
example : noSmokingSignRequirementMet false false = true := by decide

/- 原文
第十五条　公园设置橱窗、标牌等公益性宣传设施应当符合下列要求，并征得县、区城市管理主管部门同意。
（一）与公园景观协调；
（二）占地面积不得超过规定标准；
（三）宣传内容积极健康，用字用语规范准确；
（四）设计、制作、安装符合行业技术规范和质量标准；
（五）法律、法规规定的其他要求。
-/

/- 公益性宣传设施设置条件。设置公益性宣传设施须符合列明的实体要求，并取得县、区城市管理主管部门同意。 -/
def publicDisplayRequirementsMet
    (landscapeFit footprintWithinLimit appropriateContent technicalCompliance
      otherLegalRequirements departmentConsent : Bool) : Bool :=
  departmentConsent && landscapeFit && footprintWithinLimit && appropriateContent &&
    technicalCompliance && otherLegalRequirements

theorem department_consent_required_for_display
    (landscapeFit footprintWithinLimit appropriateContent technicalCompliance
      otherLegalRequirements : Bool) :
    publicDisplayRequirementsMet landscapeFit footprintWithinLimit appropriateContent
      technicalCompliance otherLegalRequirements false = false := by rfl

example : publicDisplayRequirementsMet true true true true true true = true := by decide
example : publicDisplayRequirementsMet true false true true true true = false := by decide
example : publicDisplayRequirementsMet true true true true true false = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市公园管理条例»
