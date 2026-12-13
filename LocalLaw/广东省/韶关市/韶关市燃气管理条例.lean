import Std

/- 《韶关市燃气管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2025-12-11，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市燃气管理条例»

/- 原文
第十五条　燃气经营者应当履行下列燃气设施运营安全责任：
（一）建设燃气应急储备设施，按要求储备燃气，定期对燃气储存设施、充装设备、燃气管道进行安全检查；
（二）定期对用户的燃气计量装置、燃气管道及其附属设施、燃气器具的使用情况进行安全检查；
（三）定期对本单位经营管理的燃气设施进行安全评估，并报燃气主管部门备案；
（四）建立健全燃气设施运营档案；
（五）法律法规规定的其他燃气设施安全保护责任。
-/

/- 第三项规定的安全评估备案手续。只刻画向燃气主管部门备案的程序要求。以评估报告已报送及报送机关为输入。 -/
def meetsAssessmentFilingDuty (reportSubmitted toGasAuthority : Bool) : Bool :=
  reportSubmitted && toGasAuthority

theorem filingFailsWithWrongRecipient :
    meetsAssessmentFilingDuty true false = false := rfl

example : meetsAssessmentFilingDuty true true = true := rfl
example : meetsAssessmentFilingDuty false true = false := rfl

end LocalLaw.«广东省».«韶关市».«韶关市燃气管理条例»
